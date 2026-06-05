          list p=16F84A
        #include <p16F84A.inc>

        __CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC

PORTB   EQU 0x06
STATUS  EQU 0x03
RP0     EQU 0x05
CONTA1  EQU 0x0D
CONTA2  EQU 0x0E
CONTA3  EQU 0x0F

        ORG 0x00
        goto main

main
        bsf STATUS,RP0
        clrf TRISB
        bcf STATUS,RP0

loop
        bsf PORTB,0
        call RETARDO_PRINCIPAL
		call RETARDO_PRINCIPAL
		call RETARDO_PRINCIPAL
		call RETARDO_ACUMULADOR

        bcf PORTB,0
        call RETARDO3S

        goto loop

RETARDO_PRINCIPAL
        movlw .255
        movwf CONTA3
        call RETARDO_BASE
        return

RETARDO_ACUMULADOR
		movlw .195
        movwf CONTA3
        call RETARDO_BASE
        return

RETARDO3S
        movlw .12
        movwf CONTA3
        call RETARDO_BASE
        return

RETARDO_BASE
R3      movlw .255
        movwf CONTA2
R2      movlw .255
        movwf CONTA1
R1      decfsz CONTA1,1
        goto R1

        decfsz CONTA2,1
        goto R2

        decfsz CONTA3,1
        goto R3
        return

        END


        ;para calcular el valor del retardo de forma rapida seria v = n x 4

        ;donde en n es el numero de segundos que pide el profe, por lo que si pide 8  segundos como en el eejmplo de ;arriba seria v = 8 x 4 = 32, por lo que: movlw   .32 

        ;funciona perfecto, pero el profe lo queria con 1 solo retardo
        ;este es el que da apriximadamente correcto, es decir si quiero 8 en realidad da algo como 6.4 quiere decir que ;hay que calibrar un poco el retardo maualmente si estaba en .32 ahora ponerlo en .40