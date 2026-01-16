#!/bin/bash


TRup=0.2 # TR/Oversample rate
dur=17 # Use a 17 second curve for BLOCK
nt_irf=`ccalc -i "$dur/$TRup"` # Number of time points
hrf_file=x.BLOCK.1D # Output file

3dDeconvolve -nodata $nt_irf $TRup -polort -1 \
	-num_stimts 1 \
	-stim_times 1 1D:0 "BLOCK(0.001,1)" -stim_label 1 BLOCK \
	-x1D "$hrf_file" -x1D_stop # Generate HRF curve

# Movie names/lengths ordered by BIDs. NOTE: Brute-force.

movienames=( "500daysofsummer"  "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" \
	"500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" "500daysofsummer" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" "citizenfour" \
	"split" "split" "split" "split" "split" "split" \
	"littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" "littlemisssunshine" )


movielengths=( 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 5470 \
	5470 5470 5470 5470 5470 \
	6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 6804 \
	6739 6739 6739 6739 6739 6739 \
	5900 5900 5900 5900 5900 5900 )

# Define subject list

subjects=({1..38} {69..80})

for idx in "${!subjects[@]}"; do

    	subject="${subjects[$idx]}"
    	movie="${movienames[$idx]}"
    	length="${movielengths[$idx]}"

    	echo "Processing subject $subject with movie $movie (length: $length)..."

	# Get/Make directories
	maskDir=./functional_connectivity_pronoun/make_masks
	PPIDir=./PPI_pronoun/sub-${subject}
	mkdir -p "$PPIDir"
	
	# Define filenames/outputs
	BOLD=./derivatives/sub-${subject}/func/*_bold_no_blur_no_censor_ica.nii.gz

    	# Define paths for onsets
    	Onsets1P=./functional_connectivity_pronoun/binarised_times/${movie}_first_person_times_binarised.1D
    	Onsets2P=./functional_connectivity_pronoun/binarised_times/${movie}_second_person_times_binarised.1D
    	Onsets3P=./functional_connectivity_pronoun/binarised_times/${movie}_third_person_times_binarised.1D

    	Numout=$((length * 5))  # num of timepoints

	
	RightSMG_ROI="$maskDir"/RightSMG+tlrc
	LeftSTG_ROI="$maskDir"/LeftSTG+tlrc

	
	RightSMG_series="$PPIDir"/sub-"$subject"_RightSMGseries.1D
	LeftSTG_series="$PPIDir"/sub-"$subject"_LeftSTGseries.1D



	RightSMG_Ups="$PPIDir"/sub-"$subject"_RightSMGseries_Upsampled.1D
	LeftSTG_Ups="$PPIDir"/sub-"$subject"_LeftSTGseries_Upsampled.1D

	RightSMG_Deconv="$PPIDir"/sub-"$subject"_RightSMGseries_Deconv.1D
	LeftSTG_Deconv="$PPIDir"/sub-"$subject"_LeftSTGseries_Deconv.1D


	RightSMG_1PInter="$PPIDir"/sub-"$subject"_RightSMGseries_1PInteraction.1D
	LeftSTG_1PInter="$PPIDir"/sub-"$subject"_LeftSTGseries_1PInteraction.1D



	RightSMG_1PConv="$PPIDir"/sub-"$subject"_RightSMGseries_1PConv.1D
	LeftSTG_1PConv="$PPIDir"/sub-"$subject"_LeftSTGseries_1PConv.1D


	
	RightSMG_1POut="$PPIDir"/sub-"$subject"_RightSMGseries_1POut.1D
	LeftSTG_1POut="$PPIDir"/sub-"$subject"_LeftSTGseries_1POut.1D



	RightSMG_2PInter="$PPIDir"/sub-"$subject"_RightSMGseries_2PInteraction.1D
	LeftSTG_2PInter="$PPIDir"/sub-"$subject"_LeftSTGseries_2PInteraction.1D


	RightSMG_2PConv="$PPIDir"/sub-"$subject"_RightSMGseries_2PConv.1D
	LeftSTG_2PConv="$PPIDir"/sub-"$subject"_LeftSTGseries_2PConv.1D



	RightSMG_2POut="$PPIDir"/sub-"$subject"_RightSMGseries_2POut.1D
	LeftSTG_2POut="$PPIDir"/sub-"$subject"_LeftSTGseries_2POut.1D


	RightSMG_3PInter="$PPIDir"/sub-"$subject"_RightSMGseries_3PInteraction.1D
	LeftSTG_3PInter="$PPIDir"/sub-"$subject"_LeftSTGseries_3PInteraction.1D

	RightSMG_3PConv="$PPIDir"/sub-"$subject"_RightSMGseries_3PConv.1D
	LeftSTG_3PConv="$PPIDir"/sub-"$subject"_LeftSTGseries_3PConv.1D


	RightSMG_3POut="$PPIDir"/sub-"$subject"_RightSMGseries_3POut.1D
	LeftSTG_3POut="$PPIDir"/sub-"$subject"_LeftSTGseries_3POut.1D

	### Obtain PPI term ###

	# Extract ROI time series

	3dmaskave -quiet -mask "$RightSMG_ROI" "$BOLD" > "$RightSMG_series" &
	3dmaskave -quiet -mask "$LeftSTG_ROI" "$BOLD" > "$LeftSTG_series" &

	wait
	

	# Upsample time series


	1dUpsample 5 "$RightSMG_series" > "$RightSMG_Ups" 
	1dUpsample 5 "$LeftSTG_series"  > "$LeftSTG_Ups" 


	# Deconvolution (recommended flags: -2 -l2lasso -6)


	3dTfitter -RHS "$RightSMG_Ups" -FALTUNG "$hrf_file" "$RightSMG_Deconv" 012 -2 -l2lasso -6 
	3dTfitter -RHS "$LeftSTG_Ups" -FALTUNG "$hrf_file" "$LeftSTG_Deconv" 012 -2 -l2lasso -6 

	
	# 1P Interaction

	1deval -a "$RightSMG_Deconv"\' -b "$Onsets1P" -expr "a*b" > "$RightSMG_1PInter" 
	1deval -a "$LeftSTG_Deconv"\'  -b "$Onsets1P" -expr "a*b" > "$LeftSTG_1PInter" 


	# 2P Interaction

	1deval -a "$RightSMG_Deconv"\' -b "$Onsets2P" -expr "a*b" > "$RightSMG_2PInter" 
	1deval -a "$LeftSTG_Deconv"\'  -b "$Onsets2P" -expr "a*b" > "$LeftSTG_2PInter" 


	# 3P Interaction
	
	1deval -a "$RightSMG_Deconv"\' -b "$Onsets3P" -expr "a*b" > "$RightSMG_3PInter" 
	1deval -a "$LeftSTG_Deconv"\'  -b "$Onsets3P" -expr "a*b" > "$LeftSTG_3PInter" 


	# Convolve 1P Interaction

	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$RightSMG_1PInter" -numout "$Numout" > "$RightSMG_1PConv" 
	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$LeftSTG_1PInter"  -numout "$Numout" > "$LeftSTG_1PConv" 

	
	# Convolve 2P Interaction

	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$RightSMG_2PInter" -numout "$Numout" > "$RightSMG_2PConv" 
	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$LeftSTG_2PInter"  -numout "$Numout" > "$LeftSTG_2PConv" 


	# Convolve 3P Interaction

	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$RightSMG_3PInter" -numout "$Numout" > "$RightSMG_3PConv" 
	waver -FILE "$TRup" "$hrf_file" -peak 1 -TR 0.2 -input "$LeftSTG_3PInter"  -numout "$Numout" > "$LeftSTG_3PConv"

	# Downsample 1P Interaction

	1dcat "$RightSMG_1PConv"'{0..$(5)}' > "$RightSMG_1POut" 
	1dcat "$LeftSTG_1PConv"'{0..$(5)}' > "$LeftSTG_1POut" 

	# Downsample 2P Interaction

	1dcat "$RightSMG_2PConv"'{0..$(5)}' > "$RightSMG_2POut" 
	1dcat "$LeftSTG_2PConv"'{0..$(5)}' > "$LeftSTG_2POut" 


	# Downsample 3P Interaction

	1dcat "$RightSMG_3PConv"'{0..$(5)}' > "$RightSMG_3POut" 
	1dcat "$LeftSTG_3PConv"'{0..$(5)}' > "$LeftSTG_3POut" 



done


