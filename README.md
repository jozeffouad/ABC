## Educational Game for Kids 🧠

A simple and fun Flutter app to help children learn **Arabic letters**, **numbers**, and **basic addition and subtraction** in an interactive way.

### Features
- **Colorful main menu**: Kid-friendly design with bright colors and clear icons.
- **Learn Letters**  
  Quiz game where the child selects the correct Arabic letter from multiple choices.
- **Learn Numbers**  
  Same idea as letters, but using **Eastern Arabic numerals** (٠١٢٣٤٥٦٧٨٩).
- **Math Game (Addition & Subtraction)**
  - Three difficulty levels: Easy, Medium, Hard.
  - Questions are generated randomly each time.
  - Answers are displayed using Arabic numerals (٠١٢٣٤٥٦٧٨٩).
- **Instant feedback**  
  Snackbar messages for correct and wrong answers to motivate the child.

### Project Structure

The codebase is organized into separate files for better readability and maintainability:

- **`lib/main.dart`**
  - Entry point `main` and the root app widget `MyApp`.
  - Sets up the app theme and shows the `MainMenu`.

- **`lib/main_menu.dart`**
  - The main menu screen.
  - Buttons to navigate to:
    - Letters game: `QuizGame(mode: 'letters')`
    - Numbers game: `QuizGame(mode: 'numbers')`
    - Math game level selection: `MathLevelSelect`

- **`lib/quiz_game.dart`**
  - Logic for the letters and numbers quiz.
  - Randomly generates a question with 3 options.
  - Checks the selected answer and shows feedback.

- **`lib/math_level_select.dart`**
  - Screen to choose the math difficulty level (Easy, Medium, Hard).
  - Navigates to `MathGame` and passes the selected level.

- **`lib/math_game.dart`**
  - Generates addition and subtraction questions based on the selected level:
    - Easy: Single-digit numbers.
    - Medium: Two-digit number (tens + ones) with a single-digit number.
    - Hard: Two two-digit numbers.
  - Builds multiple-choice options with exactly one correct answer.

- **`lib/number_utils.dart`**
  - Helper function `convertToArabicNumber` to convert regular integers to **Eastern Arabic numerals** (٠١٢٣٤٥٦٧٨٩).

![](images/1.jpg)
![](images/2.jpg)
![](images/3.jpg)
![](images/4.jpg)
![](images/5.jpg)
![](images/6.jpg)
![](images/7.jpg)