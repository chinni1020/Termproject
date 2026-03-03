
.text
.globl playerTurn

playerTurn:
    addi $sp, $sp, -4            # Allocate stack space
    sw $ra, 0($sp)               # Save return address
    
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, playersTurn           # load address of string to $a0
    syscall                      # run system call
    
    jal playerInput              # calls playerInput
    
    lw $ra, 0($sp)               # loads the return address from stack
    addi $sp, $sp, 4             # Deallocate stack space
    jr $ra                       # jumps to register address
    
playerInput:

    addi $sp, $sp, -4            # Allocate stack space
    sw $ra, 0($sp)               # Save return address
    
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, num1                 # load address of string to $a0
    syscall                      # run system call
    
    li $v0, SysReadInt           # Service Call to read the integer
    syscall                      # run system call
    move $s0, $v0                # $s0 = num1
    
    li $t0, 1                    # $t0 = 1
    li $t1, 9                    # $t2 = 9
    blt $s0, $t0, invalidInput   # if num1 < 1, then invalidInput
    bgt $s0, $t1, invalidInput   # if num > 9, then invalidInput
    
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, num2                 # load address of string to $a0
    syscall                      # run system call
    
    li $v0, SysReadInt           # Service Call to read the integer
    syscall                      # run system call
    move $s1, $v0                # $s1 =  num2
    
    blt $s1, $t0, invalidInput   # if num2 < 1, then invalidInput
    bgt $s1, $t1, invalidInput   # if num > 9, then invalidInput
        
    mul $s2, $s0, $s1            # $s2 = product of num1 and num2
    
    li $v0, SysPrintString       # Service Call to read the integer
    la $a0, productMsg           # load address of string to $a0
    syscall                      # run system call
    
    li $v0, SysPrintInt          # Service Call to print the integer
    move $a0, $s2                # Moves product to $a0 for printing
    syscall                      # run system call
    
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, newline              # load address of string to $a0
    syscall                      # run system call
    
    jal findProduct              # calls findProduct
    
    beq $v0, -1, productNotOnBoard  # if the product isn't found, handle error
    
    move $s3, $v0                # Save the index position index
    
    jal checkPositionTaken       # calls checkPositionTaken
    beq $v0, 1, positionAlreadyTaken # if product is found then the position is already taken
            
    la $t0, board                # loads address of the board
    sll $t1, $s3, 2              # Multiply position by 4 
    add $t0, $t0, $t1            # Get address of position
    li $t2, 1                    # 1 = player
    sw $t2, 0($t0)               # Marks position on the board
    
    addi $sp, $sp, +4            # DellocTEAllocate stack space
    lw $ra, 0($sp)               # load  return address
    
    jr $ra                       # jumps to register address
    
invalidInput:
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, notOnBoard           # load address of string to $a0
    syscall                      # run system call
    j playerInput
    
productNotOnBoard:
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, notOnBoard           # load address of string to $a0
    syscall                      # run system call
    j playerInput
    
positionAlreadyTaken:
    li $v0, SysPrintString       # Service Call to print the string
    la $a0, alreadyTaken         # load address of string to $a0
    syscall                      # run system call
    j playerInput
