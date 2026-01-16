#!/usr/bin/env python3

# =============================================================================
# Script adapted from methods inspired by:
#   Kewenig, V.N., Vigliocco, G., & Skipper, J.I. (2024)
#   “When abstract becomes concrete, naturalistic encoding of concepts in the brain”
#   eLife 13:RP91522. DOI: 10.7554/eLife.91522.3
# =============================================================================


# Import libraries

import librosa
import argparse
import statistics
import decimal

# Define the main function that computes frame-by-frame RMS (loudness) values,
# aligns frame onset times to pronoun onsets, and averages RMS
# across the duration of each pronoun. The output is written in
# onset*luminance*loudness format, ready for use with AFNI’s 3dDeconvolve.

def sound():

    # Parse command-line arguments specifying the pronoun type, movie name,
    # corresponding movie audio file (e.g., mp4) and the sampling resolution

    parser = argparse.ArgumentParser(description="Compute sound (loudness) regressor")
    parser.add_argument('-p', action="store", dest='pronoun', required=True)
    parser.add_argument('-m', action="store", dest='movie', required=True)
    parser.add_argument('-i', action="store", dest='sound_file', required=True)
    parser.add_argument('-r', action="store", dest='resolution', default="1s")
    args = parser.parse_args()

    path_to_movie = "Movie_video_files/"
    path_to_stim_times = "timing_files/"

    # Load audio

    y, sr = librosa.load(args.sound_file, sr=48000)
    movie_dur = librosa.get_duration(y=y, sr=sr)

    # Resolution settings

    if args.resolution == "1s":
        hop_length = 48000
        timepoints = 1
    elif args.resolution == "100ms":
        hop_length = 4800
        timepoints = 10
    elif args.resolution == "10ms":
        hop_length = 480
        timepoints = 100
    else:
        raise ValueError("Unsupported resolution")


    # Compute RMS loudness

    rmse = librosa.feature.rms(
        y=y,
        hop_length=hop_length,
        frame_length=hop_length
    )[0]

    times = librosa.frames_to_time(
        range(len(rmse)),
        hop_length=hop_length,
        sr=sr
    )

    print("==================")
    print("Movie duration (s):", movie_dur)
    print("Expected timepoints:", int(movie_dur * timepoints))
    print("Actual timepoints:  ", len(times))


    # Read in stimulus timing files that already have visual regressor in the format: onset*luminance:duration
    # Extract onset, luminance and duration values.

    infile = path_to_stim_times + f"{args.movie}_{args.pronoun}_visual_regressors.1D"

    start = []
    lums = []
    durations = []

    with open(infile, 'r') as f:
        for line in f:
            line = line.strip()
            left, dur = line.split(':', 1)
            onset, lum = left.split('*', 1)
            start.append(onset)
            lums.append(lum)
            durations.append(dur)


    # Write sound regressor
    # Format: onset*luminance*sound:duration

    outfile = path_to_stim_times + f"{args.pronoun}_{args.movie}_visual_sound_regressors.1D"

    with open(outfile, 'w') as f:
        for i, onset_str in enumerate(start):
            onset = float(onset_str)
            dur_sec = float(durations[i])

            # Match pronoun onset time to the nearest RMSE frame time (index).

            idx_initial = min(
                range(len(times)),
                key=lambda k: abs(times[k] - onset)
            )

            # Convert pronoun duration to number of frames.
            # Force at least one frame so we never average an empty slice.

            n_frames = max(1, int(round(dur_sec * timepoints)))
            idx_final = min(len(rmse), idx_initial + n_frames)

            # Extract frame segment corresponding to the pronoun duration.

            segment = rmse[idx_initial:idx_final]
            avg_rmse = statistics.mean(segment) if segment else rmse[idx_initial]

            # Write AFNI-compatible output file in onset*luminance*loudness format

            f.write(
                # f"{onset_str}*{lums[i]}*{avg_rmse:.10f}:{durations[i]}\n"  # enable if want duration
                f"{onset_str}*{lums[i]}*{avg_rmse:.10f} "
            )

    print("Wrote:", outfile)


if __name__ == "__main__":
    sound()

