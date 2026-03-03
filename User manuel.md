# User Manual: Multiplication Game
 
## About the Game
Welcome to the MIPS Multiplication Game! This engaging and educational game allows you to practice multiplication skills while competing against a computer opponent. You play by trying to get four products in a row (horizontally, vertically, or diagonally) on a 6x6 board ahead of a computer opponent. The game is implemented in MIPS Assembly and runs on the MARS MIPS Simulator, featuring ASCII-based board display and optional sound effects.


## Getting Started
To play the game, follow these steps:
- Install the MARS MIPS Simulator (version 4.5 or higher) on your computer. mkae sure you have the Java installed on your system to run Mars
- Onec you installed the Mars, extract the game zip to ur desired place in computer and open the below files in the MARS Jar file only.
 > 01. SysCalls.asm  
 > 02. data.asm
 > 03. main.asm  
 > 04. gameInitilizer.asm  
 > 05. display.asm  
 > 06. playerTurn.asm  
 > 07. computerTurn.asm  
 > 08. validation.asm  
 > 09. checkPositionTaken.asm   
 > 10. checkWin.asm   
 > 11. sound.asm  

make sure to put all the files together in one folder and the folder should also include the mars jar file in the same folder as well. 
 
After you open the files, the next step is to assemble them. To assemble code, you have 3 options, they are 
> * Press F3 one your keyboard( make sure the FnLock is turned on).  
> *  You would see an option called run on the top left of your scree. If you click that you woild see an option named Assemble in it.  
> * On the toolbar on the top of the screen you would see the Assemble symbol like hte below.  
![image](image.png)

Once it's assembled,
> * Press F5 or 
> * Click go in the run menu, or 
> * Click the run symbol tha tis right beside hte assemble symbol. Like the one in the image below.  
![img](image-5.png)

## How to Play
- **Starting the Game**: Upon running the program, a welcome message and instructions will appear in the Run I/O section of MARS.
- **Board Display**: The game board is a 6x6 grid of products (results of multiplying numbers 1-9). Unclaimed cells show a space, player-claimed cells show 'P', and computer-claimed cells show 'C'.

- **Your Turn**: You will be prompted to enter two numbers (1-9) to multiply. If the product exists on the board and is unclaimed, the cell is marked with 'P'. Invalid moves (product not on board or already taken) will prompt you to try again with an error message and sound effect. Check the below image for clarity.  
![image](image-1.png)

- **Computer Turn**: The computer randomly selects two numbers, displays its choice and product, and marks an unclaimed cell with 'C'. Check th ebelow image for clarity.  
![image](image-2.png)

- **Error Messages**: if you give number that are alread give or that are out of the boundary line(1-9). You will get an error like the below.  
![img](image-3.png)

- **Winning**: The game checks for four in a row after each turn. A win, loss, or draw is announced with a distinct sound effect and message. 

- **Play Again**: At the end of the game, choose to play again by entering 1 (yes) or 0 (no). Selecting 0 exits the game with a goodbye message. Check the below imagw for clarity.  
![img](image-4.png)

### Additional Features
- **Sound Effects**: Distinct sounds play for game start, player turn, computer turn, valid moves, wins, losses, draws, and invalid moves, enhancing the gaming experience.

- **Move Validation**: The game ensures only valid inputs (1-9) and unclaimed products are accepted, looping back for new input if invalid.

### Troubleshooting
- **Assembly Errors**: If MARS displays errors, ensure all files are loaded correctly and check for syntax issues.

- **Sound Issues**: If sounds do not play, verify your system audio is enabled. Note that MARS MIDI syscalls may not work on all systems, but this does not affect gameplay. Try to colse the mars jar file and reopen everythign and run it.

- **Input Problems**: Enter only integers (1-9) during your turn to avoid unexpected behavior in MARS.

