.include "SysCalls.asm"
.include "data.asm"
.include "validation.asm"   # Include validation first since findProduct is used by other files
.include "checkPositionTaken.asm"  # Include this before gameInitializer
.include "checkWin.asm"            # Include checkWin explicitly
.include "display.asm"
.include "gameInitializer.asm"
.include "playerTurn.asm"  
.include "computerTurn.asm"
.include "sound.asm"        # Include the sound module
.text
.globl main



main:
    # Start of your program
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, welcomeMsg              # load address of string to $a0
    syscall                         # run system call

    li $v0, SysPrintString          # Service Call to print the string
    la $a0, prompt1                 # load address of string to $a0
    syscall                         # run system call

    li $v0, SysPrintString          # Service Call to print the string
    la $a0, prompt2                 # load address of string to $a0
    syscall                         # run system call

    jal soundGameStart            # Play game start sound
    
    jal gameInitializer             # calls gameInitializer

gameLoop:
    jal displayBoard                # calls displayBoard

    jal displayNumberLine           # calls display_number_line

    jal checkBoardFull              # calls checkBoardFull
    beq $v0, 1, gameDraw            # if full, jump to gameDraw

    jal soundPlayerTurn           # Play sound for player's turn
    jal playerTurn                  # calls playerTurn

    jal displayBoard                # Display board after player's turn

    jal checkWin                    # calls check_win
    beq $v0, 1, playerWins          # if player won, jump to playerWins

    jal checkBoardFull              # calls checkBoardFull
    beq $v0, 1, gameDraw            # if full, jump to gameDraw

    jal displayBoard                # calls displayBoard
    
    jal displayNumberLine           # calls display_number_line

    jal soundComputerTurn         # Play sound for computer's turn
    jal computerTurn                # calls computerTurn

    jal checkWin                    # calls checkWin
    beq $v0, 2, computerWins        # if computer won, jump to computerWins

    j gameLoop

playerWins:
    jal soundWin                   # Play win sound
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, playerWon               # load address of string to $a0
    syscall                         # run system call
    j gameEnd

computerWins:
    jal soundLose                  # Play lose sound
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, compWon                 # load address of string to $a0
    syscall                         # run system call
    j gameEnd

gameDraw:
    jal soundGameDraw             # Play draw sound
    li $v0, SysPrintString          # Service Call to print the string
    la $a0, drawGame                # load address of string to $a0
    syscall                         # run system call
    j gameEnd

gameEnd:
    jal displayBoard                # calls displayBoard

    li $v0, SysPrintString          # Service Call to print the string
    la $a0, playAgain               # load address of string to $a0
    syscall                         # run system call
    
    li $v0, SysReadInt              # Read user's choice
    syscall
    
    beq $v0, 1, main                # if 1, then play again else exit

    li $v0, SysPrintString          # Service Call to print the string
    la $a0, goodbyeMsg              # load address of string to $a0
    syscall                         # run system call

    li $v0, SysExit                 # Service Call to exit
    syscall                         # run system call