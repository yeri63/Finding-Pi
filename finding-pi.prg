PROGRAM LIST

*** P0
     MAC                         ; Clear all memory registers.
     π FIX 8                     ; Set Pi to 8 sig digits.
     MinF                        ; Save target Pi in M0F.
     "Piece of π " PAUSE         ; Display program title.
     0                           ; Reset the screen if P0 was pressed.
     HLT 0                       ; Reset display.

*** P1
     GSBP0                       ; Display program title and initialize memory.
     "Leibniz " PAUSE            ; Display Pi method.
     1 Min02                     ; Initial odd denominator = 1 in M02.
     4                           ; Initial alternating signed numerator = 4 in M01.
LBL0                             ; Start of loop.
     Min01 ÷ MR02 = M+03         ; Add (+/- 4 / n) to running Pi sum in M03.
     ISZ                         ; Update step counter.
     MR03 FIX8 "#"               ; Display current value of Pi.
     MR00                        ; Display current step if HLT button was pressed.
     MR03                        ; Recall calculated Pi.
     FIX8                        ; Reduce to 8 sig digits.
     x=F GOTO1                   ; Compare to Pi to target, and exit when they match.
     2 M+02                      ; Store next odd denominator in M02.
     MR01 ±                      ; Flip sign of numerator.
     GOTO0                       ; Repeat loop.
LBL1 
     PAUSE " AR00 steps"         ; Display number of steps to reach Pi.

*** P2
     GSBP0                       ; Display program title and initialize memory.
     "Nilakantha" PAUSE          ; Display Pi method.
     2 Min01                     ; First integer 2 in M01.
     3 Min02 Min04               ; Second integer 3 in M02, init Pi estimate in M04.
     4 Min03                     ; Third integer 4 in M03, init 4 to numerator in M1F.
LBL0 
     Min1F ÷                     
     ( MR01 × MR02 × MR03 ) =    ; Compute +/- 4 / (a * b * c)
     M+04                        ; Add result to running Pi estimate.
     ISZ                         ; Update step counter.
     MR04 FIX8 "#"               ; Reduce calc pi to 8 sig digits.
     MR00                        ; Display current step if HLT was pressed.
     MR04 FIX8                   ; Reduce calc pi to 8 sig digits.
     x=F GOTO1                   ; Compare to Pi to target, and exit when they match.
     2 M+01 M+02 M+03            ; Update a, b, and c in denominator.
     MR1F ± GOTO0                ; Flip sign of numerator.
LBL1 
     PAUSE " AR00 steps"         ; Display number of steps to reach Pi.
     HLT 0                       ; Reset display.

*** P3
     GSBP0                       ; Display program title and initialize memory.
     "SternBrocot" PAUSE         ; Display Pi method.
     RAD                         ; Force Radian mode.
     3 Min01                     ; a = 3 (lower num)
     1 Min02                     ; b = 1 (lower den)
     4 Min03                     ; c = 4 (upper num)
     1 Min04                     ; d = 1 (upper den)
     9 Min07                     ; Initial best_error = 9
LBL0 
     ISZ                         ; Update step counter in M00.
     MR01 + MR03 = Min05         ; m_num = a + c 
     MR02 + MR04 = Min06         ; m_den = b + d
     ( MR05 ÷ MR06 ) sin Min08   ; Compute sin(mediant) once and store in M08.
     MR08 ABS − MR07 =           ; |sin(mediant)| - best_error
     x≥0 GOTO1                   ; Skip display if >= best_error
     MR08 ABS Min07              ; Update new smallest |sin(mediant)| in M07.
     MR05 ÷ MR06 = Min09         ; Save current value of Pi in M09.
     FIX8                        ; Reduce calc pi to 8 sig digits.
     "#"                         ; Display current value of Pi.
     MR00                        ; Display current step if HLT was pressed.
     MR09 FIX8                   ; Reduce calc Pi to 8 sig digits.
     x=F GOTO3                   ; Compare to Pi to target, and exit when they match.
LBL1 
     MR08 x≥0 GOTO2              ; If sin(mediant) >= 0 (mediant <= pi), jump to LBL2.
                                 ; Update upper bound.
     MR05 Min03                  ; c = m_num
     MR06 Min04                  ; d = m_den
     GOTO0
LBL2                             ; Update lower bound.
     MR05 Min01                  ; a = m_num
     MR06 Min02                  ; b = m_den
     GOTO0 
LBL3                             ; Exit and display results.
     " AR00 steps" HLT           ; Show number of steps to reach Pi.
     " AR05 / AR06 "             ; Show fraction equivalent of Pi.
     HLT 0                       ; Reset display.

*** P4
     GSBP0                       ; Display program title and initialize memory.
     "Archimedes" PAUSE          ; Display Pi method.
     6 Min01                     ; Initial sides N = 6 in M01
     1 Min02                     ; Initial side length s = 1 in M02
LBL0                             ; Start of loop.
     ISZ                         ; Update step counter.
     MR02 × MR01 ÷ 2 = Min03     ; Calculate Pi estimate (s * N) / 2
     FIX8                        ; Reduce calc Pi to 8 sig digits.
     "#"                         ; Display current approximation.
     MR00                        ; Display current step if HLT button is pressed.
     MR03 FIX8                   ; Reduce calc Pi to 8 sig digits.
     x=F GOTO1                   ; Compare to Pi to target, and exit when they match.
     MR01 × 2 = Min01            ; Double the number of sides. N = N * 2
     MR02 ÷ ( 2 +                ; Calculate s / sqrt(2 + sqrt(4 - s^2))
     ( 4 − MR02 x² ) √ 
     ) √ = Min02                 ; Set new side length.
     GOTO0                       ; Repeat loop.
LBL1 
     PAUSE " AR00 steps"         ; Show number of steps to reach Pi.
     HLT 0                       ; Reset display.
