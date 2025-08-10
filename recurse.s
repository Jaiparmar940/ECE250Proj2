.data
	prompt: .asciiz "Enter a positive (or 0) integer:\n"

.text
base: #f(N) = 3*(N-1)+f(N-1)+1
	addi $sp, $sp, -12
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)

	bne $a0, $0, recurse
	li $v0, 2
	j end

recurse:
	move $s0, $a0
	addi $a0, $a0, -1
	jal base

	li $s1, 3
    move $t3, $s0
    addi $t3, $t3, -1
	mul $s0, $s1, $t3
	add $v0, $v0, $s0 
	addi $v0, $v0, 1 

end:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	lw $s1, 8($sp)
	addi $sp, $sp, 12
	jr $ra

main:

	addi $sp, $sp, -4
	sw $ra, 0($sp)

	li $v0, 4
	la $a0, prompt
	syscall

	li $v0, 5
	syscall
	move $t0, $v0 

	move $a0, $t0
	jal base
	move $t1, $v0

	li 		$v0, 1
	move 	$a0, $t1
	syscall

	lw $ra, 0($sp)
	addi $sp, $sp, 4
    jr $ra

