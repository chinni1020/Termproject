.text
.globl checkPositionTaken

checkPositionTaken:
    la $t0, board           # Load address of board into $t0
    sll $t1, $s3, 2         # Multiply position by 4 
    add $t0, $t0, $t1       # Get address of position
    lw $t2, 0($t0)          # Loads value at position
    
    beq $t2, 0, positionAvailable       # if $t2 == 0, position is available
    
    
    li $v0, 1     # Position is taken
    jr $ra      # jump to return address
    
positionAvailable:
    li $v0, 0       # Position is available 
    jr $ra          # jump to return address