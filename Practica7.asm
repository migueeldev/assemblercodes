LIST P=16F84A
INCLUDE "P16F84A.INC"

__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

;=====================
; VARIABLES
;=====================
c1  EQU 0x0C
c2  EQU 0x0D

errorlevel -302  

ORG 0x00
GOTO INIT

;=====================
; INICIALIZACIÓN
;=====================
INIT:
        BSF STATUS, RP0        ; Banco 1

        MOVLW b'00000100'      ; RA2 = entrada, RA1 = salida
        MOVWF TRISA

        MOVLW b'00000000'      ; PORTB salida (no usado)
        MOVWF TRISB

        BCF STATUS, RP0        ; Banco 0

        CLRF PORTA
        CLRF PORTB

;=====================
; LOOP PRINCIPAL
;=====================
MAIN:

        BTFSS PORTA,2      ; ¿RA2 = 1? (obstáculo)
        GOTO APAGAR        ; NO ? apagar

        GOTO ENCENDER      ; SÍ ? encender

;=====================
; CONTROL FOCO
;=====================

ENCENDER:
        BSF PORTA,1        ; Activa MOC3011 ? foco ON
        CALL RETARDO       ; pequeño retardo anti ruido
        GOTO MAIN

APAGAR:
        BCF PORTA,1        ; Apaga foco
        CALL RETARDO
        GOTO MAIN

;=====================
; RETARDO
;=====================
RETARDO:
        MOVLW d'150'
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
