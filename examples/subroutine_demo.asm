; ================================================
; SUBROUTINE DEMONSTRATION
; ================================================
; Shows how to use JSR/RTS for subroutines
; Calculates factorial of a number
; ================================================

        ORG  $0100

; Constants
NUMBER  EQU  $05            ; Calculate 5! = 120

; Main Program
MAIN    LDAA #NUMBER        ; Load number to calculate
        JSR  FACTORIAL      ; Call factorial subroutine
        STAA $0200          ; Store result
        SWI                 ; End program

; Factorial Subroutine
; Input: A = number
; Output: A = factorial
; Uses: A, B
FACTORIAL
        CMPA #$00           ; Check if zero
        BEQ  FACT_ZERO      ; Return 1 if zero
        CMPA #$01           ; Check if one
        BEQ  FACT_ONE       ; Return 1 if one
        
        PSHA                ; Save input
        DECA                ; n-1
        JSR  FACTORIAL      ; Recursive call
        PULB                ; Get original number
        
MULT    DECB                ; Multiply by repeated addition
        BEQ  MULT_DONE
        PSHA                ; Save accumulator
        ADDA 0,X            ; Add
        PULA
        BRA  MULT
        
MULT_DONE
        RTS
        
FACT_ZERO
FACT_ONE
        LDAA #$01           ; Return 1
        RTS

        END

; Result: 5! = 120 ($78) stored at $0200
