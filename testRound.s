.data
prompt: .asciiz "Enter a long decimal: "
rounding_value:   .float 0.0000005
multiplier:       .float 1000000.0

.text
main:
    # Load multiplier and half into floating-point registers
    li $v0, 4
    la $a0, prompt
    syscall

    li   $v0, 6       # syscall code for read_float
    syscall           # perform the syscall
    mov.s $f4, $f0   # move the input float to $f4

    # Load constants
    lwc1    $f6, rounding_value    # Load 0.0000005 into $f6
    lwc1    $f8, multiplier        # Load 1,000,000 into $f8

    # Add the rounding value to $f4
    add.s   $f4, $f4, $f6

    # Multiply by 1,000,000
    mul.s   $f4, $f4, $f8

    # Convert to integer (this will truncate the value)
    cvt.w.s $f4, $f4

    # Convert back to float
    cvt.s.w $f4, $f4

    # Divide by 1,000,000 to get the rounded value
    div.s   $f4, $f4, $f8


    li     $v0, 2

    # Move the float value to $f12
    mov.s  $f12, $f4

    # Perform the syscall
    syscall

    

    # End program
    li      $v0, 10
    syscall
