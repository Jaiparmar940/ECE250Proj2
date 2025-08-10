.data
prompt: .asciiz "Enter the value of N: "
newline: .asciiz "\n"

.text

main:
    li $v0, 4 
    la $a0, prompt
    syscall

    li $v0, 5
    syscall
    move $t0, $v0 #

    li $t1, 1
    li $t2, 0
    li $t4, 7

loop:
    bgt $t1, $t0, endloop
    mul $t2, $t1, $t4

    la $a0, newline
    li $v0, 4
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    addi $t1, 1

    j loop

endloop:
    li $v0, 0
    jr $ra
