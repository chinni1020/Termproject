.text

.globl computerTurn

computerTurn:
    addi $sp, $sp, -4               # Allocate stack space
    sw $ra, 0($sp)                  # Save return address
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, compTurn                # load address of string to $a0
    syscall                         # run system call
   
    jal compMove                    # calls compMove
    
    lw $ra, 0($sp)                  # loads the return address from stack
    addi $sp, $sp, 4                # Deallocate stack space
    jr $ra                          # jumps to register address

compMove:
    addi $sp, $sp, -4               # Allocate stack space
    sw $ra, 0($sp)                  # Saves return address
    
randomMove:
    li $v0, 42                      # Service Call to get random int
    li $a1, 9                       # upper bound
    syscall                         # run system call
    
    addi $a0, $a0, 1                # Adjust range to 1-9
    move $s0, $a0                   # $s0 = first number
    
    li $v0, 42                      # Service Call to get random int
    li $a1, 9                       # upper bound
    syscall                         # run system call
    
    addi $a0, $a0, 1                # Adjust range to 1-9
    move $s1, $a0                   # $s1 = second number
    
    mul $s2, $s0, $s1               # $s2 = product
    
    jal findProduct                 # calls findProduct
    
    beq $v0, -1, randomMove         # if not found, try again
    
    move $s3, $v0                   # Save position index
    
    jal checkPositionTaken          # calls checkPositionTaken
    beq $v0, 1, randomMove          # if taken, try again
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, compChoice              # load address of string to $a0
    syscall                         # run system call
    
    li $v0, SysPrintInt             # Service Call to print the integer
    move $a0, $s0                   # Moves first number to $a0 for printing
    syscall                         # run system call
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, separator               # load address of string to $a0
    syscall                         # run system call
    
    li $v0, SysPrintInt             # Service Call to print the integer
    move $a0, $s1                   # Moves second number to $a0 for printing
    syscall                         # run system call
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, newline                 # load address of string to $a0
    syscall                         # run system call
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, productMsg              # load address of string to $a0
    syscall                         # run system call
    
    li $v0, SysPrintInt             # Service Call to print the integer
    move $a0, $s2                   # Moves product to $a0 for printing
    syscall                         # run system call
    
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, newline                 # load address of string to $a0
    syscall                         # run system call
    
    la $t0, board                   # loads address of the board
    sll $t1, $s3, 2                 # Multiply position by 4 (word size)
    add $t0, $t0, $t1               # Get address of position
    li $t2, 2                       # 2 = computer
    sw $t2, 0($t0)                  # Mark position
    
    lw $ra, 0($sp)                  # loads the return address from stack
    addi $sp, $sp, 4                # Deallocate stack space
    jr $ra                          # jumps to register address