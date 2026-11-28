; ------------------------------------------------------------
;  Manos libres para emisora CB  ·  PIC16F84A a 4 MHz
;  rusanche.com  ·  código de ejemplo
;
;  RB0  <- pulsador del volante (a masa, pull-up interno)
;  RB1  -> PTT de la emisora (BC547 a masa)
;  RB2  -> LED de transmisión
;
;  Una pulsación empieza a transmitir y otra la detiene.
; ------------------------------------------------------------
        LIST    P=16F84A
        #include <P16F84A.INC>
        __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

        CBLOCK  0x0C
        cnt1
        cnt2
        ENDC

        ORG     0x000
inicio  bsf     STATUS, RP0         ; banco 1
        movlw   b'00000001'         ; RB0 entrada, resto salidas
        movwf   TRISB
        bcf     OPTION_REG, NOT_RBPU ; activa pull-ups del puerto B
        bcf     STATUS, RP0         ; banco 0
        clrf    PORTB               ; PTT y LED apagados

espera  btfsc   PORTB, 0            ; ¿pulsador apretado? (activo a nivel bajo)
        goto    espera
        call    rebote              ; antirrebote de 20 ms
        btfsc   PORTB, 0            ; ¿sigue apretado?
        goto    espera

        movlw   b'00000110'         ; conmuta PTT (RB1) y LED (RB2)
        xorwf   PORTB, F

suelta  btfss   PORTB, 0            ; espera a que se suelte
        goto    suelta
        call    rebote
        goto    espera

; Retardo de ~20 ms a 4 MHz (1 µs por instrucción)
rebote  movlw   d'26'
        movwf   cnt1
bucle1  movlw   d'255'
        movwf   cnt2
bucle2  decfsz  cnt2, F
        goto    bucle2
        decfsz  cnt1, F
        goto    bucle1
        return

        END
