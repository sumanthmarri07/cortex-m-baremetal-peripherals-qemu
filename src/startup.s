.syntax unified
.cpu cortex-m3
.thumb

.global Reset_Handler
.global _estack

.word _estack
.word Reset_Handler
.word Default_Handler  /* NMI */
.word Default_Handler  /* HardFault */

.section .text
.thumb_func
Default_Handler:
    B .

Reset_Handler:
    LDR r0, =_estack
    MOV sp, r0
    BL main
    B .
