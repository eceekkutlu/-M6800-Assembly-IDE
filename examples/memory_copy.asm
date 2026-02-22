; ================================================
; MEMORY BLOCK COPY ROUTINE
; ================================================
; Copies a block of memory from one location
; to another using indexed addressing
; ================================================

        ORG  $0100

; Constants
SOURCE  EQU  $1000          ; Source address
DEST    EQU  $2000          ; Destination address
SIZE    EQU  $20            ; Block size (32 bytes)

; Initialize source data (for testing)
        ORG  SOURCE
        FCB  $00, $11, $22, $33, $44, $55, $66, $77
        FCB  $88, $99, $AA, $BB, $CC, $DD, $EE, $FF
        FCB  $10, $21, $32, $43, $54, $65, $76, $87
        FCB  $98, $A9, $BA, $CB, $DC, $ED, $FE, $0F

; Main program
        ORG  $0100
        
COPY    LDX  #SOURCE        ; X points to source
        LDAB #SIZE          ; B = byte counter
        
CPLOOP  LDAA 0,X            ; Load byte from source
        STAA DEST-SOURCE,X  ; Store to destination
        INX                 ; Advance pointer
        DECB                ; Decrement counter
        BNE  CPLOOP         ; Continue if not done
        
        SWI                 ; End program
        END

; To verify: Check memory at $2000
; Should match memory at $1000
