.data
prompt: .asciz "Enter quantity in litres: "
result1: .asciz "Number of makokopo (20L): "
result2: .asciz "Remaining litres: "
newline: .asciz "\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall
    
    li a7, 5
    ecall
    mv t0, a0
    
    li t1, 20
    div t2, t0, t1
    rem t3, t0, t1
    
    la a0, result1
    li a7, 4
    ecall
    
    mv a0, t2
    li a7, 1
    ecall
    
    la a0, newline
    li a7, 4
    ecall
    
    la a0, result2
    li a7, 4
    ecall
    
    mv a0, t3
    li a7, 1
    ecall
    
    li a7, 10
    ecall