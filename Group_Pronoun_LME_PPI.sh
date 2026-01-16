#!/bin/bash 



data_dir=./single_subject_results/pronoun_PPI

## For left STG only

3dLME   -prefix ./group_results/pronoun_PPI/pronoun_PPI_lSTG_c4_vs_all_lme \
 	-mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
        -model "condition*movie+gender+age" \
        -qVars "age" \
        -qVarCenters "23" \
        -ranEff "~1" \
        -SS_type 3 \
        -resid ./group_results/pronoun_PPI/lme.pronoun_PPI_lSTG_c4_vs_all.group.resid \
        -num_glt 6 \                  \
        -gltLabel 1 fiction_LSTG_1P -gltCode 1 'condition : 1*LSTG_1P movie : 1*fiction'             \
	-gltLabel 2 fiction_LSTG_2P -gltCode 2 'condition : 1*LSTG_2P movie : 1*fiction'             \
	-gltLabel 3 fiction_LSTG_3P -gltCode 3 'condition : 1*LSTG_3P movie : 1*fiction'             \
	-gltLabel 4 citizenfour_LSTG_1P -gltCode 4 'condition : 1*LSTG_1P movie : 1*citizenfour'     \
	-gltLabel 5 citizenfour_LSTG_2P -gltCode 5 'condition : 1*LSTG_2P movie : 1*citizenfour'     \
	-gltLabel 6 citizenfour_LSTG_3P -gltCode 6 'condition : 1*LSTG_3P movie : 1*citizenfour'     \
	  -dataTable \
Subj	movie	condition	age	gender	InputFile	\
1	fiction	LSTG_1P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-1+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
1	fiction	LSTG_2P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-1+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
1	fiction	LSTG_3P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-1+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
2	fiction	LSTG_1P	25	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-2+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
2	fiction	LSTG_2P	25	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-2+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
2	fiction	LSTG_3P	25	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-2+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
3	fiction	LSTG_1P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-3+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
3	fiction	LSTG_2P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-3+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
3	fiction	LSTG_3P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-3+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
4	fiction	LSTG_1P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-4+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
4	fiction	LSTG_2P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-4+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
4	fiction	LSTG_3P	23	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-4+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
5	fiction	LSTG_1P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-5+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
5	fiction	LSTG_2P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-5+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
5	fiction	LSTG_3P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-5+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
6	fiction	LSTG_1P	25	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-6+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
6	fiction	LSTG_2P	25	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-6+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
6	fiction	LSTG_3P	25	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-6+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
7	fiction	LSTG_1P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-7+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
7	fiction	LSTG_2P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-7+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
7	fiction	LSTG_3P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-7+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
8	fiction	LSTG_1P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-8+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
8	fiction	LSTG_2P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-8+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
8	fiction	LSTG_3P	23	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-8+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
9	fiction	LSTG_1P	28	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-9+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
9	fiction	LSTG_2P	28	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-9+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
9	fiction	LSTG_3P	28	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-9+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
10	fiction	LSTG_1P	31	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-10+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
10	fiction	LSTG_2P	31	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-10+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
10	fiction	LSTG_3P	31	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-10+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
11	fiction	LSTG_1P	20	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-11+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
11	fiction	LSTG_2P	20	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-11+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
11	fiction	LSTG_3P	20	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-11+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
12	fiction	LSTG_1P	19	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-12+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
12	fiction	LSTG_2P	19	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-12+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
12	fiction	LSTG_3P	19	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-12+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
13	fiction	LSTG_1P	19	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-13+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
13	fiction	LSTG_2P	19	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-13+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
13	fiction	LSTG_3P	19	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-13+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
14	fiction	LSTG_1P	38	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-14+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
14	fiction	LSTG_2P	38	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-14+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
14	fiction	LSTG_3P	38	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-14+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
15	fiction	LSTG_1P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-15+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
15	fiction	LSTG_2P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-15+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
15	fiction	LSTG_3P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-15+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
16	fiction	LSTG_1P	50	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-16+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
16	fiction	LSTG_2P	50	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-16+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
16	fiction	LSTG_3P	50	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-16+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
17	fiction	LSTG_1P	22	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-17+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
17	fiction	LSTG_2P	22	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-17+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
17	fiction	LSTG_3P	22	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-17+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
18	fiction	LSTG_1P	53	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-18+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
18	fiction	LSTG_2P	53	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-18+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
18	fiction	LSTG_3P	53	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-18+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
19	fiction	LSTG_1P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-19+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
19	fiction	LSTG_2P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-19+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
19	fiction	LSTG_3P	22	F	${data_dir}/500daysofsummer_PPI_lstg_func.sub-19+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
20	fiction	LSTG_1P	43	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-20+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
20	fiction	LSTG_2P	43	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-20+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
20	fiction	LSTG_3P	43	M	${data_dir}/500daysofsummer_PPI_lstg_func.sub-20+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
21	citizenfour	LSTG_1P	27	M	${data_dir}/citizenfour_PPI_lstg_func.sub-21+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
21	citizenfour	LSTG_2P	27	M	${data_dir}/citizenfour_PPI_lstg_func.sub-21+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
21	citizenfour	LSTG_3P	27	M	${data_dir}/citizenfour_PPI_lstg_func.sub-21+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
22	citizenfour	LSTG_1P	23	M	${data_dir}/citizenfour_PPI_lstg_func.sub-22+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
22	citizenfour	LSTG_2P	23	M	${data_dir}/citizenfour_PPI_lstg_func.sub-22+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
22	citizenfour	LSTG_3P	23	M	${data_dir}/citizenfour_PPI_lstg_func.sub-22+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
23	citizenfour	LSTG_1P	24	M	${data_dir}/citizenfour_PPI_lstg_func.sub-23+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
23	citizenfour	LSTG_2P	24	M	${data_dir}/citizenfour_PPI_lstg_func.sub-23+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
23	citizenfour	LSTG_3P	24	M	${data_dir}/citizenfour_PPI_lstg_func.sub-23+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
24	citizenfour	LSTG_1P	22	M	${data_dir}/citizenfour_PPI_lstg_func.sub-24+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
24	citizenfour	LSTG_2P	22	M	${data_dir}/citizenfour_PPI_lstg_func.sub-24+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
24	citizenfour	LSTG_3P	22	M	${data_dir}/citizenfour_PPI_lstg_func.sub-24+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
25	citizenfour	LSTG_1P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-25+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
25	citizenfour	LSTG_2P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-25+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
25	citizenfour	LSTG_3P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-25+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
26	citizenfour	LSTG_1P	26	F	${data_dir}/citizenfour_PPI_lstg_func.sub-26+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
26	citizenfour	LSTG_2P	26	F	${data_dir}/citizenfour_PPI_lstg_func.sub-26+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
26	citizenfour	LSTG_3P	26	F	${data_dir}/citizenfour_PPI_lstg_func.sub-26+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
27	citizenfour	LSTG_1P	21	M	${data_dir}/citizenfour_PPI_lstg_func.sub-27+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
27	citizenfour	LSTG_2P	21	M	${data_dir}/citizenfour_PPI_lstg_func.sub-27+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
27	citizenfour	LSTG_3P	21	M	${data_dir}/citizenfour_PPI_lstg_func.sub-27+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
28	citizenfour	LSTG_1P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-28+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
28	citizenfour	LSTG_2P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-28+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
28	citizenfour	LSTG_3P	20	F	${data_dir}/citizenfour_PPI_lstg_func.sub-28+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
29	citizenfour	LSTG_1P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-29+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
29	citizenfour	LSTG_2P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-29+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
29	citizenfour	LSTG_3P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-29+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
30	citizenfour	LSTG_1P	20	M	${data_dir}/citizenfour_PPI_lstg_func.sub-30+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
30	citizenfour	LSTG_2P	20	M	${data_dir}/citizenfour_PPI_lstg_func.sub-30+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
30	citizenfour	LSTG_3P	20	M	${data_dir}/citizenfour_PPI_lstg_func.sub-30+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
31	citizenfour	LSTG_1P	30	M	${data_dir}/citizenfour_PPI_lstg_func.sub-31+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
31	citizenfour	LSTG_2P	30	M	${data_dir}/citizenfour_PPI_lstg_func.sub-31+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
31	citizenfour	LSTG_3P	30	M	${data_dir}/citizenfour_PPI_lstg_func.sub-31+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
32	citizenfour	LSTG_1P	35	M	${data_dir}/citizenfour_PPI_lstg_func.sub-32+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
32	citizenfour	LSTG_2P	35	M	${data_dir}/citizenfour_PPI_lstg_func.sub-32+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
32	citizenfour	LSTG_3P	35	M	${data_dir}/citizenfour_PPI_lstg_func.sub-32+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
33	citizenfour	LSTG_1P	58	M	${data_dir}/citizenfour_PPI_lstg_func.sub-33+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
33	citizenfour	LSTG_2P	58	M	${data_dir}/citizenfour_PPI_lstg_func.sub-33+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
33	citizenfour	LSTG_3P	58	M	${data_dir}/citizenfour_PPI_lstg_func.sub-33+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
34	citizenfour	LSTG_1P	46	F	${data_dir}/citizenfour_PPI_lstg_func.sub-34+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
34	citizenfour	LSTG_2P	46	F	${data_dir}/citizenfour_PPI_lstg_func.sub-34+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
34	citizenfour	LSTG_3P	46	F	${data_dir}/citizenfour_PPI_lstg_func.sub-34+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
35	citizenfour	LSTG_1P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-35+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
35	citizenfour	LSTG_2P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-35+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
35	citizenfour	LSTG_3P	19	F	${data_dir}/citizenfour_PPI_lstg_func.sub-35+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
36	citizenfour	LSTG_1P	34	F	${data_dir}/citizenfour_PPI_lstg_func.sub-36+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
36	citizenfour	LSTG_2P	34	F	${data_dir}/citizenfour_PPI_lstg_func.sub-36+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
36	citizenfour	LSTG_3P	34	F	${data_dir}/citizenfour_PPI_lstg_func.sub-36+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
37	citizenfour	LSTG_1P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-37+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
37	citizenfour	LSTG_2P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-37+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
37	citizenfour	LSTG_3P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-37+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
38	citizenfour	LSTG_1P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-38+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
38	citizenfour	LSTG_2P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-38+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
38	citizenfour	LSTG_3P	21	F	${data_dir}/citizenfour_PPI_lstg_func.sub-38+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
39	fiction	LSTG_1P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-75+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
39	fiction	LSTG_2P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-75+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
39	fiction	LSTG_3P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-75+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
40	fiction	LSTG_1P	19	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-76+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
40	fiction	LSTG_2P	19	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-76+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
40	fiction	LSTG_3P	19	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-76+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
41	fiction	LSTG_1P	25	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-77+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
41	fiction	LSTG_2P	25	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-77+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
41	fiction	LSTG_3P	25	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-77+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
42	fiction	LSTG_1P	20	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-78+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
42	fiction	LSTG_2P	20	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-78+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
42	fiction	LSTG_3P	20	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-78+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
43	fiction	LSTG_1P	24	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-79+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
43	fiction	LSTG_2P	24	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-79+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
43	fiction	LSTG_3P	24	M	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-79+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
44	fiction	LSTG_1P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-80+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
44	fiction	LSTG_2P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-80+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
44	fiction	LSTG_3P	24	F	${data_dir}/littlemisssunshine_PPI_lstg_func.sub-80+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
45	fiction	LSTG_1P	45	F	${data_dir}/split_PPI_lstg_func.sub-69+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
45	fiction	LSTG_2P	45	F	${data_dir}/split_PPI_lstg_func.sub-69+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
45	fiction	LSTG_3P	45	F	${data_dir}/split_PPI_lstg_func.sub-69+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
46	fiction	LSTG_1P	20	M	${data_dir}/split_PPI_lstg_func.sub-70+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
46	fiction	LSTG_2P	20	M	${data_dir}/split_PPI_lstg_func.sub-70+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
46	fiction	LSTG_3P	20	M	${data_dir}/split_PPI_lstg_func.sub-70+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
47	fiction	LSTG_1P	29	M	${data_dir}/split_PPI_lstg_func.sub-71+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
47	fiction	LSTG_2P	29	M	${data_dir}/split_PPI_lstg_func.sub-71+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
47	fiction	LSTG_3P	29	M	${data_dir}/split_PPI_lstg_func.sub-71+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
48	fiction	LSTG_1P	45	M	${data_dir}/split_PPI_lstg_func.sub-72+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
48	fiction	LSTG_2P	45	M	${data_dir}/split_PPI_lstg_func.sub-72+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
48	fiction	LSTG_3P	45	M	${data_dir}/split_PPI_lstg_func.sub-72+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
49	fiction	LSTG_1P	20	F	${data_dir}/split_PPI_lstg_func.sub-73+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
49	fiction	LSTG_2P	20	F	${data_dir}/split_PPI_lstg_func.sub-73+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
49	fiction	LSTG_3P	20	F	${data_dir}/split_PPI_lstg_func.sub-73+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	\
50	fiction	LSTG_1P	55	M	${data_dir}/split_PPI_lstg_func.sub-74+tlrc.HEAD'[LSTG_1Pinter#0_Coef]'	\
50	fiction	LSTG_2P	55	M	${data_dir}/split_PPI_lstg_func.sub-74+tlrc.HEAD'[LSTG_2Pinter#0_Coef]'	\
50	fiction	LSTG_3P	55	M	${data_dir}/split_PPI_lstg_func.sub-74+tlrc.HEAD'[LSTG_3Pinter#0_Coef]'	



## For right SMG only 

3dLME   -prefix ./group_results/pronoun_PPI/pronoun_PPI_rSMG_c4_vs_all_lme \
 	-mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
        -model "condition*movie+gender+age" \
        -qVars "age" \
        -qVarCenters "23" \
        -ranEff "~1" \
        -SS_type 3 \
        -resid ./group_results/pronoun_PPI/lme.pronoun_PPI_rSMG_c4_vs_all.group.resid \
        -num_glt 6 \                      \
        -gltLabel 1 fiction_RSMG_1P -gltCode 1 'condition : 1*RSMG_1P movie : 1*fiction'             \
	-gltLabel 2 fiction_RSMG_2P -gltCode 2 'condition : 1*RSMG_2P movie : 1*fiction'             \
	-gltLabel 3 fiction_RSMG_3P -gltCode 3 'condition : 1*RSMG_3P movie : 1*fiction'             \
	-gltLabel 4 citizenfour_RSMG_1P -gltCode 4 'condition : 1*RSMG_1P movie : 1*citizenfour'     \
	-gltLabel 5 citizenfour_RSMG_2P -gltCode 5 'condition : 1*RSMG_2P movie : 1*citizenfour'     \
	-gltLabel 6 citizenfour_RSMG_3P -gltCode 6 'condition : 1*RSMG_3P movie : 1*citizenfour'     \
	  -dataTable \
Subj	movie	condition	age	gender	InputFile	\
1	fiction	RSMG_1P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-1+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
1	fiction	RSMG_2P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-1+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
1	fiction	RSMG_3P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-1+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
2	fiction	RSMG_1P	25	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-2+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
2	fiction	RSMG_2P	25	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-2+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
2	fiction	RSMG_3P	25	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-2+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
3	fiction	RSMG_1P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-3+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
3	fiction	RSMG_2P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-3+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
3	fiction	RSMG_3P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-3+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
4	fiction	RSMG_1P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-4+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
4	fiction	RSMG_2P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-4+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
4	fiction	RSMG_3P	23	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-4+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
5	fiction	RSMG_1P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-5+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
5	fiction	RSMG_2P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-5+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
5	fiction	RSMG_3P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-5+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
6	fiction	RSMG_1P	25	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-6+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
6	fiction	RSMG_2P	25	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-6+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
6	fiction	RSMG_3P	25	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-6+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
7	fiction	RSMG_1P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-7+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
7	fiction	RSMG_2P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-7+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
7	fiction	RSMG_3P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-7+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
8	fiction	RSMG_1P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-8+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
8	fiction	RSMG_2P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-8+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
8	fiction	RSMG_3P	23	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-8+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
9	fiction	RSMG_1P	28	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-9+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
9	fiction	RSMG_2P	28	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-9+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
9	fiction	RSMG_3P	28	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-9+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
10	fiction	RSMG_1P	31	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-10+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
10	fiction	RSMG_2P	31	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-10+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
10	fiction	RSMG_3P	31	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-10+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
11	fiction	RSMG_1P	20	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-11+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
11	fiction	RSMG_2P	20	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-11+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
11	fiction	RSMG_3P	20	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-11+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
12	fiction	RSMG_1P	19	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-12+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
12	fiction	RSMG_2P	19	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-12+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
12	fiction	RSMG_3P	19	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-12+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
13	fiction	RSMG_1P	19	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-13+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
13	fiction	RSMG_2P	19	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-13+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
13	fiction	RSMG_3P	19	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-13+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
14	fiction	RSMG_1P	38	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-14+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
14	fiction	RSMG_2P	38	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-14+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
14	fiction	RSMG_3P	38	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-14+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
15	fiction	RSMG_1P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-15+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
15	fiction	RSMG_2P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-15+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
15	fiction	RSMG_3P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-15+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
16	fiction	RSMG_1P	50	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-16+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
16	fiction	RSMG_2P	50	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-16+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
16	fiction	RSMG_3P	50	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-16+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
17	fiction	RSMG_1P	22	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-17+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
17	fiction	RSMG_2P	22	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-17+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
17	fiction	RSMG_3P	22	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-17+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
18	fiction	RSMG_1P	53	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-18+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
18	fiction	RSMG_2P	53	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-18+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
18	fiction	RSMG_3P	53	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-18+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
19	fiction	RSMG_1P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-19+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
19	fiction	RSMG_2P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-19+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
19	fiction	RSMG_3P	22	F	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-19+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
20	fiction	RSMG_1P	43	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-20+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
20	fiction	RSMG_2P	43	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-20+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
20	fiction	RSMG_3P	43	M	${data_dir}/500daysofsummer_PPI_rsmg_func.sub-20+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
21	citizenfour	RSMG_1P	27	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-21+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
21	citizenfour	RSMG_2P	27	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-21+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
21	citizenfour	RSMG_3P	27	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-21+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
22	citizenfour	RSMG_1P	23	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-22+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
22	citizenfour	RSMG_2P	23	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-22+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
22	citizenfour	RSMG_3P	23	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-22+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
23	citizenfour	RSMG_1P	24	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-23+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
23	citizenfour	RSMG_2P	24	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-23+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
23	citizenfour	RSMG_3P	24	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-23+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
24	citizenfour	RSMG_1P	22	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-24+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
24	citizenfour	RSMG_2P	22	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-24+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
24	citizenfour	RSMG_3P	22	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-24+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
25	citizenfour	RSMG_1P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-25+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
25	citizenfour	RSMG_2P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-25+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
25	citizenfour	RSMG_3P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-25+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
26	citizenfour	RSMG_1P	26	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-26+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
26	citizenfour	RSMG_2P	26	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-26+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
26	citizenfour	RSMG_3P	26	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-26+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
27	citizenfour	RSMG_1P	21	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-27+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
27	citizenfour	RSMG_2P	21	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-27+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
27	citizenfour	RSMG_3P	21	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-27+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
28	citizenfour	RSMG_1P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-28+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
28	citizenfour	RSMG_2P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-28+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
28	citizenfour	RSMG_3P	20	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-28+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
29	citizenfour	RSMG_1P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-29+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
29	citizenfour	RSMG_2P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-29+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
29	citizenfour	RSMG_3P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-29+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
30	citizenfour	RSMG_1P	20	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-30+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
30	citizenfour	RSMG_2P	20	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-30+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
30	citizenfour	RSMG_3P	20	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-30+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
31	citizenfour	RSMG_1P	30	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-31+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
31	citizenfour	RSMG_2P	30	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-31+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
31	citizenfour	RSMG_3P	30	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-31+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
32	citizenfour	RSMG_1P	35	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-32+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
32	citizenfour	RSMG_2P	35	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-32+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
32	citizenfour	RSMG_3P	35	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-32+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
33	citizenfour	RSMG_1P	58	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-33+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
33	citizenfour	RSMG_2P	58	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-33+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
33	citizenfour	RSMG_3P	58	M	${data_dir}/citizenfour_PPI_rsmg_func.sub-33+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
34	citizenfour	RSMG_1P	46	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-34+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
34	citizenfour	RSMG_2P	46	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-34+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
34	citizenfour	RSMG_3P	46	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-34+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
35	citizenfour	RSMG_1P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-35+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
35	citizenfour	RSMG_2P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-35+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
35	citizenfour	RSMG_3P	19	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-35+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
36	citizenfour	RSMG_1P	34	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-36+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
36	citizenfour	RSMG_2P	34	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-36+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
36	citizenfour	RSMG_3P	34	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-36+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
37	citizenfour	RSMG_1P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-37+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
37	citizenfour	RSMG_2P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-37+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
37	citizenfour	RSMG_3P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-37+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
38	citizenfour	RSMG_1P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-38+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
38	citizenfour	RSMG_2P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-38+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
38	citizenfour	RSMG_3P	21	F	${data_dir}/citizenfour_PPI_rsmg_func.sub-38+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
39	fiction	RSMG_1P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-75+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
39	fiction	RSMG_2P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-75+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
39	fiction	RSMG_3P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-75+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
40	fiction	RSMG_1P	19	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-76+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
40	fiction	RSMG_2P	19	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-76+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
40	fiction	RSMG_3P	19	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-76+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
41	fiction	RSMG_1P	25	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-77+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
41	fiction	RSMG_2P	25	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-77+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
41	fiction	RSMG_3P	25	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-77+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
42	fiction	RSMG_1P	20	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-78+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
42	fiction	RSMG_2P	20	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-78+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
42	fiction	RSMG_3P	20	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-78+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
43	fiction	RSMG_1P	24	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-79+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
43	fiction	RSMG_2P	24	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-79+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
43	fiction	RSMG_3P	24	M	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-79+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
44	fiction	RSMG_1P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-80+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
44	fiction	RSMG_2P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-80+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
44	fiction	RSMG_3P	24	F	${data_dir}/littlemisssunshine_PPI_rsmg_func.sub-80+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
45	fiction	RSMG_1P	45	F	${data_dir}/split_PPI_rsmg_func.sub-69+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
45	fiction	RSMG_2P	45	F	${data_dir}/split_PPI_rsmg_func.sub-69+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
45	fiction	RSMG_3P	45	F	${data_dir}/split_PPI_rsmg_func.sub-69+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
46	fiction	RSMG_1P	20	M	${data_dir}/split_PPI_rsmg_func.sub-70+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
46	fiction	RSMG_2P	20	M	${data_dir}/split_PPI_rsmg_func.sub-70+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
46	fiction	RSMG_3P	20	M	${data_dir}/split_PPI_rsmg_func.sub-70+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
47	fiction	RSMG_1P	29	M	${data_dir}/split_PPI_rsmg_func.sub-71+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
47	fiction	RSMG_2P	29	M	${data_dir}/split_PPI_rsmg_func.sub-71+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
47	fiction	RSMG_3P	29	M	${data_dir}/split_PPI_rsmg_func.sub-71+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
48	fiction	RSMG_1P	45	M	${data_dir}/split_PPI_rsmg_func.sub-72+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
48	fiction	RSMG_2P	45	M	${data_dir}/split_PPI_rsmg_func.sub-72+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
48	fiction	RSMG_3P	45	M	${data_dir}/split_PPI_rsmg_func.sub-72+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
49	fiction	RSMG_1P	20	F	${data_dir}/split_PPI_rsmg_func.sub-73+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
49	fiction	RSMG_2P	20	F	${data_dir}/split_PPI_rsmg_func.sub-73+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
49	fiction	RSMG_3P	20	F	${data_dir}/split_PPI_rsmg_func.sub-73+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	\
50	fiction	RSMG_1P	55	M	${data_dir}/split_PPI_rsmg_func.sub-74+tlrc.HEAD'[RSMG_1Pinter#0_Coef]'	\
50	fiction	RSMG_2P	55	M	${data_dir}/split_PPI_rsmg_func.sub-74+tlrc.HEAD'[RSMG_2Pinter#0_Coef]'	\
50	fiction	RSMG_3P	55	M	${data_dir}/split_PPI_rsmg_func.sub-74+tlrc.HEAD'[RSMG_3Pinter#0_Coef]'	

