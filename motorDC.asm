LIST P=16F84A
INCLUDE <P16F84A.INC>

__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC

;=====================
; VARIABLES
;=====================
c1  EQU 0x0C
c2  EQU 0x0D

errorlevel -302  

ORG 0
GOTO INIT

;=====================
; INICIALIZACIÓN
;=====================
INIT:
        BSF STATUS,RP0

        MOVLW b'00000100'      ; RA2 entrada (sensor)
        MOVWF TRISA

        CLRF TRISB             ; PORTB salida

        BCF STATUS,RP0

        CLRF PORTA
        CLRF PORTB

;=====================
; LOOP PRINCIPAL
;=====================
MAIN:

        BSF PORTB,4        ; Habilita motor (ENABLE = 1)

        BTFSS PORTA,2      ; ¿RA2 = 1? (obstáculo)
        GOTO IZQUIERDA     ; NO ? izquierda

        GOTO DERECHA       ; SÍ ? derecha

;=====================
; GIRO IZQUIERDA
;=====================
IZQUIERDA:
        BCF PORTB,1        ; RB1 = 0
        BSF PORTB,0        ; RB0 = 1
        CALL RETARDO
        GOTO MAIN

;=====================
; GIRO DERECHA
;=====================
DERECHA:
        BSF PORTB,1        ; RB1 = 1
        BCF PORTB,0        ; RB0 = 0
        CALL RETARDO
        GOTO MAIN

;=====================
; RETARDO
;=====================
RETARDO:
        MOVLW d'100'
        MOVWF c1

R1:
        MOVLW d'255'
        MOVWF c2

R2:
        DECFSZ c2,f
        GOTO R2

        DECFSZ c1,f
        GOTO R1

        RETURN

END
