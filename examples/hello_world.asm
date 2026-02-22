; ================================================
; HELLO WORLD PROGRAM FOR M6800
; ================================================
; This program demonstrates basic output
; by storing "HELLO" in memory
; ================================================

        ORG  $0100          ; Program starts at $0100

; Constants
MSG_ADDR EQU $0200         ; Message storage location

; Main Program
START   LDX  #MSG_ADDR     ; Point X to message area
        LDAA #'H'           ; Load 'H'
        STAA 0,X            ; Store first character
        INX                 ; Move to next position
        
        LDAA #'E'           ; Load 'E'
        STAA 0,X
        INX
        
        LDAA #'L'           ; Load 'L'
        STAA 0,X
        INX
        
        LDAA #'L'           ; Load 'L'
        STAA 0,X
        INX
        
        LDAA #'O'           ; Load 'O'
        STAA 0,X
        INX
        
        LDAA #$00           ; Null terminator
        STAA 0,X
        
        SWI                 ; End program
        END
