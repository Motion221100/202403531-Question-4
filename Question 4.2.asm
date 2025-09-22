.data
prompt: .asciz "Enter number of cattle: "
not_enough: .asciz "Not enough for bohali\n"
small: .asciz "Small herd\n"
wealthy: .asciz "Wealthy cattle owner\n"

.text
.globl _start
_start:
    la a0, prompt
    li a7, 4
    ecall
    
    li a7, 5
    ecall
    mv t0, a0
    
    li t1, 10
    blt t0, t1, not_enough_label
    
    li t1, 50
    blt t0, t1, small_label
    
    la a0, wealthy
    li a7, 4
    ecall
    j exit

not_enough_label:
    la a0, not_enough
    li a7, 4
    ecall
    j exit

small_label:
    la a0, small
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall