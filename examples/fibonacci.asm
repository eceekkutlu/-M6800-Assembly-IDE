; ================================================
; FIBONACCI SEQUENCE GENERATOR
; ================================================
; Generates first 10 Fibonacci numbers
; and stores them in memory
; ================================================

        ORG  $0100

; Constants
COUNT   EQU  10             ; Number of values to generate
RESULT  EQU  $0300          ; Result storage location

; Main Program
START   LDX  #RESULT        ; Point to result area
        LDAA #$00           ; First Fibonacci number (0)
        STAA 0,X            ; Store it
        INX
        
        LDAA #$01           ; Second Fibonacci number (1)
        STAA 0,X            ; Store it
        INX
        
        LDAB #COUNT-2       ; Counter (already have 2 numbers)
        
LOOP    PSHA                ; Save current number
        ADDA 1,X            ; Add previous number
        STAA 0,X            ; Store result
        INX                 ; Move to next position
        PULA                ; Restore for next iteration
        TAB                 ; A becomes previous
        LDAA 0,X            ; Load current
        DECB                ; Decrement counter
        BNE  LOOP           ; Continue if not done
        
DONE    SWI                 ; End program
        END

; Expected results at $0300:
; 00 01 01 02 03 05 08 0D 15 22
; (0, 1, 1, 2, 3, 5, 8, 13, 21, 34 in decimal)
