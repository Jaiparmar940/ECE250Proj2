.text

######### start of square function #############
#int square(int x) {
square: # argument: a0 is number to be squared
#    int result = x*x;  # result is in t0
mul $t0, $a0, $a0
#    return result;
move $v0, $t0
jr $ra
#}


###### start of main function ###############
#int main() {
main:
addi $sp, $sp, -12 # allocate space for 3 words 
# s0 into 0($sp)
# s1 into 4($sp)
# ra into 8($sp)
sw $s0, 0($sp)
sw $s1, 4($sp)
sw $ra, 8($sp)

#    int i=1;  # i is in s0
li $s0, 1

#    while (i<=10) {
_loop:
bgt $s0, 10, _endloop
#        int sq = square(i); # sq is in s1
move $a0, $s0
jal square
move $s1, $v0

#        printf("%d %d\n",i,sq);
# (print i)
li $v0, 1 # syscall to print an int
move $a0, $s0
syscall
# (print " ")
li $v0, 4 # syscall to print a string
la $a0, str_space
syscall
# (print sq)
li $v0, 1 # syscall to print an int
move $a0, $s1
syscall
# (print "\n")
li $v0, 4 # syscall to print a string
la $a0, str_newline
syscall

#        i++;
addi $s0, $s0, 1

#    }
b _loop
_endloop:

#    return 0;
li $v0, 0

# s0 into 0($sp)
# s1 into 4($sp)
# ra into 8($sp)
lw $s0, 0($sp)
lw $s1, 4($sp)
lw $ra, 8($sp)
addi $sp, $sp, 12 # deallocate space for 3 words 
jr $ra
#}


.data
str_space: .asciiz " "
str_newline: .asciiz "\n"
