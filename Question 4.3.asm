.data
prompt: .asciz "Enter a number (1-7): "
error: .asciz "Error: Invalid input\n"
days: .asciz "Mantaha\0"
       .asciz "Labobedi\0"
       .asciz "Laboraro\0"
       .asciz "Labone\0"
       .asciz "Labohlano\0"
       .asciz "Moqebelo\0"
       .asciz "Sontaha\0"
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
    
    li t1, 1
    blt t0, t1, error_label
    
    li t1, 7
    bgt t0, t1, error_label
    
    la t1, days
    li t2, 9
    addi t0, t0, -1
    mul t0, t0, t2
    add a0, t1, t0
    
    li a7, 4
    ecall
    
    la a0, newline
    li a7, 4
    ecall
    
    j exit

error_label:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall