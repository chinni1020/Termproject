.text
.globl findProduct
.globl checkBoardFull

findProduct:
    la $t0, products        # Load address of products
    li $t1, 0               # Initialize index counter
    li $t2, 36              # Board size (6x6 = 36)
    
findLoop:
    beq $t1, $t2, productNotFound    # If we've checked all positions, product not found
    
    sll $t3, $t1, 2         # Multiply index by 4 (word size)
    add $t4, $t0, $t3       # Get address of current product
    lw $t5, 0($t4)          # Load product value
    
    beq $t5, $s2, productFound    # If product matches, found it
    
    addi $t1, $t1, 1        # Increment index
    j findLoop
    
productFound:
    move $v0, $t1           # Return the index where product was found
    jr $ra
    
productNotFound:
    li $v0, -1              # Return -1 to indicate product not found
    jr $ra

checkBoardFull:
    la $t0, board           # Load address of board array
    li $t1, 0               # Index counter
    li $t2, 36              # Board size (36 positions)

boardLoop:
    beq $t1, $t2, boardFull  # If index == 36, board is full
    
    sll $t3, $t1, 2         # Multiply index by 4 (word size)
    add $t4, $t0, $t3       # Get address of current position
    lw $t5, 0($t4)          # Load board position value
    
    beq $t5, $zero, boardNotFull  # If position == 0, board not full
    
    addi $t1, $t1, 1        # Increment index
    j boardLoop

boardNotFull:
    li $v0, 0               # Board not full
    jr $ra

boardFull:
    li $v0, 1               # Board full
    jr $ra