; ================================================
; SORTING ALGORITHM - BUBBLE SORT
; ================================================
; Sorts an array of bytes in ascending order
; using bubble sort algorithm
; ================================================

        ORG  $0100

; Data to sort
DATA    FCB  $45, $23, $67, $12, $89, $34, $56, $78
SIZE    EQU  8              ; Array size

; Main Program
START   LDAB #SIZE-1        ; Outer loop counter

OUTER   PSHB                ; Save outer counter
        LDX  #DATA          ; Point to start of array
        LDAB #SIZE-1        ; Inner loop counter
        
INNER   LDAA 0,X            ; Load current element
        CMPA 1,X            ; Compare with next
        BLS  NO_SWAP        ; Skip if in order (A <= next)
        
        ; Swap elements
        PSHA                ; Save A
        LDAA 1,X            ; Load next element
        STAA 0,X            ; Store in current position
        PULA                ; Restore original A
        STAA 1,X            ; Store in next position
        
NO_SWAP INX                 ; Move to next element
        DECB                ; Decrement inner counter
        BNE  INNER          ; Continue inner loop
        
        PULB                ; Restore outer counter
        DECB                ; Decrement it
        BNE  OUTER          ; Continue outer loop
        
DONE    SWI                 ; End program
        END

; Sorted result at $0100:
; $12, $23, $34, $45, $56, $67, $78, $89
