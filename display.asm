.text
.globl displayBoard
.globl displayNumberLine


.text

displayBoard:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, newline         # load address of string to $a0
    syscall                 # run system call
    
    # Print top horizontal line
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, horizontalLine  # load address of horizontal line
    syscall                 # run system call
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, newline         # load address of string to $a0
    syscall                 # run system call
    
    li $t0, 0               # Initialize row counter
    
displayRow:
    li $t1, 6               # Total number of rows
    beq $t0, $t1, displayBoardEnd  # If we've displayed all rows, end
    
    # Print starting bar for the row
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, separator       # load address of separator
    syscall                 # run system call
    
    li $t2, 0               # Initialize column counter
    
displayColumn:
    li $t3, 6               # Total number of columns
    beq $t2, $t3, displayEndRow  # If we've displayed all columns in this row, end row
    
    mul $t4, $t0, 6         # row * number_of_columns
    add $t4, $t4, $t2       # + column
    
    la $t5, products        # Load address of products
    sll $t6, $t4, 2         # Multiply index by 4 (word size)
    add $t5, $t5, $t6       # Address of product
    lw $t7, 0($t5)          # Load product value
    
    la $t5, board           # Load address of board
    add $t5, $t5, $t6       # Address of board position
    lw $t8, 0($t5)          # Load board state (0=unclaimed, 1=player, 2=computer)
    
    # Print space for alignment for single-digit numbers
    li $t9, 10              # Check if product has two digits
    bge $t7, $t9, skipLeadingSpace  # Skip leading space if >= 10
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, space           # load address of string to $a0
    syscall                 # run system call
    
skipLeadingSpace:
    # Print the product number
    li $v0, SysPrintInt     # Service Call to print the integer
    move $a0, $t7           # Moves product to $a0 for printing
    syscall                 # run system call
    
    # Check cell state and print appropriate marker
    beq $t8, 0, printEmpty  # If unclaimed, print empty cell
    beq $t8, 1, printPlayer # If player, print player cell
    beq $t8, 2, printComputer # If computer, print computer cell
    
    j columnSeparator       # Jump to column separator logic
    
printEmpty:
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, space           # load address of string to $a0
    syscall                 # run system call
    j columnSeparator       # Jump to column separator
    
printPlayer:
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, playerCell      # load address of string to $a0
    syscall                 # run system call
    j columnSeparator       # Jump to column separator
    
printComputer:
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, computerCell    # load address of string to $a0
    syscall                 # run system call
    
columnSeparator:
    addi $t2, $t2, 1        # Increment column counter
    beq $t2, $t3, skipColSeparator  # If last column, skip separator
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, separator       # load address of string to $a0
    syscall                 # run system call
    
skipColSeparator:
    j displayColumn         # Jump to next column
    
displayEndRow:
    # Print closing vertical bar at end of row
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, separator       # load address of string to $a0
    syscall                 # run system call
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, newline         # load address of string to $a0
    syscall                 # run system call
    
    # Print horizontal line after each row
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, horizontalLine  # load address of horizontal line
    syscall                 # run system call
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, newline         # load address of string to $a0
    syscall                 # run system call
    
    addi $t0, $t0, 1        # Increment row counter
    j displayRow            # Jump to next row
    
displayBoardEnd:
    lw $ra, 0($sp)          # loads the return address from stack
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra                  # jumps to register address

displayNumberLine:
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, numLine         # load address of string to $a0
    syscall                 # run system call
    
    li $v0, SysPrintString  # Service Call to print the string
    la $a0, numRow          # load address of string to $a0
    syscall                 # run system call
    
    jr $ra                  # jumps to register address