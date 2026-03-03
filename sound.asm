.text
.globl soundGameStart
.globl soundPlayerTurn
.globl soundComputerTurn
.globl soundProductMarked
.globl soundWin
.globl soundLose
.globl soundGameDraw
.globl soundInvalidMove

soundGameStart:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 74              # Instrument (piano)
    li $a1, 800             # Duration
    li $a2, 0               # Instrument
    li $a3, 127             # Volume
    li $v0, 33              # MIDI out syncronous syscall                         # run system call
    syscall                         # run system call
    
    li $a0, 76        # Note
    li $a1, 400     # Duration
    li $v0, 33       # MIDI out syncronous syscall                         # run system call
    syscall                         # run system call         # run system call
    
    li $a0, 79          # Note
    li $a1, 600             # Duration
    li $a2, 0               # Instrument
    li $v0, 33
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra          # jump to return address

soundPlayerTurn:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
     
    li $a0, 72              # Note
    li $a1, 200             # Duration (shorter)
    li $a2, 9               # Instrument (glockenspiel)
    li $a3, 90              # Volume (medium)
    li $v0, 33              # MIDI out syncronous syscall                         # run system call
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra

soundComputerTurn:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 65              # Lower note
    li $a1, 200             # Duration (shorter)
    li $a2, 16              # Instrument (organ)
    li $a3, 100             # Volume (medium-high)
    li $v0, 33              # MIDI out syncronous syscall                         # run system call
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra

soundProductMarked:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 84              # High note
    li $a1, 150             # Duration (very short)
    li $a2, 113             # Instrument (tinkle bell)
    li $a3, 100             # Volume
    li $v0, 33              # MIDI out syncronous syscall                         # run system call
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra

soundWin:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 60              # Note
    li $a1, 300             # Duration
    li $a2, 56              # Instrument (trumpet)
    li $a3, 127             # Volume (full)
    li $v0, 33              # Service Call for MIDI out syncronus
    syscall                         # run system call
    
    li $a0, 64        # Note
    li $a1, 300         # Duration
    li $v0, 33          # servide call for MIDI out syncronus
    syscall                         # run system call
    
    li $a0, 67      # Note
    li $a1, 300     # Duration
    li $v0, 33      # servide call for MIDI out syncronus
    syscall                         # run system call
    
    li $a0, 72                  # Note
    li $a1, 300                 # Duration
    li $a2, 0                   # Instrument
    li $a1, 600                 # Volume
    li $v0, 33               # Service Call to print the string                         
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra

soundLose:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 65              # Note
    li $a1, 300             # Duration
    li $a2, 57              # Instrument (trombone)
    li $a3, 110             # Volume
    li $v0, 33               # Service Call to print the string
    syscall                         # run system call
    
    li $a0, 62          # Note
    li $a1, 300         # Duration
    li $v0, 33          # servide call for MIDI out syncronus
    syscall                         # run system call
    
    li $a0, 60          # Note  
    li $a1, 600             # Duration
    li $v0, 33          # servide call for MIDI out syncronus
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra          # jump to return address

soundGameDraw:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 67              # Note
    li $a1, 300             # Duration
    li $a2, 11              # Instrument (vibraphone)
    li $a3, 100             # Volume
    li $v0, 33               # Service Call to print the string
    syscall                         # run system call
    
    li $a0, 71        # Note
    li $a1, 300         # Duration
    li $v0, 33      # servide call for MIDI out syncronus
    syscall                         # run system call
    
    li $a0, 67      # Note
    li $a1, 300     # Duration
    li $v0, 33      # servide call for MIDI out syncronus
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra          # jump to return address

soundInvalidMove:
    addi $sp, $sp, -4       # Allocate stack space
    sw $ra, 0($sp)          # Save return address
    
    li $a0, 66              # Note
    li $a1, 150             # Duration (short)
    li $a2, 20              # Instrument (reed organ)
    li $a3, 110             # Volume
    li $v0, 33               # Service Call to print the string
    syscall                         # run system call
    
    li $a0, 54      # Note
    li $a1, 300     # Duration
    li $v0, 33      # servide call for MIDI out syncronus
    syscall                         # run system call
    
    lw $ra, 0($sp)          # Restore return address
    addi $sp, $sp, 4        # Deallocate stack space
    jr $ra