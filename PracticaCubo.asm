; configuracion del microcontrolador
list p=16F84A
#include <P16F84A.inc>

__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

;***** VARIABLE DEFINITIONS

c1  equ 0x0C
c2  equ 0x0D

errorlevel -302  

org 0x00

;--------------------------------
; Configuracion de puertos
;--------------------------------

bsf STATUS,RP0		; banco 1

movlw	0x00
movwf TRISB        ; PORTB salidas

movlw	0x00
movwf TRISA        ; PORTA salidas

bcf STATUS,RP0		; banco 0

clrf PORTA
clrf PORTB

;--------------------------------
; Programa principal
;--------------------------------

inicio


;todos apagados
movlw	0x00
movwf	PORTB
movwf	PORTA
call retardo

;PRIMER NIVEL
;se enceiindn las 3 primera columnas
movlw	0x07
movwf	PORTB
movlw	0x02
movwf	PORTA
call retardo

;se enceiindn las 5 primera columnas
movlw	0x01F
movwf	PORTB
movlw	0x02
movwf	PORTA
call retardo

movlw	0x07F
movwf	PORTB
movlw	0x02
movwf	PORTA
call retardo


movlw	0x0FF
movwf	PORTB
movlw	0x03
movwf	PORTA
call retardo



;todos apagados
movlw	0x00
movwf	PORTB
movwf	PORTA
call retardo



;SEGUNDO NIVEL
;se enceiindn las 3 primera columnas
movlw	0x07
movwf	PORTB
movlw	0x04
movwf	PORTA
call retardo

;se enceiindn las 5 primera columnas
movlw	0x1F
movwf	PORTB
movlw	0x04
movwf	PORTA
call retardo

movlw	0x7F
movwf	PORTB
movlw	0x04
movwf	PORTA
call retardo


movlw	0xFF
movwf	PORTB
movlw	0x05
movwf	PORTA
call retardo



;todos apagados
movlw	0x00
movwf	PORTB
movwf	PORTA
call retardo


;TERCER NIVEL
;se enceiindn las 3 primera columnas
movlw	0x07
movwf	PORTB
movlw	0x08
movwf	PORTA
call retardo

;se enceiindn las 5 primera columnas
movlw	0x1F
movwf	PORTB
movlw	0x08
movwf	PORTA
call retardo

movlw	0x7F
movwf	PORTB
movlw	0x08
movwf	PORTA
call retardo


movlw	0xFF
movwf	PORTB
movlw	0x09
movwf	PORTA
call retardo



;todos apagados
movlw	0x00
movwf	PORTB
movwf	PORTA
call retardo













;todos apagados
movlw	0x00
movwf	PORTB
movwf	PORTA
call retardo

goto inicio

;--------------------------------
; Retardo
;--------------------------------

retardo

movlw   d'200'
movwf   c1

r1
movlw   d'255'
movwf   c2

r2
decfsz  c2,f
goto    r2

decfsz  c1,f
goto    r1

return

end
