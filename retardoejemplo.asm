list p=16F84A
#include <p16F84A.inc>

__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC

PORTB   EQU 0x06
STATUS  EQU 0x03
RP0     EQU 0x05

CONTA1  EQU 0x0C
CONTA2  EQU 0x0D
CONTA3  EQU 0x0E
CONTA4  EQU 0x0F

        ORG 0x00
        goto main

main
        bsf STATUS,RP0
        clrf TRISB
        bcf STATUS,RP0

loop
        bsf PORTB,0
        call RETARDO_3MIN
        bcf PORTB,0
        call RETARDO3S
        goto loop

RETARDO_3MIN

        movlw .3
        movwf CONTA4

R4      movlw .255
        movwf CONTA3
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

        decfsz CONTA4,1
        goto R4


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
R33     movlw .255
        movwf CONTA2
R22     movlw .255
        movwf CONTA1
R11     decfsz CONTA1,1
        goto R11

        decfsz CONTA2,1
        goto R22

        decfsz CONTA3,1
        goto R33
        return

        END
