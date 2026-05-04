LIST P=16F84A
INCLUDE <P16F84A.INC>

__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

;=====================
; VARIABLES
;=====================
c1  EQU 0x0C
c2  EQU 0x0D
c3  EQU 0x0E
cont EQU 0x0F

errorlevel -302  

ORG 0
GOTO INIT

;=====================
; INICIALIZACIÓN
;=====================
INIT:
        BSF STATUS,RP0
        CLRF TRISB
        MOVLW b'00000100'
        MOVWF TRISA
        BCF STATUS,RP0

        CLRF PORTB

;=====================
; LOOP PRINCIPAL
;=====================
MAIN:

        BTFSC PORTA,2
        GOTO HOLA

        GOTO TUESDAY

;=====================
; TUESDAYISC2026
;=====================
TUESDAY:
        CLRF cont

LOOP_TUE:
        MOVF cont,W
        CALL TABLA_TUE
        MOVWF PORTB
        CALL MOSTRAR_LENTO

        INCF cont,F
        MOVLW d'14'
        SUBWF cont,W
        BTFSS STATUS,Z
        GOTO LOOP_TUE

        GOTO MAIN

;=====================
; HOLACHAPO2026
;=====================
HOLA:
        CLRF cont

LOOP_HOLA:
        MOVF cont,W
        CALL TABLA_HOLA
        MOVWF PORTB
        CALL MOSTRAR_LENTO

        INCF cont,F
        MOVLW d'10'       ; ahora son 10 caracteres
        SUBWF cont,W
        BTFSS STATUS,Z
        GOTO LOOP_HOLA

        GOTO MAIN

;=====================
; TABLA TUESDAYISC2026
;=====================
TABLA_TUE:
        ADDWF PCL,F
        RETLW b'01111000' ; t
        RETLW b'00111110' ; U
        RETLW b'01111001' ; E
        RETLW b'01101101' ; S
        ;RETLW b'01111000' ; t
        RETLW b'01011110' ; d
        RETLW b'01110111' ; A
        RETLW b'01101110' ; y
        RETLW b'00000110' ; I
        RETLW b'01101101' ; S
        RETLW b'00111001' ; C
        RETLW b'01011011' ; 2
        RETLW b'00111111' ; 0
        RETLW b'01011011' ; 2
        RETLW b'01111101' ; 6

;=====================
; TABLA HOLACHAPO2026
;=====================
TABLA_HOLA:
        ADDWF PCL,F
        RETLW b'01110110' ; H
        RETLW b'00111111' ; O
		RETLW 0x38  ;L
        RETLW b'01110111' ; A
        RETLW b'00111001' ; C
        RETLW b'01110110' ; H
        RETLW b'01110111' ; A
        RETLW b'01110011' ; P
        RETLW b'00111111' ; O
        RETLW b'01101101' ; 5

;=====================
; MOSTRAR LENTO
;=====================
MOSTRAR_LENTO:
        MOVLW d'12'
        MOVWF c3

REPITE:
        CALL RETARDO
        DECFSZ c3,F
        GOTO REPITE
        RETURN

;=====================
; RETARDO
;=====================
RETARDO:
        MOVLW d'200'
        MOVWF c1

R1:
        MOVLW d'255'
        MOVWF c2

R2:
        DECFSZ c2,F
        GOTO R2

        DECFSZ c1,F
        GOTO R1

        RETURN

END
