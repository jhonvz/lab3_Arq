TITLE "PreLabo3"
.MODEL SMALL
.STACK 64

.DATA
;*******************VARIABLES PRELAB3************************
MESSERROR DB '****ERROR****', '$'
PATHNAME DB	'C:archivo1.txt',0
FILEHAND DW ?
WORDS DW 30 DUP(' '), '$'

.386
.CODE
MAIN	PROC FAR
BEGIN:  
		MOV AX,@DATA ;Mover direccion DSEG a AX
        MOV DS,AX ;Mover direccion de DSEG a DS
		MOV ES, AX
;**************************PRELABORATORIO3************************************
ABRIRA:
		MOV AH, 3DH
		MOV AL, 00
		LEA DX, PATHNAME
		INT 21H
		JC ERROR1
		MOV FILEHAND, AX
LEERA:
		MOV AH, 3FH
		MOV BX, FILEHAND
		MOV DX, WORDS
		MOV CX, 30
		INT 21H
		JC ERROR1
		LEA DX, WORDS
		CALL OUTPUT
		JMP CIERRA
		
ERROR1:
		LEA DX, MESSERROR
		CALL OUTPUT
CIERRA:
		MOV AH, 3EH
		MOV BX, FILEHAND
		INT 21H
		;RET
		
	
MOV AH,4CH
           INT 21H

;*****************************************************************************
MAIN	ENDP



OUTPUT PROC NEAR
	PUSH AX
	MOV AH, 09H
	INT 21H
	POP AX
	RET
OUTPUT ENDP

        END  MAIN