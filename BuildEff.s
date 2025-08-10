.data
electric: .asciiz "Enter Electricity Usage (kWh):"
sf: .asciiz "Enter Square Footage:"
name: .asciiz "Enter Building Name:"
newline: .asciiz "\n"
space: .asciiz " "
done: .asciiz "DONE\n"
rounding_value:   .float 0.0000005
multiplier:       .float 1000000.0

.text
.align 2
.globl main
main: 

    addi $sp, $sp, -4
    sw $ra, 0($sp)
    li $v0, 9
    li $a0, 72
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, name
    syscall  #ask for name
    li $v0, 8
    move $a0, $t1
    li $a1, 64
    syscall 


    la $a1, done
    jal stringEqual #check if reached "DONE"
    bnez $v0, end

    #name, sq ft, electricity used

    # Prompt for sq ft ($f2)
    li $v0, 4
    la $a0, sf
    syscall
    li $v0, 6
    syscall
    mov.s $f2, $f0

    # Prompt for electricty used ($f4)
    li $v0, 4
    la $a0, electric
    syscall
    li $v0, 6
    syscall
    mov.s $f4, $f0

# calculate elec. used/sqft, store in $f4
    li.s   $f0, 0.0
    c.eq.s $f2, $f0
    bc1t   handle_zero

    div.s $f4, $f4, $f2

    lwc1    $f6, rounding_value
    lwc1    $f8, multiplier
    add.s   $f4, $f4, $f6
    mul.s   $f4, $f4, $f8
    cvt.w.s $f4, $f4
    cvt.s.w $f4, $f4
    div.s   $f4, $f4, $f8

    s.s $f4, 64($t1)
    jal input

input: #TESTED
    move $t0, $t1
    li $v0, 9
    li $a0, 72
    syscall
    move $t2, $v0

    #Prompt for name
    li $v0, 4
    la $a0, name
    syscall
    li $v0, 8
    move $a0, $t2
    li $a1, 64
    syscall 

    #ondition to check for "DONE"
    la $a1, done
    jal stringEqual
    bnez $v0, print

    #Prompt for sq ft
    li $v0, 4
    la $a0, sf
    syscall
    li $v0, 6
    syscall
    mov.s $f2, $f0

    #Prompt for electricty used
    li $v0, 4
    la $a0, electric
    syscall
    li $v0, 6
    syscall
    mov.s $f4, $f0
    #calculations for thingy

    li.s   $f0, 0.0
    c.eq.s $f2, $f0
    bc1t   handle_zero

    div.s  $f4, $f4, $f2

    lwc1    $f6, rounding_value
    lwc1    $f8, multiplier

    add.s   $f4, $f4, $f6

    mul.s   $f4, $f4, $f8

    cvt.w.s $f4, $f4
    cvt.s.w $f4, $f4

    div.s   $f4, $f4, $f8
    s.s $f4, 64($t2)
    jal insertionSort

handle_zero:
    # Set the quotient $f4 to zero
    li.s   $f4, 0.0


insertionSort: #sort building TESTED
    bnez $v0, first
    lw $t3, 68($t0) 
    beqz $t3, endList
    l.s $f2, 64($t3)
    c.lt.s $f2, $f4
    bc1t greater
    c.eq.s $f2, $f4
    bc1t equal
    lw $t0, 68($t0)
    j insertionSort

first: #TESTED
    li $v0, 0
    l.s $f2, 64($t1)
    c.lt.s $f2, $f4
    bc1t ifGreater 
    c.eq.s $f2, $f4
    bc1t ifEqual
    j insertionSort

endList: #TESTED
    sw $t2, 68($t0)
    move $t0, $t1
    j input

ifGreater: #TESTED
    sw $t0, 68($t2)
    move $t1, $t2
    j input

ifEqual: #TESTED
    la $a0, 0($t2)
    la $a1, 0($t1)
    jal ltString
    beqz $v1, ifGreater
    j insertionSort

equal: #TESTED
    la $a0, 0($t2)
    la $a1, 0($t3)
    jal ltString
    beqz $v1, greater
    lw $t0, 68($t0)
    j insertionSort

notEqual: #TESTED
    li $v0, 0
    jr $ra

ltString:
    move $t6, $a0
    move $t7, $a1


stringEqual: #TESTED
    move $t6, $a0
    move $t7, $a1
    
eqCheck: #TESTED
    lb $t8, ($t6)
    lb $t9, ($t7)
    beqz $t8,last
    beqz $t9, notEqual
    bne $t8, $t9, notEqual
    addi $t6, $t6, 1
    addi $t7, $t7, 1
    j eqCheck

greater: #TESTED
    sw $t2, 68($t0)
    sw $t3, 68($t2)
    move $t0, $t1
    j input
    
compareLoop: #TESTED
    lb $t8, ($t6)
    lb $t9, ($t7)
    slt $t5, $t8, $t9
    bnez $t5, lt
    slt $t5, $t9, $t8
    bnez $t5, gt
    beqz $t8, last
    beqz $t9, gt
    addi $t6, $t6, 1 
    addi $t7, $t7, 1
    j compareLoop


reset: #TESTED
    sb $zero, 0($a0)
    jr $ra

last: #TESTED
    bnez $t9, notEqual
    li $v0, 1

naming: #TESTED
    li $t5, 10
    lb $t4, 0($a0)
    beq $t4, $t5, reset
    addi $a0, $a0, 1
    j naming

lt: #TESTED
    li $v1, 0
    jr $ra

gt: #TESTED
    li $v1, 1
    jr $ra

print: #TESTED

    li $v0, 4
    la $a0, 0($t1)
    jal naming
    la $a0, 0($t1)
    syscall
    li $v0, 4
    la $a0, space
    syscall
    li $v0, 2
    l.s $f12, 64($t1)
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    lw $t1, 68($t1)
    beqz $t1, end

    j print

end:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
