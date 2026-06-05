; configuracion del microcontrolador
    LIST P=16F84A
    #INCLUDE <P16F84A.inc>

    __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

    ERRORLEVEL -302

; variables
c1  EQU 0x0C
c2  EQU 0x0D

    ORG 0x00
    GOTO config

    ORG 0x04
    RETFIE

;--------------------------------
; Configuracion de puertos
;--------------------------------
config
    BSF     STATUS, RP0

    MOVLW   B'00011111'     ; RA0-RA4 entradas
    MOVWF   TRISA

    MOVLW   B'00001000'     ; RB3 entrada, RB0-RB2 salidas
    MOVWF   TRISB

    BCF     STATUS, RP0

    MOVLW   B'00000111'     ; relays apagados
    MOVWF   PORTB

call retardo
call retardo
;--------------------------------
; Programa principal
;--------------------------------
inicio
    ; asegurar salidas apagadas antes de esperar
    BSF PORTB,0
    BSF PORTB,1
    BSF PORTB,2

esperar_boton
    BTFSC PORTA,0
    GOTO esperar_boton

    ; confirmar que sigue presionado despues del retardo
    CALL retardo
    BTFSC PORTA,0
    GOTO esperar_boton

    ; una segunda confirmacion
    CALL retardo
    BTFSC PORTA,0
    GOTO esperar_boton

    GOTO verificar

verificar
    ; verificar cubeta secundaria RA3
    BTFSS   PORTA,3
    GOTO    inicio

    ; si no hay agua en flotador bajo, llenar
    BTFSS   PORTA,1
    GOTO    llenar

    ; si no esta lleno, llenar
    BTFSS   PORTA,2
    GOTO    llenar

    ; si bajo y alto detectan agua, calentar
    GOTO    calentar

llenar
    BSF     PORTB,0         ; parrilla OFF
    BSF     PORTB,2         ; vaciado OFF
    BCF     PORTB,1         ; llenado ON

esperar_lleno
    ; si se acaba agua secundaria, detener
    BTFSS   PORTA,3
    GOTO    inicio

    ; esperar flotador alto
    BTFSS   PORTA,2
    GOTO    esperar_lleno

    ; confirmar flotador alto
    CALL    retardo

    BTFSS   PORTA,2
    GOTO    esperar_lleno

    ; sobrellenado corto para que el flotador alto suba bien
    CALL    retardo

    BSF     PORTB,1         ; llenado OFF

    ; esperar que el agua se calme antes de calentar
    CALL    retardo
    CALL    retardo

    GOTO    calentar

calentar
    ; seguridad antes de calentar: flotador alto debe seguir activo
    BTFSS   PORTA,2
    GOTO    llenar

    BSF     PORTB,1         ; llenado OFF
    BSF     PORTB,2         ; vaciado OFF
    BCF     PORTB,0         ; parrilla ON

esperar_temp
    BTFSS   PORTB,3         ; si RB3=1, temperatura alcanzada
    GOTO    esperar_temp

    BSF     PORTB,0         ; parrilla OFF

    GOTO    vaciado

vaciado
    BSF     PORTB,0         ; parrilla OFF
    BSF     PORTB,1         ; llenado OFF
    BCF     PORTB,2         ; vaciado ON

esperar_vacio
    ; esperar que flotador alto baje
    BTFSC   PORTA,2
    GOTO    esperar_vacio

    ; esperar que flotador bajo baje
    BTFSC   PORTA,1
    GOTO    esperar_vacio

    ; confirmar vacio
    CALL    retardo

    BTFSC   PORTA,2
    GOTO    esperar_vacio

    BTFSC   PORTA,1
    GOTO    esperar_vacio

    BSF     PORTB,2         ; vaciado OFF

    ; si quieres que pida boton otra vez:
    ;GOTO    inicio

    ; si quieres ciclo automatico mientras haya agua secundaria:
     GOTO    verificar

;--------------------------------
; Retardo aproximado
;--------------------------------
retardo
    MOVLW   D'255'
    MOVWF   c1

r1
    MOVLW   D'255'
    MOVWF   c2

r2
    NOP
    NOP
    DECFSZ  c2,F
    GOTO    r2

    DECFSZ  c1,F
    GOTO    r1

    RETURN

    END
