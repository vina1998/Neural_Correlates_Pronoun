#!/bin/bash 


# Script for single-subject PPI analyses

# Movie names ordered by BIDs. NOTE: Brute-force

movienames=( "500daysofsummer"  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" \
	"500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"split" "split" "split" "split" "split" "split" \
	"littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" )

# Define/make output directory

out_dir=./single_subject_results/pronoun_PPI
mkdir -p "$out_dir"

# Define subject list

subjects=({1..38} {69..80})

# GLM for left STG only

for idx in "${!subjects[@]}"; do

    subject="${subjects[$idx]}"
    movie="${movienames[$idx]}"

    FirstPerson_times=./create_timing_files/timing_files/${movie}_first_person_onsets.1D

    SecondPerson_times=./create_timing_files/timing_files/${movie}_second_person_onsets.1D

    ThirdPerson_times=./create_timing_files/timing_files/${movie}_third_person_onsets.1D

    Other_times=./create_timing_files/timing_files/${movie}_other_words_times.txt


    lSTG_series=./PPI_pronoun/sub-${subject}/sub-${subject}_LeftSTGseries.1D


    lSTG_1P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_LeftSTGseries_1POut.1D
    lSTG_2P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_LeftSTGseries_2POut.1D
    lSTG_3P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_LeftSTGseries_3POut.1D


    3dDeconvolve -input ./derivatives/sub-${subject}/func/*_bold_blur_no_censor_ica.nii.gz \
        -polort 0 \
	-global_times \
        -mask ./derivatives/epi_mask/sub-${subject}_t1w_mask_epi_anat.nii.gz \
        -num_stimts 8 \
        -stim_file 1 "$lSTG_1P_out" -stim_label 1 LSTG_1Pinter \
        -stim_file 2 "$lSTG_2P_out" -stim_label 2 LSTG_2Pinter \
        -stim_file 3 "$lSTG_3P_out" -stim_label 3 LSTG_3Pinter \
        -stim_file 4 "$lSTG_series" -stim_label 4 lSTG_series \
        -stim_times_AM2 5  "$FirstPerson_times" 'TENT(0,20,20)' -stim_label 5 1P  \
        -stim_times_AM2 6  "$SecondPerson_times" 'TENT(0,20,20)' -stim_label 6 2P  \
        -stim_times_AM2 7  "$ThirdPerson_times" 'TENT(0,20,20)' -stim_label 7 3P  \
        -stim_times_AM1 8  "$Other_times" 'dmBLOCK' -stim_label 8 other  \
        -fout  \
        -bucket "${out_dir}/${movie}_PPI_lstg_func.sub-${subject}" \
        -jobs 2

done

# GLM for right SMG only

for idx in "${!subjects[@]}"; do

    subject="${subjects[$idx]}"
    movie="${movienames[$idx]}"


    FirstPerson_times=./create_timing_files/timing_files/${movie}_first_person_onsets.1D

    SecondPerson_times=./create_timing_files/timing_files/${movie}_second_person_onsets.1D

    ThirdPerson_times=./create_timing_files/timing_files/${movie}_third_person_onsets.1D

    Other_times=./create_timing_files/timing_files/${movie}_other_words_times.txt


    rSMG_series=./PPI_pronoun/sub-${subject}/sub-${subject}_RightSMGseries.1D


    rSMG_1P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_RightSMGseries_1POut.1D
    rSMG_2P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_RightSMGseries_2POut.1D
    rSMG_3P_out=./PPI_pronoun/sub-${subject}/sub-${subject}_RightSMGseries_3POut.1D

    3dDeconvolve -input ./derivatives/sub-${subject}/func/*_bold_blur_no_censor_ica.nii.gz \
        -polort 0 \
	-global_times \
        -mask ./derivatives/epi_mask/sub-${subject}_t1w_mask_epi_anat.nii.gz \
        -num_stimts 8 \
        -stim_file 1 "$rSMG_1P_out" -stim_label 1 RSMG_1Pinter \
        -stim_file 2 "$rSMG_2P_out" -stim_label 2 RSMG_2Pinter \
        -stim_file 3 "$rSMG_3P_out" -stim_label 3 RSMG_3Pinter \
        -stim_file 4 "$rSMG_series" -stim_label 4 rSMG_series \
        -stim_times_AM2 5  "$FirstPerson_times" 'TENT(0,20,20)' -stim_label 5 1P  \
        -stim_times_AM2 6  "$SecondPerson_times" 'TENT(0,20,20)' -stim_label 6 2P  \
        -stim_times_AM2 7  "$ThirdPerson_times" 'TENT(0,20,20)' -stim_label 7 3P  \
        -stim_times_AM1 8  "$Other_times" 'dmBLOCK' -stim_label 8 other  \
        -fout  \
        -bucket "${out_dir}/${movie}_PPI_rsmg_func.sub-${subject}" \
        -jobs 2

done