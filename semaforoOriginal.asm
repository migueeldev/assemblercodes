; configuracion del microcontrolador
list p=16F84A
#include <P16F84A.inc>

__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

;***** VARIABLE DEFINITIONS
CONTA1  EQU 0x0C
CONTA2  EQU 0x0D
CONTA3  EQU 0x0E
CONTA4  EQU 0x0F

errorlevel -302
;--------------------------------
; Configuracion de puertos
;--------------------------------

bsf STATUS,RP0		; banco 1
movlw	0x00
movwf TRISB        ; PORTB salidas
movlw	0x00
movwf TRISA        ; PORTA salidas
bcf STATUS,RP0		; banco 0
clrf PORTA			; con esto mes estoy asegurando que el contenido de registro no tenga nada al iniciar el programa
clrf PORTB			; con esto mes estoy asegurando que el contenido de registro no tenga nada al iniciar el programa

;--------------------------------
; semaofro de uniformes san luis
;--------------------------------
inicio

;empezamos la primera secuencia con las principales, ida puente negro e ida cfe
movlw	0x14
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO30S	; pongo un retardo de 30 segundos

;sigo en la secuencia 1, ahora va a parpadear 3 vece el verde:
movlw	0x04
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo
movlw	0x14
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo
movlw	0x04
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo
movlw	0x14
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo
movlw	0x04
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo
movlw	0x14
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundo

;sigo en la secuencia 1, ahora se pone en amarillo:
movlw	0x24
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO3S	; pongo un retardo de 3 segundos



;Empieza la segunda secuencia, la de las flechas:
movlw	0x4c
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO15S	; pongo un retardo de 15 segundos

;sigo en la segunda secuencia, ahora van a parpadear 3 vece las flechas:
movlw	0x44
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x4c
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x4c
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x4c
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos


;Empieza la tercera secuencia, la del isste:
movlw	0xc4
movwf	PORTB
movlw	0x00
movwf	PORTA
call RETARDO25S	; pongo un retardo de 25 segundos

;sigo en la terxera secuencia, ahora se pone en amarillo:
movlw	0x44
movwf	PORTB
movlw	0x01
movwf	PORTA
call RETARDO3S	; pongo un retardo de 3 segundos

;sigo en la terxera secuencia, ahora va a parpadear 3 veces el amarillo:
movlw	0x44
movwf	PORTB
movlw	0x00
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x01
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x00
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x01
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x00
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x44
movwf	PORTB
movlw	0x01
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos


;Empieza la cuarta secuencia, la de uniformes, la que va al carmen:
movlw	0x41
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO25S	; pongo un retardo de 25 segundos

;sigo en la curta secuencia, ahora se pone en amarillo:
movlw	0x42
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO3S	; pongo un retardo de 3 segundos

;sigo en la cuarta secuencia, ahora va a parpadear 3 veces el amarillo:
movlw	0x40
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x42
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x40
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x42
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x40
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos
movlw	0x42
movwf	PORTB
movlw	0x02
movwf	PORTA
call RETARDO1S	; pongo un retardo de 1 segundos

goto inicio

; Retardos calibrados para usar con mi cristal de 4MHz:
;Retardo de 1 segundo
RETARDO1S
        movlw .24
        movwf CONTA3
        call RETARDO_BASE
        return

;Retardo de 3 segundos
RETARDO3S
        movlw .3 ;podria ponerle .5 tambien
        movwf CONTA4

L3
        call RETARDO1S
        decfsz CONTA4,f
        goto L3
        return

;Retardo de 15 segundos
RETARDO15S
        movlw .17
        movwf CONTA4

L15
        call RETARDO1S
        decfsz CONTA4,f
        goto L15
        return

;Retardo de 25 segundos
RETARDO25S
        movlw .27
        movwf CONTA4

L25
        call RETARDO1S
        decfsz CONTA4,f
        goto L25
        return

;Retardo de 30 segundos
RETARDO30S
        movlw .32
        movwf CONTA4

L30
        call RETARDO1S
        decfsz CONTA4,f
        goto L30
        return
		

RETARDO_BASE
R33    	movlw .255
        movwf CONTA2
R22    	movlw .255
        movwf CONTA1
R11     	decfsz CONTA1,f
        goto R11

        decfsz CONTA2,f
        goto R22

        decfsz CONTA3,f
        goto R33
        return


end
