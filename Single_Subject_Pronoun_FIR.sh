#!/bin/bash

# Script for single-subject whole-brain activation analyses

# Movie names ordered by BIDs. NOTE: Brute-force

movienames=(
  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer"
  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer"
  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer"
  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer"
  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer"
  "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour"
  "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour"
  "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour"
  "split" "split" "split" "split" "split" "split"
  "littlemisssunshine" "littlemisssunshine" "littlemisssunshine"
  "littlemisssunshine" "littlemisssunshine" "littlemisssunshine"
)

# Define/make output directory

out_dir=./single_subject_results/pronoun_FIR
mkdir -p "$out_dir"


# Define subject list

subjects=({1..38} {69..80})

# Define GLM

for idx in "${!subjects[@]}"; do

    subject="${subjects[$idx]}"
    movie="${movienames[$idx]}"

    FirstPerson_times=./create_timing_files/timing_files/${movie}_first_person_onsets.1D

    SecondPerson_times=./create_timing_files/timing_files/${movie}_second_person_onsets.1D

    ThirdPerson_times=./create_timing_files/timing_files/${movie}_third_person_onsets.1D

    Other_times=./create_timing_files/timing_files/${movie}_other_words_times.txt


    3dDeconvolve -input ./derivatives/sub-${subject}/func/*_bold_blur_no_censor_ica.nii.gz \
        -polort 0 \
	-global_times \
        -mask ./derivatives/epi_mask/sub-${subject}_t1w_mask_epi_anat.nii.gz \
        -num_stimts 4 \
        -stim_times_AM2 1  "$FirstPerson_times" 'TENT(0,20,20)' -stim_label 1 1P  \
        -stim_times_AM2 2  "$SecondPerson_times" 'TENT(0,20,20)' -stim_label 2 2P  \
        -stim_times_AM2 3  "$ThirdPerson_times" 'TENT(0,20,20)' -stim_label 3 3P  \
        -stim_times_AM1 4  "$Other_times" 'dmBLOCK' -stim_label 4 other  \
        -fout \
        -bucket "${out_dir}/${movie}_pronoun_func.sub-${subject}" \
        -jobs 2

done


