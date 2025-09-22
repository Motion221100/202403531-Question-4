.data
prompt: .asciz "Enter height n: "
star: .asciz "*"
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

outer_loop:
    bgt t1, t0, exit
    
    li t2, 1

inner_loop:
    bgt t2, t1, end_inner
    
    la a0, star
    li a7, 4
    ecall
    
    addi t2, t2, 1
    j inner_loop

end_inner:
    la a0, newline
    li a7, 4
    ecall
    
    addi t1, t1, 1
    j outer_loop

exit:
    li a7, 10
    ecall