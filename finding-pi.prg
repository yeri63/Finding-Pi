PROGRAM LIST

*** P0
     MAC                         ; Clear all memory.
     π GSBP5                     ; Set Pi to 7 sig digits.
     MinF                        ; Save target Pi in M0F.
     "Piece of π " PAUSE         ; Display program title.
     0                           ; Reset the screen if P0 was pressed.

*** P1
     GSBP0                       ; Display program title and initialize memory.
     "Leibniz " PAUSE            ; Display Pi method.
     1 Min02                     ; Initial odd denominator = 1 in M02.
     4                           ; Initial alternating numerator = 4 in M01.

LBL0                             ; Start of loop.
     Min01 ÷ MR02 = M+00         ; Add (+/- 4 / n) to running Pi sum in M00.
     1 M+1F                      ; Update step counter.
     MR00 FIX9 "#"               ; Display current value of Pi.
     MR1F                        ; Display current step if HLT button was pressed.
     MR00 GSBP5                  ; Reduce Pi to 7 sig digits.
     x=F GOTO1                   ; Compare to Pi to target, and exit when they match.
     2 M+02                      ; Store next odd denominator in M02.
     MR01 ±                      ; Flip sign of numerator.
     GOTO0                       ; Repeat loop.

LBL1 
     PAUSE " AR1F steps"         ; Display number of steps to reach Pi.

*** P2
     GSBP0                       ; Display program title and initialize memory.
     "SternBrocot" PAUSE         ; Display Pi method.
     RAD                         ; Force Radian mode.
     3 Min00                     ; a = 3 (lower num)
     1 Min01                     ; b = 1 (lower den)
     4 Min02                     ; c = 4 (upper num)
     1 Min03                     ; d = 1 (upper den)
     9 Min06                     ; Initial best_error = 9

LBL1 
     1 M+1F                      ; Update step counter in M1F.
     MR00 + MR02 = Min04         ; m_num = a + c 
     MR01 + MR03 = Min05         ; m_den = b + d

     ( MR04 ÷ MR05 ) sin Min07   ; Compute sin(mediant) once and store in M07.

     MR07 ABS − MR06 =           ; |sin(mediant)| - best_error
     x≥0 GOTO2                   ; Skip display if >= best_error

     MR07 ABS Min06              ; Update new smallest |sin(mediant)| in M06.
     MR04 ÷ MR05 = Min08         ; Save current value of Pi in M08.
     "#"                         ; Display current value of Pi.
     MR1F                        ; Display current step if HLT was pressed.
     MR08 GSBP5                  ; Reduce Pi to 7 sig digits.
     x=F GOTO4                   ; Compare to Pi to target, and exit when they match.

LBL2 
     MR07 x≥0 GOTO3              ; If sin(mediant) >= 0 (mediant <= pi), jump to LBL3.
                                 ; Update upper bound.
     MR04 Min02                  ; c = m_num
     MR05 Min03                  ; d = m_den
     GOTO1

LBL3                             ; Update lower bound.
     MR04 Min00                  ; a = m_num
     MR05 Min01                  ; b = m_den
     GOTO1 

LBL4                             ; Exit and display results.
     " AR1F steps" HLT           ; Show number of steps to reach Pi.
     " AR04 / AR05 "             ; Show fraction equivalent of Pi.

*** P3
     GSBP0                       ; Display program title and initialize memory.
     "Nilakantha" PAUSE          ; Display Pi method.
     2 Min01 
     3 Min02 Min00 
     4 Min03

LBL0 
     Min2F ÷ 
     ( MR01 × MR02 × MR03 ) = 
     M+00 
     1 M+1F 
     MR00 FIX9 "#" 
     MR1F 
     MR00 GSBP5 
     x=F GOTO1 
     2 M+01 M+02 M+03 
     MR2F ± GOTO0

LBL1 
     PAUSE " AR1F steps"

*** P4
     GSBP0                       ; Display program title and initialize memory.
     "Archimedes" PAUSE          ; Display Pi method.
     6 Min00                     ; Initial sides N = 6 in M00
     1 Min01                     ; Initial side length s = 1 in M01

LBL0                             ; Start of loop.
     1 M+1F                      ; Update step counter.
     MR01 × MR00 ÷ 2 =           ; Calculate Pi estimate (s * N) / 2
     Min02                       ; Save this for comparing to Pi.
     "#"                         ; Display current approximation.
     MR1F                        ; Display current step if HLT button is pressed.
     MR02 GSBP5                  ; Reduce Pi to 7 sig digits.
     x=F GOTO1                   ; Compare to Pi to target, and exit when they match.
     MR00 × 2 =                  ; Double the number of sides. N = N * 2
     Min00
     MR01 ÷ (                    ; Calculate s / sqrt(2 + sqrt(4 - s^2))
     2 + ( 4 − MR01 x² ) √ 
     ) √ = 
     Min01                       ; Save new side length s in M01
     GOTO0                       ; Repeat loop.

LBL1 
     PAUSE " AR1F steps"         ; Show number of steps to reach Pi.

*** P5
     × 10000000 =                ; FRAC function to save only 7 sig digits.
     INT ÷ 10000000 =            ; Replaces broken FRAC on calculator emulator.
