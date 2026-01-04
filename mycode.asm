.MODEL SMALL
.STACK 100h

.DATA
    onMsg   DB 13,10,"STATUS: ON$"
    offMsg  DB 13,10,"STATUS: OFF$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

LOOP_INPUT:
    ; Ambil input keyboard
    MOV AH, 01h
    INT 21h
    MOV BL, AL

    ; Cek input
    CMP BL, '1'
    JE STATUS_ON

    CMP BL, '0'
    JE STATUS_OFF

    CMP BL, 'Q'
    JE EXIT

    JMP LOOP_INPUT

STATUS_ON:
    LEA DX, onMsg
    MOV AH, 09h
    INT 21h
    JMP LOOP_INPUT

STATUS_OFF:
    LEA DX, offMsg
    MOV AH, 09h
    INT 21h
    JMP LOOP_INPUT

EXIT:
    MOV AH, 4Ch
    INT 21h

MAIN ENDP
END MAIN
