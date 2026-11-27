PROGRAM LIST

*** P0

     MAC π GSBP5 MinF 
     "Finding π " PAUSE

*** P1

     GSBP0 
     "Leibniz " PAUSE 
     1 Min01 4
LBL0 Min1F ÷ MR01 = M+00 
     1 M+2F 
     MR00 FIX9 "#" MR2F 
     MR00 GSBP5 x=F GOTO1 
     2 M+01 
     MR1F ± GOTO0
LBL1 PAUSE " AR2F steps"

*** P2

     GSBP0 
     "SternBrocot" PAUSE 
     RAD 3 Min00 
     1 Min01 
     4 Min02 
     1 Min03 
     9 Min06
LBL1 1 M+2F 
     MR00 + MR02 = Min04 
     MR01 + MR03 = Min05 
     ( MR04 ÷ MR05 ) sin Min07 
     MR07 ABS − MR06 = x≥0 GOTO2 
     MR07 ABS Min06 
     MR04 ÷ MR05 = Min08 
     "#" MR2F 
     MR08 GSBP5 x=F GOTO4
LBL2 MR07 x≥0 GOTO3 
     MR04 Min02 
     MR05 Min03 GOTO1
LBL3 MR04 Min00 
     MR05 Min01 GOTO1
LBL4 " AR2F steps" HLT 
     " AR04 / AR05 "

*** P3

     GSBP0 
     "Nilakantha" PAUSE 
     2 Min01 
     3 Min02 Min00 
     4 Min03
LBL0 Min1F ÷ ( MR01 × MR02 × MR03 ) = M+00 
     1 M+2F 
     MR00 FIX9 "#" MR2F 
     MR00 GSBP5 x=F GOTO1 
     2 M+01 M+02 M+03 
     MR1F ± GOTO0
LBL1 PAUSE " AR2F steps"

*** P4

     GSBP0 
     "Archimedes" PAUSE 
     6 Min00 
     1 Min01
LBL0 1 M+2F 
     MR01 × MR00 ÷ 2 = Min02 "#" MR2F 
     MR02 GSBP5 x=F GOTO1 
     MR00 × 2 = Min00 
     MR01 ÷ ( 2 + ( 4 − MR01 x² ) √ ) √ = Min01 GOTO0
LBL1 PAUSE " AR2F steps"

*** P5

     × 10000000 = 
     INT ÷ 10000000 =
