#!/usr/bin/env python3

# =============================================================================
# Script adapted from methods inspired by:
#   Kewenig, V.N., Vigliocco, G., & Skipper, J.I. (2024)
#   “When abstract becomes concrete, naturalistic encoding of concepts in the brain”
#   eLife 13:RP91522. DOI: 10.7554/eLife.91522.3
# =============================================================================


# Import libraries

import cv2
import math
import numpy as np
import sys
import statistics
import argparse
import librosa
import decimal

# Specify file paths to movie files and stimulus timing files.
# Timing files must be in onset:duration format as expected by AFNI's 3dDeconvolve:
# https://afni.nimh.nih.gov/pub/dist/doc/program_help/3dDeconvolve.html


path_to_movie = "Movie_video_files/"
path_to_stim_times = "timing_files/"


# Define a custom range generator to produce frame onset times (in seconds)
# across the full duration of the movie audio, stepped by the duration of
# each movie frame (1 / fps).

def frange(start, stop, step):
    while start < stop:
        yield round(float(start), 2)
        start += decimal.Decimal(step)


# Define the main function that computes frame-by-frame luminance values,
# aligns frame onset times to pronoun onsets, and averages luminance
# across the duration of each pronoun. The output is written in
# onset*luminance:duration format, ready for use with AFNI’s 3dDeconvolve.

def FrameCapture():

    # Parse command-line arguments specifying the pronoun type, movie name,
    # and corresponding movie audio file (e.g., mp4).

    parser = argparse.ArgumentParser()
    parser.add_argument('-p', action="store", dest='pronoun')
    parser.add_argument('-m', action="store", dest='movie')
    parser.add_argument('-i', action="store", dest='sound_file', default="")
    args = parser.parse_args()

    # Read stimulus timing file and extract onset and duration values.

    with open(path_to_stim_times + args.pronoun + "_" + args.movie + "_start_duration" + '.1D', 'r') as l:
        lines = l.readlines()
        start = []
        duration = []
        for x in lines:
            onset, dur = x.strip().split(':')
            start.append(onset)
            duration.append(dur)

    # Define output file and load corresponding movie file.

    visual_stimuli = path_to_stim_times + args.movie + '_' + args.pronoun + '_visual_regressors.1D'
    path = path_to_movie + args.sound_file

    # Load video using OpenCV and audio (resampled to 48 kHz) using librosa.

    vidObj = cv2.VideoCapture(path)
    y, sr = librosa.load(path, sr=48000)
    if not vidObj.isOpened():
        print("Error opening video")

    # Extract frame-wise luminance values across the duration of the movie.

    count = 0
    success = 1
    fps = vidObj.get(cv2.CAP_PROP_FPS)  # frames per second
    length = int((len(y) / sr) * fps)   # total expected frames based on audio duration

    luminance = []

    while count < length - 2:
        success, image = vidObj.read()
        if not success or image is None:
            print(f"Frame read failed at frame {count} (success={success}, image is None={image is None})")
            break

        # Convert frame to YCrCb color space and extract luma (brightness) channel.

        Y = cv2.cvtColor(image, cv2.COLOR_BGR2YCrCb)[:, :, 0]

        # Use standard deviation of luma as a proxy for visual contrast.

        std = float(np.std(Y))

        if std == 0:
            print(f"WARNING: std==0 at frame {count}")

        luminance.append(std)
        count += 1


    with open(visual_stimuli, 'w+') as file:
        frame_onset = list(frange(0, int(len(y) / sr), 1 / fps))
        for i, val in enumerate(start):
            dur_sec = float(duration[i])

            # Match pronoun onset to the nearest frame onset (frame index).

            idx_initial = min(
                range(len(frame_onset)),
                key=lambda k: abs(frame_onset[k] - round(float(val), 2))
            )

            # Convert pronoun duration to number of frames.
            # Force at least one frame so we never average an empty slice.

            n_frames = max(1, int(round(dur_sec * fps)))
            idx_final = idx_initial + n_frames

            # Clamp to valid bounds at start and end of movie.

            idx_initial = max(0, min(idx_initial, len(luminance) - 1))
            idx_final = max(idx_initial + 1, min(idx_final, len(luminance)))

            # Extract frame segment corresponding to the pronoun duration.

            segment = luminance[idx_initial:idx_final]
            avg_luminance = statistics.mean(segment) if segment else luminance[idx_initial]

            # Debug: warn if averaged luminance is zero

            if avg_luminance == 0:
                print(
                    f"ZERO avg | onset={val} dur={dur_sec} "
                    f"idx_initial={idx_initial} idx_final={idx_final}"
                )

            # Write AFNI-compatible output file in onset*luminance:duration format.

            file.write('{}*{}:{}\n'.format(val, avg_luminance, duration[i]))


if __name__ == '__main__':
    # Calling the function
    FrameCapture()

