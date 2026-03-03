	.data
	.globl board
	.globl products
	.globl welcomeMsg
	.globl prompt1
	.globl prompt2
	.globl playersTurn
	.globl num1
	.globl num2
	.globl compTurn
	.globl compChoice
	.globl productMsg
	.globl alreadyTaken
	.globl notOnBoard
	.globl playerWon
	.globl compWon 
	.globl drawGame
	.globl playAgain
	.globl goodbyeMsg
	.globl newline
	.globl space
	.globl separator
	.globl emptyCell
	.globl playerCell
	.globl computerCell
	.globl numLine
	.globl numRow

    board:          .word 0, 0, 0, 0, 0, 0     
                    .word 0, 0, 0, 0, 0, 0
                    .word 0, 0, 0, 0, 0, 0
                    .word 0, 0, 0, 0, 0, 0
                    .word 0, 0, 0, 0, 0, 0
                    .word 0, 0, 0, 0, 0, 0

    products:       .word 01, 02, 03, 04, 05, 06
                    .word 07, 08, 09, 10, 12, 14
                    .word 15, 16, 18, 20, 21, 24
                    .word 25, 27, 28, 30, 32, 35
                    .word 36, 40, 42, 45, 48, 49
                    .word 54, 56, 63, 64, 72, 81

    welcomeMsg:        .asciiz "\n***** Multiplication Game *****\n\n"
    prompt1:   .asciiz "Get four in a row by multiplying numbers 1-9!\n"
    prompt2:  .asciiz "Take turns with the computer to claim products on the board.\n\n"

    playersTurn:     .asciiz "\nYOUR TURN: Select two numbers (1-9) to multiply\n"
    num1:           .asciiz "Enter the first number (1-9): "
    num2:           .asciiz "Enter the second number (1-9): "

    compTurn:       .asciiz "\nCOMPUTER TURN...\n"
    compChoice:     .asciiz "Computer chooses: "

    productMsg:    .asciiz "Product is: "
    alreadyTaken:   .asciiz "That product is already taken! Try again.\n"
    notOnBoard:     .asciiz "That product is not on the board! Try again.\n"

    playerWon:     .asciiz "\n*****Congratulations! You win with four in a row!*****\n"
    compWon:       .asciiz "\nComputer wins with four in a row!\n"
    drawGame:      .asciiz "\nThe game is a draw - the board is full!\n"

    playAgain:     .asciiz "\nPlay again? (1 for yes, 0 for no): "
    goodbyeMsg:       .asciiz "\nThanks for playing! Goodbye!\n"

    newline:       .asciiz "\n"
    space:         .asciiz " "
    separator:     .asciiz "| "

    emptyCell:     .asciiz "  "
    playerCell:    .asciiz "P"
    computerCell:  .asciiz "C"

    numLine:    .asciiz "\nSelect from these numbers:\n"
    numRow:     	.asciiz "1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9\n"
    horizontalLine:  	.asciiz "+----+----+----+----+----+----+"
