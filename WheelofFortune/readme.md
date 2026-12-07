# Wheel of Fortune (iOS)

A native iOS word-puzzle game built with Swift and UIKit. Players guess letters or solve phrases across multiple categories while managing lives, scores, and dynamic board layouts in both portrait and landscape orientations.

## Features

- **Dynamic Puzzle Board:** Renders multi-row letter tiles dynamically using custom assets, revealing matching characters upon valid guesses.
- **Category & Data Management:** Loads categorized word lists (`Classic Movies`, `Classic Books`, `TV Shows`) from local JSON files, avoiding hardcoded game content.
- **Interactive Gameplay Mechanics:** 
  - Color-coded on-screen keyboard indicating unguessed (blue), correct (green), and incorrect (red) letters.
  - Direct text-input solve bar for guessing the complete phrase at any time.
  - Real-time tracking of player lives (hearts), round rewards, and cumulative scores.
- **Adaptive Layout:** Supports both portrait and landscape device orientations via Auto Layout constraints.

## Screenshots

| Portrait Mode | Landscape Mode |
| :---: | :---: |
| <img src="assets/image_9e14a9.jpg" width="250" alt="Portrait Gameplay"> | <img src="assets/image_9e1487.jpg" width="500" alt="Landscape Gameplay"> |

## Tech Stack

- **Language:** Swift
- **Framework:** UIKit, Xcode Storyboards
- **Data Storage:** Local JSON parsing

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/WheelofFortune.git
   ```
2. Open `WheelofFortune.xcodeproj` in Xcode.
3. Select an iOS Simulator target (e.g., iPhone) and press `Cmd + R` to build and run.