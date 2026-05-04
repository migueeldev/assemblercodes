          LIST P=16F84A
        INCLUDE "P16F84A.INC"

        __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

TEMP    EQU 0x0C

        ORG 0x00
        GOTO INIT

;=====================
; INICIALIZACIÓN
;=====================
INIT:
        BSF STATUS, RP0        ; Banco 1

        MOVLW b'00000111'      ; RA0, RA1, RA2 como entradas
        MOVWF TRISA

        MOVLW b'00000000'      ; PORTB como salida
        MOVWF TRISB

        BCF STATUS, RP0        ; Banco 0

        CLRF PORTB             ; Apagar LEDs

;=====================
; LOOP PRINCIPAL
;=====================
MAIN:
        MOVF PORTA, W
        ANDLW b'00000111'
        MOVWF TEMP

; PRIORIDAD: ROJO > AMARILLO > VERDE

        BTFSC TEMP, 2          ; RA2 (rojo)
        GOTO LED_ROJO

        BTFSC TEMP, 1          ; RA1 (amarillo)
        GOTO LED_AMARILLO

        BTFSC TEMP, 0          ; RA0 (verde)
        GOTO LED_VERDE

; Ninguno activo
        CLRF PORTB
        GOTO MAIN

;=====================
; SALIDAS
;=====================

LED_VERDE:
        BSF PORTB, 0           ; RB0 = 1
        BCF PORTB, 1
        BCF PORTB, 2
        GOTO MAIN

LED_AMARILLO:
        BCF PORTB, 0
        BSF PORTB, 1           ; RB1 = 1
        BCF PORTB, 2
        GOTO MAIN

LED_ROJO:
        BCF PORTB, 0
        BCF PORTB, 1
        BSF PORTB, 2           ; RB2 = 1
        GOTO MAIN

        END
