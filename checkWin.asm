
.text
	.globl checkWin  
	
checkWin:
   
    addi $sp, $sp, -4           # Allocate stack space
    sw $ra, 0($sp)              # Save return address
    
    jal checkHorizontal         # calls checkHorizontal
    bne $v0, 0, checkWinReturn  # if $v0 != 0, return
    
    jal checkVertical           # calls checkVertical
    bne $v0, 0, checkWinReturn  # if $v0 != 0, return
    
    jal checkDiagonals          # calls checkDiagonals
    
checkWinReturn:
    lw $ra, 0($sp)              # Restore return address
    addi $sp, $sp, 4            # Deallocate stack space
    jr $ra                      # Return from the function

checkHorizontal:
    la $t0, board               # load address of board into $t0
    li $t1, 0                   # Row counter
    li $t2, 6                   # Number of rows
    
horizontalRowLoop:
    beq $t1, $t2, noHorizontalWin   # if $t1 == $t2, go to noHorizontalWin
    
    li $t3, 0                       # Column counter
    li $t4, 3                       # Max column to check 
    
horizontalColLoop:
    beq $t3, $t4, nextHorizontalRow     # if $t3 == $t4, go to next row
    
    mul $t5, $t1, 6      # row * num_cols
    add $t5, $t5, $t3    # + col
    
    move $t6, $t5        # First position
    addi $t7, $t5, 1     # Second position
    addi $t8, $t5, 2     # Third position
    addi $t9, $t5, 3     # Fourth position
    
    sll $t6, $t6, 2      # Multiply by 4 
    add $t6, $t0, $t6    # Add base address
    
    sll $t7, $t7, 2     # Multiply by 4 )
    add $t7, $t0, $t7   # Add base address
    
    sll $t8, $t8, 2     # Multiply by 4
    add $t8, $t0, $t8   # Add base address
    
    sll $t9, $t9, 2         # Multiply by 4
    add $t9, $t0, $t9       # Add base address
    
    # Load values
    lw $s0, 0($t6)       # loads the value of first position
    lw $s1, 0($t7)       # loads the value of second position
    lw $s2, 0($t8)       # loads the value of third position
    lw $s3, 0($t9)       # loads the value of fourth position
    
    # Check if empty
    beq $s0, 0, nextHorizontalCol        # if $s0 == 0, go to next column
    
    # Check if all positions have the same value
    bne $s0, $s1, nextHorizontalCol     # if $s0 != $s1, go to next column
    bne $s0, $s2, nextHorizontalCol     # if $s0 != $s2, go to next column
    bne $s0, $s3, nextHorizontalCol     # if $s0 != $s3, go to next column
    
    # We have a win - return the winner
    move $v0, $s0       # Return the winner
    jr $ra              # jump to return address
    
nextHorizontalCol:
    addi $t3, $t3, 1     # Increment 
    j horizontalColLoop  # jump to horizontalColLoop
    
nextHorizontalRow:
    addi $t1, $t1, 1     # Increment 
    j horizontalRowLoop     # jump to horizontalRowLoop
    
noHorizontalWin:
    li $v0, 0            # No win
    jr $ra              # jump to return address

checkVertical:
    la $t0, board        # Board address
    li $t1, 0            # Column counter
    li $t2, 6            # Number of columns
    
verticalColLoop:
    beq $t1, $t2, noVerticalWin     # if $t1 == $t2, go to noVerticalWin
    
    li $t3, 0            # Row counter
    li $t4, 3            # Max row to check 
    
verticalRowLoop:
    beq $t3, $t4, nextVerticalCol       # if $t3 == $t4, go to next column
    
    mul $t5, $t3, 6      # row * num_cols
    add $t5, $t5, $t1    # + col
    
    move $t6, $t5        # First position
    addi $t7, $t5, 6     # Second position (one row down)
    addi $t8, $t5, 12    # Third position (two rows down)
    addi $t9, $t5, 18    # Fourth position (three rows down)
    
    sll $t6, $t6, 2      # Multiply by 4 (word size)
    add $t6, $t0, $t6    # Add base address
    
    sll $t7, $t7, 2     # Multiply by 4 (word size)
    add $t7, $t0, $t7       # Add base address

    sll $t8, $t8, 2         # Multiply by 4 (word size)
    add $t8, $t0, $t8       # Add base address
    
    sll $t9, $t9, 2         # Multiply by 4 (word size)
    add $t9, $t0, $t9           # Add base address
    
    
    lw $s0, 0($t6)       #  loads the loads the value of first position
    lw $s1, 0($t7)       # loads the loads the value of second position
    lw $s2, 0($t8)       # loads the loads the value of third position
    lw $s3, 0($t9)       # loads the loads the value of fourth position
    
    beq $s0, 0, nextVerticalRow     # if $s0 == 0, go to next row
    
    bne $s0, $s1, nextVerticalRow       # if $s0 != $s1, go to next row
    bne $s0, $s2, nextVerticalRow       # if $s0 != $s2, go to next row
    bne $s0, $s3, nextVerticalRow       # if $s0 != $s3, go to next row
    
    move $v0, $s0       # move the winner to $v0
    jr $ra          # jump to return address
    
nextVerticalRow:
    addi $t3, $t3, 1     # Increment 
    j verticalRowLoop       # jump to verticalRowLoop
    
nextVerticalCol:
    addi $t1, $t1, 1     # Increment 
    j verticalColLoop       # jump to verticalColLoop
    
noVerticalWin:
    li $v0, 0            # No win
    jr $ra        # jump to return address
 
checkDiagonals:
    addi $sp, $sp, -4   # Allocate stack space
    sw $ra, 0($sp)      # Save return address
    
    jal checkDownRight   # Check down-right diagonals
    bne $v0, 0, diagonalWin     # if $v0 != 0, return
    
    jal checkDownLeft    # Check down-left diagonals
    
diagonalWin:
    lw $ra, 0($sp)      # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra        # Return from the function

checkDownRight:
    la $t0, board        # Board address
    li $t1, 0            # Row counter
    li $t2, 3            # Max row to check 
    
downRightRowLoop:
    beq $t1, $t2, noDownRightWin    # if $t1 == $t2, go to noDownRightWin
    
    li $t3, 0            # Column counter
    li $t4, 3            # Max column to check 
    
downRightColLoop:
    beq $t3, $t4, nextDownRightRow     # if $t3 == $t4, go to next row
    
    mul $t5, $t1, 6      # row * num_cols
    add $t5, $t5, $t3    # + col
    
    move $t6, $t5        # First position 
    addi $t7, $t5, 7     # Second position 
    addi $t8, $t5, 14    # Third position  
    addi $t9, $t5, 21    # Fourth position  
    
    sll $t6, $t6, 2      # Multiply by 4 
    add $t6, $t0, $t6    # Add base address
    
    sll $t7, $t7, 2     # Multiply by 4 
    add $t7, $t0, $t7     # Add base address
    
    sll $t8, $t8, 2    # Multiply by 4
    add $t8, $t0, $t8   # Add base address
    
    sll $t9, $t9, 2   # Multiply by 4
    add $t9, $t0, $t9   # Add base address
    
    lw $s0, 0($t6)       # loads the value of first position
    lw $s1, 0($t7)       # loads the value of second position
    lw $s2, 0($t8)       # loads the value of third position
    lw $s3, 0($t9)       # loads the value of fourth position
    
    beq $s0, 0, nextDownRightCol     # if $s0 == 0, go to next column
        
    bne $s0, $s1, nextDownRightCol      # if $s0 != $s1, go to next column
    bne $s0, $s2, nextDownRightCol      # if $s0 != $s2, go to next column
    bne $s0, $s3, nextDownRightCol      # if $s0 != $s3, go to next column
    
    move $v0, $s0     # return the winner
    jr $ra          # jump to return address
    
nextDownRightCol:   
    addi $t3, $t3, 1     # increment 
    j downRightColLoop      # jump to downRightColLoop
    
nextDownRightRow:
    addi $t1, $t1, 1     # increment 
    j downRightRowLoop      # jump to downRightRowLoop
    
noDownRightWin:
    li $v0, 0            # No win
    jr $ra      # jump to return address

checkDownLeft:
    la $t0, board        # Board address
    li $t1, 0            # Row counter
    li $t2, 3            # Max row to check (only first 3 rows)
    
downLeftRowLoop:
    beq $t1, $t2, noDownLeftWin     # if $t1 == $t2, go to noDownLeftWin
    
    li $t3, 3            # Column counter 
    li $t4, 6            # Max column 
    
downLeftColLoop:
    beq $t3, $t4, nextDownLeftRow       # if $t3 == $t4, go to next row
    
    mul $t5, $t1, 6      # row * num_cols
    add $t5, $t5, $t3    # + col
    
    move $t6, $t5        # First position
    addi $t7, $t5, 5     # Second position 
    addi $t8, $t5, 10    # Third position 
    addi $t9, $t5, 15    # Fourth position
    
    sll $t6, $t6, 2      # Multiply by 4 
    add $t6, $t0, $t6    # Add base address
    
    sll $t7, $t7, 2         # Multiply by 4 (word size)
    add $t7, $t0, $t7           # Add base address
    
    sll $t8, $t8, 2             # Multiply by 4
    add $t8, $t0, $t8        #  Add base address
    
    sll $t9, $t9, 2         # Multiply by 4 
    add $t9, $t0, $t9       # Add base address
    
    lw $s0, 0($t6)       # loads the value of first position
    lw $s1, 0($t7)       # loads the value of second position
    lw $s2, 0($t8)       # loads the value of third position
    lw $s3, 0($t9)       # loads the value of fourth position
    
    beq $s0, 0, nextDownLeftCol         # if $s0 == 0, go to next column
    
    bne $s0, $s1, nextDownLeftCol       # if $s0 != $s1, go to next column
    bne $s0, $s2, nextDownLeftCol       # if $s0 != $s2, go to next column
    bne $s0, $s3, nextDownLeftCol         # if $s0 != $s3, go to next column
    
    move $v0, $s0       # return the winner
    jr $ra          # jump to return address
    
nextDownLeftCol:
    addi $t3, $t3, 1     # Increment 
    j downLeftColLoop       
    
nextDownLeftRow:
    addi $t1, $t1, 1     # Increment 
    j downLeftRowLoop       # jump to downLeftRowLoop
    
noDownLeftWin:
    li $v0, 0            # No win
    jr $ra          # jump to return address
