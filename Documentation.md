# Documentation for CS/SE2340 Term Project: Multiplication Game

## **1. Project Overview**
**Title:** Multiplication Game  
**Course:** CS 2340 Computer Architecture   
**Instructor:** Dr. Alice Wang  

The Multiplication Game is a single-player game implemented in MIPS Assembly using the MARS simulator. The **objective** of the game is to achieve four products in a row (horizontally, vertically, or diagonally) on a 6x6 grid by multiplying two numbers between 1 and 9 to claim a cell containing their product. The player competes against a computer opponent, taking turns to select numbers and claim products on the board. The game board is displayed using ASCII characters, with numbers representing products and markers ('P' for player, 'C' for computer) indicating claimed cells. The program includes move validation, sound effects for various game events, and a basic computer opponent strategy. The game ends when a player achieves four in a row or the board is full, resulting in a draw.



## **2. Game Description**
- The Game is designed for single player who competes against a computer. The player and the computer take turns to give 2 numbee the 1-9 number line 

- The game board is displayed using ASCII characters, which makes it simple yet visually appealing. For example, the board uses characters like `-` and `+` to create a grid-like structure.
- The computer also participates in the game, making its own moves based on a basic strategy. While the computer's moves are not overly complex, they provide a challenge for the player.

## **3. Challenges Faced**
1. One of the main challenge I faces is to create te 6 * 6 product grid with the ASCII characters was challenging due to alignment issues. This was addressed by carefully formatting the output with separators (|), spaces, and horizontal lines (+----+) to ensure a structured display, as seen in `display.asm`. 

2. Another one was implementing move validation to ensure that the player’s input was valid and that they could not make moves in occupied spaces. To address this, I created a dedicated module called `checkPositionTaken.asm`. This module checks if a position is already occupied before allowing the player to make a move, ensuring a fair game.

3. Another challenge was ensuring that the computer could make moves without being overly simplistic was also a concern. For this one I implemented a straightforward algorithm in `ComputerTurn.asm` that allows the computer to make random moves, which adds an element of unpredictability to the game.

4. In the checking for four in a row in horizontal, vertical, and diagonal directions in a 6x6 grid, it was complex. It was solved through the employment of systematic loops in `checkWin.asm` to check consecutive positions in all directions.

5. Another chllange was with the .inclde, the progamram was first reading the included file rathenr the main file, so how I solved it by changing the setings  to `initialize program counter to gloab if included`.

## **4. Lessons Learned**
The lessons learned from this project highlight the importance of patience when coding in assembly language due to its complexity compared to higher-level languages. I discovered that breaking the code into smaller parts makes the process simpler. It requires a significant amount of dedication, time, and effort to achieve the expected results. The happiness we experience when everything comes together as desired is truly priceless.

## **5. Algorithms and Techniques Used**

- **Game Logic:**
  - The main game loop is managed in `main.asm`, which coordinates the turns between the player and the computer. The `playerTurn.asm` module captures user input and validates it against the game rules, ensuring that the player can only make valid moves.

- **Game Board Display:**
  - The game board is represented using ASCII characters, which allows a clear and simple interface of teh game board. The `display.asm` module is responsible for rendering the board after each player and computer move, ensuring that the current state of the game is always visible.

- **Player Turn:**
  - The playerTurn module prompts the player for two numbers, validates the input to ensure they are between 1 and 9, and calculates their product. It then checks if the product corresponds to a valid position on the game board and updates the board accordingly. If the input is invalid or the position is already taken, it provides appropriate feedback and prompts the player to try again.

- **Computer Turn:**
  - The computerTurn module manages the computer's turn by generating two random numbers between 1 and 9 for a multiplication question. It calculates the product and checks if the corresponding position on the game board is available; if not, it retries until a valid move is found. Finally, it displays the chosen numbers, their product, and updates the game board to reflect the computer's move.

- **Move Validation:**
  - The `checkPositionTaken.asm` module validates player moves. It checks if the chosen position is already occupied or not, preventing invalid moves and ensuring a smooth gameplay experience.


## **6. Extra Credit Features**
- **Sound Implementation:** 
  - To enhance the user experience, I integrated sound effects using the `sound.asm` module. I used midi to create sounds. This feature adds an auditory element to the game, making it more engaging and enjoyable for players.

## **7. Suggestions for Future Improvements**
- In future iterations of this project, I would consider implementing more complex algorithms for the computer to enhance gameplay. This could involve strategies that allow the computer to anticipate the player's moves.
- Additionally, exploring the possibility of implementing a graphical interface, if MARS supports it in future versions, would greatly improve the visual appeal of the game.
- Furthermore, I wold also like to put a backgroung music when the game is playing with the sound whould give even more interst to play the game.
