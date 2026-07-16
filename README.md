# Math Rush

Math Rush is a fast-paced, interactive Flutter application designed to challenge your mental math skills. Whether you're a beginner or a math wiz, Math Rush offers various difficulty levels to keep you engaged and improve your calculation speed.

## Features

- **Multiple Difficulty Levels:** Choose from Easy, Normal, Hard, and Extreme modes.
- **Dynamic Question Generation:** Questions are randomly generated based on the selected difficulty, covering addition, subtraction, multiplication, and division.
- **Local Leaderboard:** Keep track of your high scores and fastest completion times for each difficulty level using persistent local storage.
- **Engaging Gameplay:**
  - **Life System:** You start with 3 lives. Don't lose them all!
  - **Combo Streaks:** Build streaks to earn bonus points. A streak of 5 or more doubles your score per correct answer.
  - **Real-time Feedback:** Instant feedback on your answers with a sleek UI.
- **Comprehensive Statistics:** At the end of each game, view your final score, accuracy percentage, total time, and best streak.
- **Modern UI:** Built with Flutter's Material 3, featuring beautiful gradients, smooth transitions, and responsive design.

## Difficulty Levels

| Level | Range | Operators |
|---|---|---|
| **Easy** | 1 - 20 | +, - |
| **Normal** | 1 - 100 | +, -, × |
| **Hard** | 1 - 500 | +, -, ×, ÷ |
| **Extreme** | 1 - 9999 | +, -, ×, ÷ |

## Getting Started

To get a local copy up and running, follow these simple steps:

### Prerequisites

- Flutter SDK
- Android Studio / VS Code / IntelliJ
- An Android/iOS Emulator or a physical device

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/math_rush.git
   ```
2. **Navigate to the project directory:**
   ```bash
   cd math_rush
   ```
3. **Install dependencies:**
   ```bash
   flutter pub get
   ```
4. **Run the app:**
   ```bash
   flutter run
   ```

## Dependencies

- [shared_preferences](https://pub.dev/packages/shared_preferences): For local data persistence.

## Screenshots

*(Add screenshots of your app here to make the README even more appealing!)*

## License

Distributed under the MIT License. See `LICENSE` for more information.
