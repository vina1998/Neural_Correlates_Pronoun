#!/bin/tcsh 


set data_dir = ./single_subject_results/pronoun_FIR

# Citizenfour vs. 500days

3dLME \
  -prefix ./group_results/pronoun_FIR/pronoun_c4_vs_fhdos_lme \
  -mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
  -model "condition*movie+gender+age" \
  -qVars "age" \
  -qVarCenters "23" \
  -ranEff "~1" \
  -SS_type 3 \
  -resid ./group_results/pronoun_FIR/lme.pronoun_c4_vs_fhdos.group.resid \
  -num_glt 6 \
  -gltLabel 1 1P_fiction     -gltCode 1 'movie : 1*fiction     condition : 1*1P' \
  -gltLabel 2 2P_fiction     -gltCode 2 'movie : 1*fiction     condition : 1*2P' \
  -gltLabel 3 3P_fiction     -gltCode 3 'movie : 1*fiction     condition : 1*3P' \
  -gltLabel 4 1P_nonfiction  -gltCode 4 'movie : 1*nonfiction  condition : 1*1P' \
  -gltLabel 5 2P_nonfiction  -gltCode 5 'movie : 1*nonfiction  condition : 1*2P' \
  -gltLabel 6 3P_nonfiction  -gltCode 6 'movie : 1*nonfiction  condition : 1*3P' \
  -dataTable \
Subj movie       condition age gender InputFile \
1    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-1+tlrc.HEAD \
1    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-1+tlrc.HEAD \
1    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-1+tlrc.HEAD \
2    fiction     1P        25  F      $data_dir/500dos_1P_mean.sub-2+tlrc.HEAD \
2    fiction     2P        25  F      $data_dir/500dos_2P_mean.sub-2+tlrc.HEAD \
2    fiction     3P        25  F      $data_dir/500dos_3P_mean.sub-2+tlrc.HEAD \
3    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-3+tlrc.HEAD \
3    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-3+tlrc.HEAD \
3    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-3+tlrc.HEAD \
4    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-4+tlrc.HEAD \
4    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-4+tlrc.HEAD \
4    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-4+tlrc.HEAD \
5    fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-5+tlrc.HEAD \
5    fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-5+tlrc.HEAD \
5    fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-5+tlrc.HEAD \
6    fiction     1P        25  M      $data_dir/500dos_1P_mean.sub-6+tlrc.HEAD \
6    fiction     2P        25  M      $data_dir/500dos_2P_mean.sub-6+tlrc.HEAD \
6    fiction     3P        25  M      $data_dir/500dos_3P_mean.sub-6+tlrc.HEAD \
7    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-7+tlrc.HEAD \
7    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-7+tlrc.HEAD \
7    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-7+tlrc.HEAD \
8    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-8+tlrc.HEAD \
8    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-8+tlrc.HEAD \
8    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-8+tlrc.HEAD \
9    fiction     1P        28  F      $data_dir/500dos_1P_mean.sub-9+tlrc.HEAD \
9    fiction     2P        28  F      $data_dir/500dos_2P_mean.sub-9+tlrc.HEAD \
9    fiction     3P        28  F      $data_dir/500dos_3P_mean.sub-9+tlrc.HEAD \
10   fiction     1P        31  M      $data_dir/500dos_1P_mean.sub-10+tlrc.HEAD \
10   fiction     2P        31  M      $data_dir/500dos_2P_mean.sub-10+tlrc.HEAD \
10   fiction     3P        31  M      $data_dir/500dos_3P_mean.sub-10+tlrc.HEAD \
11   fiction     1P        20  F      $data_dir/500dos_1P_mean.sub-11+tlrc.HEAD \
11   fiction     2P        20  F      $data_dir/500dos_2P_mean.sub-11+tlrc.HEAD \
11   fiction     3P        20  F      $data_dir/500dos_3P_mean.sub-11+tlrc.HEAD \
12   fiction     1P        19  M      $data_dir/500dos_1P_mean.sub-12+tlrc.HEAD \
12   fiction     2P        19  M      $data_dir/500dos_2P_mean.sub-12+tlrc.HEAD \
12   fiction     3P        19  M      $data_dir/500dos_3P_mean.sub-12+tlrc.HEAD \
13   fiction     1P        19  F      $data_dir/500dos_1P_mean.sub-13+tlrc.HEAD \
13   fiction     2P        19  F      $data_dir/500dos_2P_mean.sub-13+tlrc.HEAD \
13   fiction     3P        19  F      $data_dir/500dos_3P_mean.sub-13+tlrc.HEAD \
14   fiction     1P        38  M      $data_dir/500dos_1P_mean.sub-14+tlrc.HEAD \
14   fiction     2P        38  M      $data_dir/500dos_2P_mean.sub-14+tlrc.HEAD \
14   fiction     3P        38  M      $data_dir/500dos_3P_mean.sub-14+tlrc.HEAD \
15   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-15+tlrc.HEAD \
15   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-15+tlrc.HEAD \
15   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-15+tlrc.HEAD \
16   fiction     1P        50  F      $data_dir/500dos_1P_mean.sub-16+tlrc.HEAD \
16   fiction     2P        50  F      $data_dir/500dos_2P_mean.sub-16+tlrc.HEAD \
16   fiction     3P        50  F      $data_dir/500dos_3P_mean.sub-16+tlrc.HEAD \
17   fiction     1P        22  M      $data_dir/500dos_1P_mean.sub-17+tlrc.HEAD \
17   fiction     2P        22  M      $data_dir/500dos_2P_mean.sub-17+tlrc.HEAD \
17   fiction     3P        22  M      $data_dir/500dos_3P_mean.sub-17+tlrc.HEAD \
18   fiction     1P        53  M      $data_dir/500dos_1P_mean.sub-18+tlrc.HEAD \
18   fiction     2P        53  M      $data_dir/500dos_2P_mean.sub-18+tlrc.HEAD \
18   fiction     3P        53  M      $data_dir/500dos_3P_mean.sub-18+tlrc.HEAD \
19   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-19+tlrc.HEAD \
19   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-19+tlrc.HEAD \
19   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-19+tlrc.HEAD \
20   fiction     1P        43  M      $data_dir/500dos_1P_mean.sub-20+tlrc.HEAD \
20   fiction     2P        43  M      $data_dir/500dos_2P_mean.sub-20+tlrc.HEAD \
20   fiction     3P        43  M      $data_dir/500dos_3P_mean.sub-20+tlrc.HEAD \
21   nonfiction  1P        27  M      $data_dir/c4_1P_mean.sub-21+tlrc.HEAD \
21   nonfiction  2P        27  M      $data_dir/c4_2P_mean.sub-21+tlrc.HEAD \
21   nonfiction  3P        27  M      $data_dir/c4_3P_mean.sub-21+tlrc.HEAD \
22   nonfiction  1P        23  M      $data_dir/c4_1P_mean.sub-22+tlrc.HEAD \
22   nonfiction  2P        23  M      $data_dir/c4_2P_mean.sub-22+tlrc.HEAD \
22   nonfiction  3P        23  M      $data_dir/c4_3P_mean.sub-22+tlrc.HEAD \
23   nonfiction  1P        24  M      $data_dir/c4_1P_mean.sub-23+tlrc.HEAD \
23   nonfiction  2P        24  M      $data_dir/c4_2P_mean.sub-23+tlrc.HEAD \
23   nonfiction  3P        24  M      $data_dir/c4_3P_mean.sub-23+tlrc.HEAD \
24   nonfiction  1P        22  M      $data_dir/c4_1P_mean.sub-24+tlrc.HEAD \
24   nonfiction  2P        22  M      $data_dir/c4_2P_mean.sub-24+tlrc.HEAD \
24   nonfiction  3P        22  M      $data_dir/c4_3P_mean.sub-24+tlrc.HEAD \
25   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-25+tlrc.HEAD \
25   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-25+tlrc.HEAD \
25   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-25+tlrc.HEAD \
26   nonfiction  1P        26  F      $data_dir/c4_1P_mean.sub-26+tlrc.HEAD \
26   nonfiction  2P        26  F      $data_dir/c4_2P_mean.sub-26+tlrc.HEAD \
26   nonfiction  3P        26  F      $data_dir/c4_3P_mean.sub-26+tlrc.HEAD \
27   nonfiction  1P        21  M      $data_dir/c4_1P_mean.sub-27+tlrc.HEAD \
27   nonfiction  2P        21  M      $data_dir/c4_2P_mean.sub-27+tlrc.HEAD \
27   nonfiction  3P        21  M      $data_dir/c4_3P_mean.sub-27+tlrc.HEAD \
28   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-28+tlrc.HEAD \
28   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-28+tlrc.HEAD \
28   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-28+tlrc.HEAD \
29   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-29+tlrc.HEAD \
29   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-29+tlrc.HEAD \
29   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-29+tlrc.HEAD \
30   nonfiction  1P        20  M      $data_dir/c4_1P_mean.sub-30+tlrc.HEAD \
30   nonfiction  2P        20  M      $data_dir/c4_2P_mean.sub-30+tlrc.HEAD \
30   nonfiction  3P        20  M      $data_dir/c4_3P_mean.sub-30+tlrc.HEAD \
31   nonfiction  1P        30  M      $data_dir/c4_1P_mean.sub-31+tlrc.HEAD \
31   nonfiction  2P        30  M      $data_dir/c4_2P_mean.sub-31+tlrc.HEAD \
31   nonfiction  3P        30  M      $data_dir/c4_3P_mean.sub-31+tlrc.HEAD \
32   nonfiction  1P        35  M      $data_dir/c4_1P_mean.sub-32+tlrc.HEAD \
32   nonfiction  2P        35  M      $data_dir/c4_2P_mean.sub-32+tlrc.HEAD \
32   nonfiction  3P        35  M      $data_dir/c4_3P_mean.sub-32+tlrc.HEAD \
33   nonfiction  1P        58  M      $data_dir/c4_1P_mean.sub-33+tlrc.HEAD \
33   nonfiction  2P        58  M      $data_dir/c4_2P_mean.sub-33+tlrc.HEAD \
33   nonfiction  3P        58  M      $data_dir/c4_3P_mean.sub-33+tlrc.HEAD \
34   nonfiction  1P        46  F      $data_dir/c4_1P_mean.sub-34+tlrc.HEAD \
34   nonfiction  2P        46  F      $data_dir/c4_2P_mean.sub-34+tlrc.HEAD \
34   nonfiction  3P        46  F      $data_dir/c4_3P_mean.sub-34+tlrc.HEAD \
35   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-35+tlrc.HEAD \
35   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-35+tlrc.HEAD \
35   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-35+tlrc.HEAD \
36   nonfiction  1P        34  F      $data_dir/c4_1P_mean.sub-36+tlrc.HEAD \
36   nonfiction  2P        34  F      $data_dir/c4_2P_mean.sub-36+tlrc.HEAD \
36   nonfiction  3P        34  F      $data_dir/c4_3P_mean.sub-36+tlrc.HEAD \
37   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-37+tlrc.HEAD \
37   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-37+tlrc.HEAD \
37   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-37+tlrc.HEAD \
38   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-38+tlrc.HEAD \
38   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-38+tlrc.HEAD \
38   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-38+tlrc.HEAD 



# Citizenfour vs. 500days & Sunshine

3dLME \
  -prefix ./group_results/pronoun_FIR/pronoun_c4_vs_fhdos_lms_lme \
  -mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
  -model "condition*movie+gender+age" \
  -qVars "age" \
  -qVarCenters "23" \
  -ranEff "~1" \
  -SS_type 3 \
  -resid ./group_results/pronoun_FIR/lme.pronoun_c4_vs_fhdos_lms.group.resid \
  -num_glt 6 \
  -gltLabel 1 1P_fiction     -gltCode 1 'movie : 1*fiction     condition : 1*1P' \
  -gltLabel 2 2P_fiction     -gltCode 2 'movie : 1*fiction     condition : 1*2P' \
  -gltLabel 3 3P_fiction     -gltCode 3 'movie : 1*fiction     condition : 1*3P' \
  -gltLabel 4 1P_nonfiction  -gltCode 4 'movie : 1*nonfiction  condition : 1*1P' \
  -gltLabel 5 2P_nonfiction  -gltCode 5 'movie : 1*nonfiction  condition : 1*2P' \
  -gltLabel 6 3P_nonfiction  -gltCode 6 'movie : 1*nonfiction  condition : 1*3P' \
  -dataTable \
Subj movie       condition age gender InputFile \
1    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-1+tlrc.HEAD \
1    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-1+tlrc.HEAD \
1    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-1+tlrc.HEAD \
2    fiction     1P        25  F      $data_dir/500dos_1P_mean.sub-2+tlrc.HEAD \
2    fiction     2P        25  F      $data_dir/500dos_2P_mean.sub-2+tlrc.HEAD \
2    fiction     3P        25  F      $data_dir/500dos_3P_mean.sub-2+tlrc.HEAD \
3    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-3+tlrc.HEAD \
3    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-3+tlrc.HEAD \
3    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-3+tlrc.HEAD \
4    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-4+tlrc.HEAD \
4    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-4+tlrc.HEAD \
4    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-4+tlrc.HEAD \
5    fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-5+tlrc.HEAD \
5    fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-5+tlrc.HEAD \
5    fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-5+tlrc.HEAD \
6    fiction     1P        25  M      $data_dir/500dos_1P_mean.sub-6+tlrc.HEAD \
6    fiction     2P        25  M      $data_dir/500dos_2P_mean.sub-6+tlrc.HEAD \
6    fiction     3P        25  M      $data_dir/500dos_3P_mean.sub-6+tlrc.HEAD \
7    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-7+tlrc.HEAD \
7    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-7+tlrc.HEAD \
7    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-7+tlrc.HEAD \
8    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-8+tlrc.HEAD \
8    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-8+tlrc.HEAD \
8    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-8+tlrc.HEAD \
9    fiction     1P        28  F      $data_dir/500dos_1P_mean.sub-9+tlrc.HEAD \
9    fiction     2P        28  F      $data_dir/500dos_2P_mean.sub-9+tlrc.HEAD \
9    fiction     3P        28  F      $data_dir/500dos_3P_mean.sub-9+tlrc.HEAD \
10   fiction     1P        31  M      $data_dir/500dos_1P_mean.sub-10+tlrc.HEAD \
10   fiction     2P        31  M      $data_dir/500dos_2P_mean.sub-10+tlrc.HEAD \
10   fiction     3P        31  M      $data_dir/500dos_3P_mean.sub-10+tlrc.HEAD \
11   fiction     1P        20  F      $data_dir/500dos_1P_mean.sub-11+tlrc.HEAD \
11   fiction     2P        20  F      $data_dir/500dos_2P_mean.sub-11+tlrc.HEAD \
11   fiction     3P        20  F      $data_dir/500dos_3P_mean.sub-11+tlrc.HEAD \
12   fiction     1P        19  M      $data_dir/500dos_1P_mean.sub-12+tlrc.HEAD \
12   fiction     2P        19  M      $data_dir/500dos_2P_mean.sub-12+tlrc.HEAD \
12   fiction     3P        19  M      $data_dir/500dos_3P_mean.sub-12+tlrc.HEAD \
13   fiction     1P        19  F      $data_dir/500dos_1P_mean.sub-13+tlrc.HEAD \
13   fiction     2P        19  F      $data_dir/500dos_2P_mean.sub-13+tlrc.HEAD \
13   fiction     3P        19  F      $data_dir/500dos_3P_mean.sub-13+tlrc.HEAD \
14   fiction     1P        38  M      $data_dir/500dos_1P_mean.sub-14+tlrc.HEAD \
14   fiction     2P        38  M      $data_dir/500dos_2P_mean.sub-14+tlrc.HEAD \
14   fiction     3P        38  M      $data_dir/500dos_3P_mean.sub-14+tlrc.HEAD \
15   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-15+tlrc.HEAD \
15   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-15+tlrc.HEAD \
15   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-15+tlrc.HEAD \
16   fiction     1P        50  F      $data_dir/500dos_1P_mean.sub-16+tlrc.HEAD \
16   fiction     2P        50  F      $data_dir/500dos_2P_mean.sub-16+tlrc.HEAD \
16   fiction     3P        50  F      $data_dir/500dos_3P_mean.sub-16+tlrc.HEAD \
17   fiction     1P        22  M      $data_dir/500dos_1P_mean.sub-17+tlrc.HEAD \
17   fiction     2P        22  M      $data_dir/500dos_2P_mean.sub-17+tlrc.HEAD \
17   fiction     3P        22  M      $data_dir/500dos_3P_mean.sub-17+tlrc.HEAD \
18   fiction     1P        53  M      $data_dir/500dos_1P_mean.sub-18+tlrc.HEAD \
18   fiction     2P        53  M      $data_dir/500dos_2P_mean.sub-18+tlrc.HEAD \
18   fiction     3P        53  M      $data_dir/500dos_3P_mean.sub-18+tlrc.HEAD \
19   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-19+tlrc.HEAD \
19   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-19+tlrc.HEAD \
19   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-19+tlrc.HEAD \
20   fiction     1P        43  M      $data_dir/500dos_1P_mean.sub-20+tlrc.HEAD \
20   fiction     2P        43  M      $data_dir/500dos_2P_mean.sub-20+tlrc.HEAD \
20   fiction     3P        43  M      $data_dir/500dos_3P_mean.sub-20+tlrc.HEAD \
21   nonfiction  1P        27  M      $data_dir/c4_1P_mean.sub-21+tlrc.HEAD \
21   nonfiction  2P        27  M      $data_dir/c4_2P_mean.sub-21+tlrc.HEAD \
21   nonfiction  3P        27  M      $data_dir/c4_3P_mean.sub-21+tlrc.HEAD \
22   nonfiction  1P        23  M      $data_dir/c4_1P_mean.sub-22+tlrc.HEAD \
22   nonfiction  2P        23  M      $data_dir/c4_2P_mean.sub-22+tlrc.HEAD \
22   nonfiction  3P        23  M      $data_dir/c4_3P_mean.sub-22+tlrc.HEAD \
23   nonfiction  1P        24  M      $data_dir/c4_1P_mean.sub-23+tlrc.HEAD \
23   nonfiction  2P        24  M      $data_dir/c4_2P_mean.sub-23+tlrc.HEAD \
23   nonfiction  3P        24  M      $data_dir/c4_3P_mean.sub-23+tlrc.HEAD \
24   nonfiction  1P        22  M      $data_dir/c4_1P_mean.sub-24+tlrc.HEAD \
24   nonfiction  2P        22  M      $data_dir/c4_2P_mean.sub-24+tlrc.HEAD \
24   nonfiction  3P        22  M      $data_dir/c4_3P_mean.sub-24+tlrc.HEAD \
25   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-25+tlrc.HEAD \
25   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-25+tlrc.HEAD \
25   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-25+tlrc.HEAD \
26   nonfiction  1P        26  F      $data_dir/c4_1P_mean.sub-26+tlrc.HEAD \
26   nonfiction  2P        26  F      $data_dir/c4_2P_mean.sub-26+tlrc.HEAD \
26   nonfiction  3P        26  F      $data_dir/c4_3P_mean.sub-26+tlrc.HEAD \
27   nonfiction  1P        21  M      $data_dir/c4_1P_mean.sub-27+tlrc.HEAD \
27   nonfiction  2P        21  M      $data_dir/c4_2P_mean.sub-27+tlrc.HEAD \
27   nonfiction  3P        21  M      $data_dir/c4_3P_mean.sub-27+tlrc.HEAD \
28   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-28+tlrc.HEAD \
28   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-28+tlrc.HEAD \
28   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-28+tlrc.HEAD \
29   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-29+tlrc.HEAD \
29   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-29+tlrc.HEAD \
29   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-29+tlrc.HEAD \
30   nonfiction  1P        20  M      $data_dir/c4_1P_mean.sub-30+tlrc.HEAD \
30   nonfiction  2P        20  M      $data_dir/c4_2P_mean.sub-30+tlrc.HEAD \
30   nonfiction  3P        20  M      $data_dir/c4_3P_mean.sub-30+tlrc.HEAD \
31   nonfiction  1P        30  M      $data_dir/c4_1P_mean.sub-31+tlrc.HEAD \
31   nonfiction  2P        30  M      $data_dir/c4_2P_mean.sub-31+tlrc.HEAD \
31   nonfiction  3P        30  M      $data_dir/c4_3P_mean.sub-31+tlrc.HEAD \
32   nonfiction  1P        35  M      $data_dir/c4_1P_mean.sub-32+tlrc.HEAD \
32   nonfiction  2P        35  M      $data_dir/c4_2P_mean.sub-32+tlrc.HEAD \
32   nonfiction  3P        35  M      $data_dir/c4_3P_mean.sub-32+tlrc.HEAD \
33   nonfiction  1P        58  M      $data_dir/c4_1P_mean.sub-33+tlrc.HEAD \
33   nonfiction  2P        58  M      $data_dir/c4_2P_mean.sub-33+tlrc.HEAD \
33   nonfiction  3P        58  M      $data_dir/c4_3P_mean.sub-33+tlrc.HEAD \
34   nonfiction  1P        46  F      $data_dir/c4_1P_mean.sub-34+tlrc.HEAD \
34   nonfiction  2P        46  F      $data_dir/c4_2P_mean.sub-34+tlrc.HEAD \
34   nonfiction  3P        46  F      $data_dir/c4_3P_mean.sub-34+tlrc.HEAD \
35   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-35+tlrc.HEAD \
35   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-35+tlrc.HEAD \
35   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-35+tlrc.HEAD \
36   nonfiction  1P        34  F      $data_dir/c4_1P_mean.sub-36+tlrc.HEAD \
36   nonfiction  2P        34  F      $data_dir/c4_2P_mean.sub-36+tlrc.HEAD \
36   nonfiction  3P        34  F      $data_dir/c4_3P_mean.sub-36+tlrc.HEAD \
37   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-37+tlrc.HEAD \
37   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-37+tlrc.HEAD \
37   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-37+tlrc.HEAD \
38   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-38+tlrc.HEAD \
38   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-38+tlrc.HEAD \
38   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-38+tlrc.HEAD \
39   fiction	 1P	   24  F      $data_dir/lms_1P_mean.sub-75+tlrc.HEAD \
39   fiction	 2P	   24  F      $data_dir/lms_2P_mean.sub-75+tlrc.HEAD \
39   fiction	 3P	   24  F      $data_dir/lms_3P_mean.sub-75+tlrc.HEAD \
40   fiction	 1P	   19  F      $data_dir/lms_1P_mean.sub-76+tlrc.HEAD \
40   fiction	 2P	   19  F      $data_dir/lms_2P_mean.sub-76+tlrc.HEAD \
40   fiction	 3P	   19  F      $data_dir/lms_3P_mean.sub-76+tlrc.HEAD \
41   fiction	 1P	   25  M      $data_dir/lms_1P_mean.sub-77+tlrc.HEAD \
41   fiction	 2P	   25  M      $data_dir/lms_2P_mean.sub-77+tlrc.HEAD \
41   fiction	 3P	   25  M      $data_dir/lms_3P_mean.sub-77+tlrc.HEAD \
42   fiction	 1P	   20  M      $data_dir/lms_1P_mean.sub-78+tlrc.HEAD \
42   fiction	 2P	   20  M      $data_dir/lms_2P_mean.sub-78+tlrc.HEAD \
42   fiction	 3P	   20  M      $data_dir/lms_3P_mean.sub-78+tlrc.HEAD \
43   fiction	 1P	   24  M      $data_dir/lms_1P_mean.sub-79+tlrc.HEAD \
43   fiction	 2P	   24  M      $data_dir/lms_2P_mean.sub-79+tlrc.HEAD \
43   fiction	 3P	   24  M      $data_dir/lms_3P_mean.sub-79+tlrc.HEAD \
44   fiction	 1P	   24  F      $data_dir/lms_1P_mean.sub-80+tlrc.HEAD \
44   fiction	 2P	   24  F      $data_dir/lms_2P_mean.sub-80+tlrc.HEAD \
44   fiction	 3P	   24  F      $data_dir/lms_3P_mean.sub-80+tlrc.HEAD 




# Citizenfour vs. 500days & Sunshine & Split

3dLME \
  -prefix ./group_results/pronoun_FIR/pronoun_c4_vs_fhdos_lms_split_lme \
  -mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
  -model "condition*movie+gender+age" \
  -qVars "age" \
  -qVarCenters "23" \
  -ranEff "~1" \
  -SS_type 3 \
  -resid ./group_results/pronoun_FIR/lme.pronoun_c4_vs_fhdos_lms_split.group.resid \
  -num_glt 6 \
  -gltLabel 1 1P_fiction     -gltCode 1 'movie : 1*fiction     condition : 1*1P' \
  -gltLabel 2 2P_fiction     -gltCode 2 'movie : 1*fiction     condition : 1*2P' \
  -gltLabel 3 3P_fiction     -gltCode 3 'movie : 1*fiction     condition : 1*3P' \
  -gltLabel 4 1P_nonfiction  -gltCode 4 'movie : 1*nonfiction  condition : 1*1P' \
  -gltLabel 5 2P_nonfiction  -gltCode 5 'movie : 1*nonfiction  condition : 1*2P' \
  -gltLabel 6 3P_nonfiction  -gltCode 6 'movie : 1*nonfiction  condition : 1*3P' \
  -dataTable \
Subj movie       condition age gender InputFile \
1    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-1+tlrc.HEAD \
1    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-1+tlrc.HEAD \
1    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-1+tlrc.HEAD \
2    fiction     1P        25  F      $data_dir/500dos_1P_mean.sub-2+tlrc.HEAD \
2    fiction     2P        25  F      $data_dir/500dos_2P_mean.sub-2+tlrc.HEAD \
2    fiction     3P        25  F      $data_dir/500dos_3P_mean.sub-2+tlrc.HEAD \
3    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-3+tlrc.HEAD \
3    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-3+tlrc.HEAD \
3    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-3+tlrc.HEAD \
4    fiction     1P        23  M      $data_dir/500dos_1P_mean.sub-4+tlrc.HEAD \
4    fiction     2P        23  M      $data_dir/500dos_2P_mean.sub-4+tlrc.HEAD \
4    fiction     3P        23  M      $data_dir/500dos_3P_mean.sub-4+tlrc.HEAD \
5    fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-5+tlrc.HEAD \
5    fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-5+tlrc.HEAD \
5    fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-5+tlrc.HEAD \
6    fiction     1P        25  M      $data_dir/500dos_1P_mean.sub-6+tlrc.HEAD \
6    fiction     2P        25  M      $data_dir/500dos_2P_mean.sub-6+tlrc.HEAD \
6    fiction     3P        25  M      $data_dir/500dos_3P_mean.sub-6+tlrc.HEAD \
7    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-7+tlrc.HEAD \
7    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-7+tlrc.HEAD \
7    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-7+tlrc.HEAD \
8    fiction     1P        23  F      $data_dir/500dos_1P_mean.sub-8+tlrc.HEAD \
8    fiction     2P        23  F      $data_dir/500dos_2P_mean.sub-8+tlrc.HEAD \
8    fiction     3P        23  F      $data_dir/500dos_3P_mean.sub-8+tlrc.HEAD \
9    fiction     1P        28  F      $data_dir/500dos_1P_mean.sub-9+tlrc.HEAD \
9    fiction     2P        28  F      $data_dir/500dos_2P_mean.sub-9+tlrc.HEAD \
9    fiction     3P        28  F      $data_dir/500dos_3P_mean.sub-9+tlrc.HEAD \
10   fiction     1P        31  M      $data_dir/500dos_1P_mean.sub-10+tlrc.HEAD \
10   fiction     2P        31  M      $data_dir/500dos_2P_mean.sub-10+tlrc.HEAD \
10   fiction     3P        31  M      $data_dir/500dos_3P_mean.sub-10+tlrc.HEAD \
11   fiction     1P        20  F      $data_dir/500dos_1P_mean.sub-11+tlrc.HEAD \
11   fiction     2P        20  F      $data_dir/500dos_2P_mean.sub-11+tlrc.HEAD \
11   fiction     3P        20  F      $data_dir/500dos_3P_mean.sub-11+tlrc.HEAD \
12   fiction     1P        19  M      $data_dir/500dos_1P_mean.sub-12+tlrc.HEAD \
12   fiction     2P        19  M      $data_dir/500dos_2P_mean.sub-12+tlrc.HEAD \
12   fiction     3P        19  M      $data_dir/500dos_3P_mean.sub-12+tlrc.HEAD \
13   fiction     1P        19  F      $data_dir/500dos_1P_mean.sub-13+tlrc.HEAD \
13   fiction     2P        19  F      $data_dir/500dos_2P_mean.sub-13+tlrc.HEAD \
13   fiction     3P        19  F      $data_dir/500dos_3P_mean.sub-13+tlrc.HEAD \
14   fiction     1P        38  M      $data_dir/500dos_1P_mean.sub-14+tlrc.HEAD \
14   fiction     2P        38  M      $data_dir/500dos_2P_mean.sub-14+tlrc.HEAD \
14   fiction     3P        38  M      $data_dir/500dos_3P_mean.sub-14+tlrc.HEAD \
15   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-15+tlrc.HEAD \
15   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-15+tlrc.HEAD \
15   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-15+tlrc.HEAD \
16   fiction     1P        50  F      $data_dir/500dos_1P_mean.sub-16+tlrc.HEAD \
16   fiction     2P        50  F      $data_dir/500dos_2P_mean.sub-16+tlrc.HEAD \
16   fiction     3P        50  F      $data_dir/500dos_3P_mean.sub-16+tlrc.HEAD \
17   fiction     1P        22  M      $data_dir/500dos_1P_mean.sub-17+tlrc.HEAD \
17   fiction     2P        22  M      $data_dir/500dos_2P_mean.sub-17+tlrc.HEAD \
17   fiction     3P        22  M      $data_dir/500dos_3P_mean.sub-17+tlrc.HEAD \
18   fiction     1P        53  M      $data_dir/500dos_1P_mean.sub-18+tlrc.HEAD \
18   fiction     2P        53  M      $data_dir/500dos_2P_mean.sub-18+tlrc.HEAD \
18   fiction     3P        53  M      $data_dir/500dos_3P_mean.sub-18+tlrc.HEAD \
19   fiction     1P        22  F      $data_dir/500dos_1P_mean.sub-19+tlrc.HEAD \
19   fiction     2P        22  F      $data_dir/500dos_2P_mean.sub-19+tlrc.HEAD \
19   fiction     3P        22  F      $data_dir/500dos_3P_mean.sub-19+tlrc.HEAD \
20   fiction     1P        43  M      $data_dir/500dos_1P_mean.sub-20+tlrc.HEAD \
20   fiction     2P        43  M      $data_dir/500dos_2P_mean.sub-20+tlrc.HEAD \
20   fiction     3P        43  M      $data_dir/500dos_3P_mean.sub-20+tlrc.HEAD \
21   nonfiction  1P        27  M      $data_dir/c4_1P_mean.sub-21+tlrc.HEAD \
21   nonfiction  2P        27  M      $data_dir/c4_2P_mean.sub-21+tlrc.HEAD \
21   nonfiction  3P        27  M      $data_dir/c4_3P_mean.sub-21+tlrc.HEAD \
22   nonfiction  1P        23  M      $data_dir/c4_1P_mean.sub-22+tlrc.HEAD \
22   nonfiction  2P        23  M      $data_dir/c4_2P_mean.sub-22+tlrc.HEAD \
22   nonfiction  3P        23  M      $data_dir/c4_3P_mean.sub-22+tlrc.HEAD \
23   nonfiction  1P        24  M      $data_dir/c4_1P_mean.sub-23+tlrc.HEAD \
23   nonfiction  2P        24  M      $data_dir/c4_2P_mean.sub-23+tlrc.HEAD \
23   nonfiction  3P        24  M      $data_dir/c4_3P_mean.sub-23+tlrc.HEAD \
24   nonfiction  1P        22  M      $data_dir/c4_1P_mean.sub-24+tlrc.HEAD \
24   nonfiction  2P        22  M      $data_dir/c4_2P_mean.sub-24+tlrc.HEAD \
24   nonfiction  3P        22  M      $data_dir/c4_3P_mean.sub-24+tlrc.HEAD \
25   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-25+tlrc.HEAD \
25   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-25+tlrc.HEAD \
25   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-25+tlrc.HEAD \
26   nonfiction  1P        26  F      $data_dir/c4_1P_mean.sub-26+tlrc.HEAD \
26   nonfiction  2P        26  F      $data_dir/c4_2P_mean.sub-26+tlrc.HEAD \
26   nonfiction  3P        26  F      $data_dir/c4_3P_mean.sub-26+tlrc.HEAD \
27   nonfiction  1P        21  M      $data_dir/c4_1P_mean.sub-27+tlrc.HEAD \
27   nonfiction  2P        21  M      $data_dir/c4_2P_mean.sub-27+tlrc.HEAD \
27   nonfiction  3P        21  M      $data_dir/c4_3P_mean.sub-27+tlrc.HEAD \
28   nonfiction  1P        20  F      $data_dir/c4_1P_mean.sub-28+tlrc.HEAD \
28   nonfiction  2P        20  F      $data_dir/c4_2P_mean.sub-28+tlrc.HEAD \
28   nonfiction  3P        20  F      $data_dir/c4_3P_mean.sub-28+tlrc.HEAD \
29   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-29+tlrc.HEAD \
29   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-29+tlrc.HEAD \
29   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-29+tlrc.HEAD \
30   nonfiction  1P        20  M      $data_dir/c4_1P_mean.sub-30+tlrc.HEAD \
30   nonfiction  2P        20  M      $data_dir/c4_2P_mean.sub-30+tlrc.HEAD \
30   nonfiction  3P        20  M      $data_dir/c4_3P_mean.sub-30+tlrc.HEAD \
31   nonfiction  1P        30  M      $data_dir/c4_1P_mean.sub-31+tlrc.HEAD \
31   nonfiction  2P        30  M      $data_dir/c4_2P_mean.sub-31+tlrc.HEAD \
31   nonfiction  3P        30  M      $data_dir/c4_3P_mean.sub-31+tlrc.HEAD \
32   nonfiction  1P        35  M      $data_dir/c4_1P_mean.sub-32+tlrc.HEAD \
32   nonfiction  2P        35  M      $data_dir/c4_2P_mean.sub-32+tlrc.HEAD \
32   nonfiction  3P        35  M      $data_dir/c4_3P_mean.sub-32+tlrc.HEAD \
33   nonfiction  1P        58  M      $data_dir/c4_1P_mean.sub-33+tlrc.HEAD \
33   nonfiction  2P        58  M      $data_dir/c4_2P_mean.sub-33+tlrc.HEAD \
33   nonfiction  3P        58  M      $data_dir/c4_3P_mean.sub-33+tlrc.HEAD \
34   nonfiction  1P        46  F      $data_dir/c4_1P_mean.sub-34+tlrc.HEAD \
34   nonfiction  2P        46  F      $data_dir/c4_2P_mean.sub-34+tlrc.HEAD \
34   nonfiction  3P        46  F      $data_dir/c4_3P_mean.sub-34+tlrc.HEAD \
35   nonfiction  1P        19  F      $data_dir/c4_1P_mean.sub-35+tlrc.HEAD \
35   nonfiction  2P        19  F      $data_dir/c4_2P_mean.sub-35+tlrc.HEAD \
35   nonfiction  3P        19  F      $data_dir/c4_3P_mean.sub-35+tlrc.HEAD \
36   nonfiction  1P        34  F      $data_dir/c4_1P_mean.sub-36+tlrc.HEAD \
36   nonfiction  2P        34  F      $data_dir/c4_2P_mean.sub-36+tlrc.HEAD \
36   nonfiction  3P        34  F      $data_dir/c4_3P_mean.sub-36+tlrc.HEAD \
37   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-37+tlrc.HEAD \
37   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-37+tlrc.HEAD \
37   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-37+tlrc.HEAD \
38   nonfiction  1P        21  F      $data_dir/c4_1P_mean.sub-38+tlrc.HEAD \
38   nonfiction  2P        21  F      $data_dir/c4_2P_mean.sub-38+tlrc.HEAD \
38   nonfiction  3P        21  F      $data_dir/c4_3P_mean.sub-38+tlrc.HEAD \
39   fiction	 1P	   24  F      $data_dir/lms_1P_mean.sub-75+tlrc.HEAD \
39   fiction	 2P	   24  F      $data_dir/lms_2P_mean.sub-75+tlrc.HEAD \
39   fiction	 3P	   24  F      $data_dir/lms_3P_mean.sub-75+tlrc.HEAD \
40   fiction	 1P	   19  F      $data_dir/lms_1P_mean.sub-76+tlrc.HEAD \
40   fiction	 2P	   19  F      $data_dir/lms_2P_mean.sub-76+tlrc.HEAD \
40   fiction	 3P	   19  F      $data_dir/lms_3P_mean.sub-76+tlrc.HEAD \
41   fiction	 1P	   25  M      $data_dir/lms_1P_mean.sub-77+tlrc.HEAD \
41   fiction	 2P	   25  M      $data_dir/lms_2P_mean.sub-77+tlrc.HEAD \
41   fiction	 3P	   25  M      $data_dir/lms_3P_mean.sub-77+tlrc.HEAD \
42   fiction	 1P	   20  M      $data_dir/lms_1P_mean.sub-78+tlrc.HEAD \
42   fiction	 2P	   20  M      $data_dir/lms_2P_mean.sub-78+tlrc.HEAD \
42   fiction	 3P	   20  M      $data_dir/lms_3P_mean.sub-78+tlrc.HEAD \
43   fiction	 1P	   24  M      $data_dir/lms_1P_mean.sub-79+tlrc.HEAD \
43   fiction	 2P	   24  M      $data_dir/lms_2P_mean.sub-79+tlrc.HEAD \
43   fiction	 3P	   24  M      $data_dir/lms_3P_mean.sub-79+tlrc.HEAD \
44   fiction	 1P	   24  F      $data_dir/lms_1P_mean.sub-80+tlrc.HEAD \
44   fiction	 2P	   24  F      $data_dir/lms_2P_mean.sub-80+tlrc.HEAD \
44   fiction	 3P	   24  F      $data_dir/lms_3P_mean.sub-80+tlrc.HEAD \
45   fiction	 1P	   45  F      $data_dir/split_1P_mean.sub-69+tlrc.HEAD \
45   fiction	 2P	   45  F      $data_dir/split_2P_mean.sub-69+tlrc.HEAD \
45   fiction	 3P	   45  F      $data_dir/split_3P_mean.sub-69+tlrc.HEAD \
46   fiction	 1P	   20  M      $data_dir/split_1P_mean.sub-70+tlrc.HEAD \
46   fiction	 2P	   20  M      $data_dir/split_2P_mean.sub-70+tlrc.HEAD \
46   fiction	 3P	   20  M      $data_dir/split_3P_mean.sub-70+tlrc.HEAD \
47   fiction	 1P	   29  M      $data_dir/split_1P_mean.sub-71+tlrc.HEAD \
47   fiction	 2P	   29  M      $data_dir/split_2P_mean.sub-71+tlrc.HEAD \
47   fiction	 3P	   29  M      $data_dir/split_3P_mean.sub-71+tlrc.HEAD \
48   fiction	 1P	   45  M      $data_dir/split_1P_mean.sub-72+tlrc.HEAD \
48   fiction	 2P	   45  M      $data_dir/split_2P_mean.sub-72+tlrc.HEAD \
48   fiction	 3P	   45  M      $data_dir/split_3P_mean.sub-72+tlrc.HEAD \
49   fiction	 1P	   20  F      $data_dir/split_1P_mean.sub-73+tlrc.HEAD \
49   fiction	 2P	   20  F      $data_dir/split_2P_mean.sub-73+tlrc.HEAD \
49   fiction	 3P	   20  F      $data_dir/split_3P_mean.sub-73+tlrc.HEAD \
50   fiction	 1P	   55  M      $data_dir/split_1P_mean.sub-74+tlrc.HEAD \
50   fiction	 2P	   55  M      $data_dir/split_2P_mean.sub-74+tlrc.HEAD \
50   fiction	 3P	   55  M      $data_dir/split_3P_mean.sub-74+tlrc.HEAD 




# 500days vs. Sunshine

3dLME \
  -prefix ./group_results/pronoun_FIR/pronoun_fhdos_vs_lms_lme \
  -mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
  -model "condition*movie+gender+age" \
  -qVars "age" \
  -qVarCenters "23" \
  -ranEff "~1" \
  -SS_type 3 \
  -resid ./group_results/pronoun_FIR/lme.pronoun_fhdos_vs_lms.group.resid \
  -num_glt 6 \
  -gltLabel 1 1P_fhdos     -gltCode 1 'movie : 1*fhdos     condition : 1*1P' \
  -gltLabel 2 2P_fhdos     -gltCode 2 'movie : 1*fhdos     condition : 1*2P' \
  -gltLabel 3 3P_fhdos     -gltCode 3 'movie : 1*fhdos     condition : 1*3P' \
  -gltLabel 4 1P_lms  -gltCode 4 'movie : 1*lms  condition : 1*1P' \
  -gltLabel 5 2P_lms  -gltCode 5 'movie : 1*lms  condition : 1*2P' \
  -gltLabel 6 3P_lms  -gltCode 6 'movie : 1*lms  condition : 1*3P' \
  -dataTable \
Subj movie       condition age gender InputFile \
1    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-1+tlrc.HEAD \
1    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-1+tlrc.HEAD \
1    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-1+tlrc.HEAD \
2    fhdos     1P        25  F      $data_dir/500dos_1P_mean.sub-2+tlrc.HEAD \
2    fhdos     2P        25  F      $data_dir/500dos_2P_mean.sub-2+tlrc.HEAD \
2    fhdos     3P        25  F      $data_dir/500dos_3P_mean.sub-2+tlrc.HEAD \
3    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-3+tlrc.HEAD \
3    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-3+tlrc.HEAD \
3    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-3+tlrc.HEAD \
4    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-4+tlrc.HEAD \
4    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-4+tlrc.HEAD \
4    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-4+tlrc.HEAD \
5    fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-5+tlrc.HEAD \
5    fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-5+tlrc.HEAD \
5    fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-5+tlrc.HEAD \
6    fhdos     1P        25  M      $data_dir/500dos_1P_mean.sub-6+tlrc.HEAD \
6    fhdos     2P        25  M      $data_dir/500dos_2P_mean.sub-6+tlrc.HEAD \
6    fhdos     3P        25  M      $data_dir/500dos_3P_mean.sub-6+tlrc.HEAD \
7    fhdos     1P        23  F      $data_dir/500dos_1P_mean.sub-7+tlrc.HEAD \
7    fhdos     2P        23  F      $data_dir/500dos_2P_mean.sub-7+tlrc.HEAD \
7    fhdos     3P        23  F      $data_dir/500dos_3P_mean.sub-7+tlrc.HEAD \
8    fhdos     1P        23  F      $data_dir/500dos_1P_mean.sub-8+tlrc.HEAD \
8    fhdos     2P        23  F      $data_dir/500dos_2P_mean.sub-8+tlrc.HEAD \
8    fhdos     3P        23  F      $data_dir/500dos_3P_mean.sub-8+tlrc.HEAD \
9    fhdos     1P        28  F      $data_dir/500dos_1P_mean.sub-9+tlrc.HEAD \
9    fhdos     2P        28  F      $data_dir/500dos_2P_mean.sub-9+tlrc.HEAD \
9    fhdos     3P        28  F      $data_dir/500dos_3P_mean.sub-9+tlrc.HEAD \
10   fhdos     1P        31  M      $data_dir/500dos_1P_mean.sub-10+tlrc.HEAD \
10   fhdos     2P        31  M      $data_dir/500dos_2P_mean.sub-10+tlrc.HEAD \
10   fhdos     3P        31  M      $data_dir/500dos_3P_mean.sub-10+tlrc.HEAD \
11   fhdos     1P        20  F      $data_dir/500dos_1P_mean.sub-11+tlrc.HEAD \
11   fhdos     2P        20  F      $data_dir/500dos_2P_mean.sub-11+tlrc.HEAD \
11   fhdos     3P        20  F      $data_dir/500dos_3P_mean.sub-11+tlrc.HEAD \
12   fhdos     1P        19  M      $data_dir/500dos_1P_mean.sub-12+tlrc.HEAD \
12   fhdos     2P        19  M      $data_dir/500dos_2P_mean.sub-12+tlrc.HEAD \
12   fhdos     3P        19  M      $data_dir/500dos_3P_mean.sub-12+tlrc.HEAD \
13   fhdos     1P        19  F      $data_dir/500dos_1P_mean.sub-13+tlrc.HEAD \
13   fhdos     2P        19  F      $data_dir/500dos_2P_mean.sub-13+tlrc.HEAD \
13   fhdos     3P        19  F      $data_dir/500dos_3P_mean.sub-13+tlrc.HEAD \
14   fhdos     1P        38  M      $data_dir/500dos_1P_mean.sub-14+tlrc.HEAD \
14   fhdos     2P        38  M      $data_dir/500dos_2P_mean.sub-14+tlrc.HEAD \
14   fhdos     3P        38  M      $data_dir/500dos_3P_mean.sub-14+tlrc.HEAD \
15   fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-15+tlrc.HEAD \
15   fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-15+tlrc.HEAD \
15   fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-15+tlrc.HEAD \
16   fhdos     1P        50  F      $data_dir/500dos_1P_mean.sub-16+tlrc.HEAD \
16   fhdos     2P        50  F      $data_dir/500dos_2P_mean.sub-16+tlrc.HEAD \
16   fhdos     3P        50  F      $data_dir/500dos_3P_mean.sub-16+tlrc.HEAD \
17   fhdos     1P        22  M      $data_dir/500dos_1P_mean.sub-17+tlrc.HEAD \
17   fhdos     2P        22  M      $data_dir/500dos_2P_mean.sub-17+tlrc.HEAD \
17   fhdos     3P        22  M      $data_dir/500dos_3P_mean.sub-17+tlrc.HEAD \
18   fhdos     1P        53  M      $data_dir/500dos_1P_mean.sub-18+tlrc.HEAD \
18   fhdos     2P        53  M      $data_dir/500dos_2P_mean.sub-18+tlrc.HEAD \
18   fhdos     3P        53  M      $data_dir/500dos_3P_mean.sub-18+tlrc.HEAD \
19   fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-19+tlrc.HEAD \
19   fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-19+tlrc.HEAD \
19   fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-19+tlrc.HEAD \
20   fhdos     1P        43  M      $data_dir/500dos_1P_mean.sub-20+tlrc.HEAD \
20   fhdos     2P        43  M      $data_dir/500dos_2P_mean.sub-20+tlrc.HEAD \
20   fhdos     3P        43  M      $data_dir/500dos_3P_mean.sub-20+tlrc.HEAD \
21   lms	 1P	   24  F      $data_dir/lms_1P_mean.sub-75+tlrc.HEAD \
21   lms	 2P	   24  F      $data_dir/lms_2P_mean.sub-75+tlrc.HEAD \
21   lms	 3P	   24  F      $data_dir/lms_3P_mean.sub-75+tlrc.HEAD \
22   lms	 1P	   19  F      $data_dir/lms_1P_mean.sub-76+tlrc.HEAD \
22   lms	 2P	   19  F      $data_dir/lms_2P_mean.sub-76+tlrc.HEAD \
22   lms	 3P	   19  F      $data_dir/lms_3P_mean.sub-76+tlrc.HEAD \
23   lms	 1P	   25  M      $data_dir/lms_1P_mean.sub-77+tlrc.HEAD \
23   lms	 2P	   25  M      $data_dir/lms_2P_mean.sub-77+tlrc.HEAD \
23   lms	 3P	   25  M      $data_dir/lms_3P_mean.sub-77+tlrc.HEAD \
24   lms	 1P	   20  M      $data_dir/lms_1P_mean.sub-78+tlrc.HEAD \
24   lms	 2P	   20  M      $data_dir/lms_2P_mean.sub-78+tlrc.HEAD \
24   lms	 3P	   20  M      $data_dir/lms_3P_mean.sub-78+tlrc.HEAD \
25   lms	 1P	   24  M      $data_dir/lms_1P_mean.sub-79+tlrc.HEAD \
25   lms	 2P	   24  M      $data_dir/lms_2P_mean.sub-79+tlrc.HEAD \
25   lms	 3P	   24  M      $data_dir/lms_3P_mean.sub-79+tlrc.HEAD \
26   lms	 1P	   24  F      $data_dir/lms_1P_mean.sub-80+tlrc.HEAD \
26   lms	 2P	   24  F      $data_dir/lms_2P_mean.sub-80+tlrc.HEAD \
26   lms	 3P	   24  F      $data_dir/lms_3P_mean.sub-80+tlrc.HEAD 




# 500days vs. Sunshine & Split

3dLME \
  -prefix ./group_results/pronoun_FIR/pronoun_fhdos_vs_lms__splitlme \
  -mask ./derivatives/epi_mask_c4_all/c4_all_95+tlrc \
  -model "condition*movie+gender+age" \
  -qVars "age" \
  -qVarCenters "23.5" \
  -ranEff "~1" \
  -SS_type 3 \
  -resid ./group_results/pronoun_FIR/lme.pronoun_fhdos_vs_lms_split.group.resid \
  -num_glt 6 \
  -gltLabel 1 1P_fhdos     -gltCode 1 'movie : 1*fhdos     condition : 1*1P' \
  -gltLabel 2 2P_fhdos     -gltCode 2 'movie : 1*fhdos     condition : 1*2P' \
  -gltLabel 3 3P_fhdos     -gltCode 3 'movie : 1*fhdos     condition : 1*3P' \
  -gltLabel 4 1P_lms_split  -gltCode 4 'movie : 1*lms_split  condition : 1*1P' \
  -gltLabel 5 2P_lms_split  -gltCode 5 'movie : 1*lms_split  condition : 1*2P' \
  -gltLabel 6 3P_lms_split -gltCode 6 'movie : 1*lms_split  condition : 1*3P' \
  -dataTable \
Subj movie       condition age gender InputFile \
1    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-1+tlrc.HEAD \
1    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-1+tlrc.HEAD \
1    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-1+tlrc.HEAD \
2    fhdos     1P        25  F      $data_dir/500dos_1P_mean.sub-2+tlrc.HEAD \
2    fhdos     2P        25  F      $data_dir/500dos_2P_mean.sub-2+tlrc.HEAD \
2    fhdos     3P        25  F      $data_dir/500dos_3P_mean.sub-2+tlrc.HEAD \
3    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-3+tlrc.HEAD \
3    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-3+tlrc.HEAD \
3    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-3+tlrc.HEAD \
4    fhdos     1P        23  M      $data_dir/500dos_1P_mean.sub-4+tlrc.HEAD \
4    fhdos     2P        23  M      $data_dir/500dos_2P_mean.sub-4+tlrc.HEAD \
4    fhdos     3P        23  M      $data_dir/500dos_3P_mean.sub-4+tlrc.HEAD \
5    fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-5+tlrc.HEAD \
5    fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-5+tlrc.HEAD \
5    fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-5+tlrc.HEAD \
6    fhdos     1P        25  M      $data_dir/500dos_1P_mean.sub-6+tlrc.HEAD \
6    fhdos     2P        25  M      $data_dir/500dos_2P_mean.sub-6+tlrc.HEAD \
6    fhdos     3P        25  M      $data_dir/500dos_3P_mean.sub-6+tlrc.HEAD \
7    fhdos     1P        23  F      $data_dir/500dos_1P_mean.sub-7+tlrc.HEAD \
7    fhdos     2P        23  F      $data_dir/500dos_2P_mean.sub-7+tlrc.HEAD \
7    fhdos     3P        23  F      $data_dir/500dos_3P_mean.sub-7+tlrc.HEAD \
8    fhdos     1P        23  F      $data_dir/500dos_1P_mean.sub-8+tlrc.HEAD \
8    fhdos     2P        23  F      $data_dir/500dos_2P_mean.sub-8+tlrc.HEAD \
8    fhdos     3P        23  F      $data_dir/500dos_3P_mean.sub-8+tlrc.HEAD \
9    fhdos     1P        28  F      $data_dir/500dos_1P_mean.sub-9+tlrc.HEAD \
9    fhdos     2P        28  F      $data_dir/500dos_2P_mean.sub-9+tlrc.HEAD \
9    fhdos     3P        28  F      $data_dir/500dos_3P_mean.sub-9+tlrc.HEAD \
10   fhdos     1P        31  M      $data_dir/500dos_1P_mean.sub-10+tlrc.HEAD \
10   fhdos     2P        31  M      $data_dir/500dos_2P_mean.sub-10+tlrc.HEAD \
10   fhdos     3P        31  M      $data_dir/500dos_3P_mean.sub-10+tlrc.HEAD \
11   fhdos     1P        20  F      $data_dir/500dos_1P_mean.sub-11+tlrc.HEAD \
11   fhdos     2P        20  F      $data_dir/500dos_2P_mean.sub-11+tlrc.HEAD \
11   fhdos     3P        20  F      $data_dir/500dos_3P_mean.sub-11+tlrc.HEAD \
12   fhdos     1P        19  M      $data_dir/500dos_1P_mean.sub-12+tlrc.HEAD \
12   fhdos     2P        19  M      $data_dir/500dos_2P_mean.sub-12+tlrc.HEAD \
12   fhdos     3P        19  M      $data_dir/500dos_3P_mean.sub-12+tlrc.HEAD \
13   fhdos     1P        19  F      $data_dir/500dos_1P_mean.sub-13+tlrc.HEAD \
13   fhdos     2P        19  F      $data_dir/500dos_2P_mean.sub-13+tlrc.HEAD \
13   fhdos     3P        19  F      $data_dir/500dos_3P_mean.sub-13+tlrc.HEAD \
14   fhdos     1P        38  M      $data_dir/500dos_1P_mean.sub-14+tlrc.HEAD \
14   fhdos     2P        38  M      $data_dir/500dos_2P_mean.sub-14+tlrc.HEAD \
14   fhdos     3P        38  M      $data_dir/500dos_3P_mean.sub-14+tlrc.HEAD \
15   fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-15+tlrc.HEAD \
15   fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-15+tlrc.HEAD \
15   fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-15+tlrc.HEAD \
16   fhdos     1P        50  F      $data_dir/500dos_1P_mean.sub-16+tlrc.HEAD \
16   fhdos     2P        50  F      $data_dir/500dos_2P_mean.sub-16+tlrc.HEAD \
16   fhdos     3P        50  F      $data_dir/500dos_3P_mean.sub-16+tlrc.HEAD \
17   fhdos     1P        22  M      $data_dir/500dos_1P_mean.sub-17+tlrc.HEAD \
17   fhdos     2P        22  M      $data_dir/500dos_2P_mean.sub-17+tlrc.HEAD \
17   fhdos     3P        22  M      $data_dir/500dos_3P_mean.sub-17+tlrc.HEAD \
18   fhdos     1P        53  M      $data_dir/500dos_1P_mean.sub-18+tlrc.HEAD \
18   fhdos     2P        53  M      $data_dir/500dos_2P_mean.sub-18+tlrc.HEAD \
18   fhdos     3P        53  M      $data_dir/500dos_3P_mean.sub-18+tlrc.HEAD \
19   fhdos     1P        22  F      $data_dir/500dos_1P_mean.sub-19+tlrc.HEAD \
19   fhdos     2P        22  F      $data_dir/500dos_2P_mean.sub-19+tlrc.HEAD \
19   fhdos     3P        22  F      $data_dir/500dos_3P_mean.sub-19+tlrc.HEAD \
20   fhdos     1P        43  M      $data_dir/500dos_1P_mean.sub-20+tlrc.HEAD \
20   fhdos     2P        43  M      $data_dir/500dos_2P_mean.sub-20+tlrc.HEAD \
20   fhdos     3P        43  M      $data_dir/500dos_3P_mean.sub-20+tlrc.HEAD \
21   lms_split	 1P	   24  F      $data_dir/lms_1P_mean.sub-75+tlrc.HEAD \
21   lms_split	 2P	   24  F      $data_dir/lms_2P_mean.sub-75+tlrc.HEAD \
21   lms_split	 3P	   24  F      $data_dir/lms_3P_mean.sub-75+tlrc.HEAD \
22   lms_split	 1P	   19  F      $data_dir/lms_1P_mean.sub-76+tlrc.HEAD \
22   lms_split	 2P	   19  F      $data_dir/lms_2P_mean.sub-76+tlrc.HEAD \
22   lms_split	 3P	   19  F      $data_dir/lms_3P_mean.sub-76+tlrc.HEAD \
23   lms_split	 1P	   25  M      $data_dir/lms_1P_mean.sub-77+tlrc.HEAD \
23   lms_split	 2P	   25  M      $data_dir/lms_2P_mean.sub-77+tlrc.HEAD \
23   lms_split	 3P	   25  M      $data_dir/lms_3P_mean.sub-77+tlrc.HEAD \
24   lms_split	 1P	   20  M      $data_dir/lms_1P_mean.sub-78+tlrc.HEAD \
24   lms_split	 2P	   20  M      $data_dir/lms_2P_mean.sub-78+tlrc.HEAD \
24   lms_split	 3P	   20  M      $data_dir/lms_3P_mean.sub-78+tlrc.HEAD \
25   lms_split	 1P	   24  M      $data_dir/lms_1P_mean.sub-79+tlrc.HEAD \
25   lms_split	 2P	   24  M      $data_dir/lms_2P_mean.sub-79+tlrc.HEAD \
25   lms_split	 3P	   24  M      $data_dir/lms_3P_mean.sub-79+tlrc.HEAD \
26   lms_split	 1P	   24  F      $data_dir/lms_1P_mean.sub-80+tlrc.HEAD \
26   lms_split	 2P	   24  F      $data_dir/lms_2P_mean.sub-80+tlrc.HEAD \
26   lms_split	 3P	   24  F      $data_dir/lms_3P_mean.sub-80+tlrc.HEAD \
27   lms_split	 1P	   45  F      $data_dir/split_1P_mean.sub-69+tlrc.HEAD \
27   lms_split	 2P	   45  F      $data_dir/split_2P_mean.sub-69+tlrc.HEAD \
27   lms_split	 3P	   45  F      $data_dir/split_3P_mean.sub-69+tlrc.HEAD \
28   lms_split	 1P	   20  M      $data_dir/split_1P_mean.sub-70+tlrc.HEAD \
28   lms_split	 2P	   20  M      $data_dir/split_2P_mean.sub-70+tlrc.HEAD \
28   lms_split	 3P	   20  M      $data_dir/split_3P_mean.sub-70+tlrc.HEAD \
29   lms_split	 1P	   29  M      $data_dir/split_1P_mean.sub-71+tlrc.HEAD \
29   lms_split	 2P	   29  M      $data_dir/split_2P_mean.sub-71+tlrc.HEAD \
29   lms_split	 3P	   29  M      $data_dir/split_3P_mean.sub-71+tlrc.HEAD \
30   lms_split	 1P	   45  M      $data_dir/split_1P_mean.sub-72+tlrc.HEAD \
30   lms_split	 2P	   45  M      $data_dir/split_2P_mean.sub-72+tlrc.HEAD \
30   lms_split	 3P	   45  M      $data_dir/split_3P_mean.sub-72+tlrc.HEAD \
31   lms_split	 1P	   20  F      $data_dir/split_1P_mean.sub-73+tlrc.HEAD \
31   lms_split	 2P	   20  F      $data_dir/split_2P_mean.sub-73+tlrc.HEAD \
31   lms_split	 3P	   20  F      $data_dir/split_3P_mean.sub-73+tlrc.HEAD \
32   lms_split	 1P	   55  M      $data_dir/split_1P_mean.sub-74+tlrc.HEAD \
32   lms_split	 2P	   55  M      $data_dir/split_2P_mean.sub-74+tlrc.HEAD \
32   lms_split	 3P	   55  M      $data_dir/split_3P_mean.sub-74+tlrc.HEAD 




