	.text
gameInitializer:
    la $t0, board                   # Load address of board into $t0
    li $t1, 0                       # Initialize $t1 to 0
    li $t2, 36                      # Set board size (6x6 = 36)
    li $t3, 0                       # Initialize value to store in board (0)
    
initializeLoop:
    beq $t1, $t2, initializeDone    # If $t1 = $t2, exit loop
    
    sll $t4, $t1, 2                 # Multiply  by 4             
    add $t5, $t0, $t4               # Get address of current position in board
    
    sw $t3, 0($t5)                  # Store 0 in the current position of the board
    
    addi $t1, $t1, 1                # Increment 
    j initializeLoop
    
initializeDone:
    jr $ra                          # Return from the function
