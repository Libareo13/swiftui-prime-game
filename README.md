# SwiftUI Prime Number Game — Prime Blitz

**COMP3097 Mobile Development | George Brown College | Winter 2025**

> An iOS game where players identify prime numbers before a 5-second countdown timer expires.

## 🎮 Gameplay

- A random number (2–99) is displayed on screen
- Tap **✓ Prime** or **✗ Not Prime** before the 5-second timer runs out
- A wrong answer ends the game and shows an alert explaining why
- Time expiring also ends the game — your score and best score are displayed
- Score resets each round; best score persists during the session

## 📁 Project Structure

```
PrimeBlitz/
├── PrimeBlitzApp.swift       # App entry point (@main)
├── ContentView.swift         # Root view — layout & alerts
├── GameViewModel.swift       # Game logic, timer (Combine), scoring
└── Components.swift          # StatBox, TimerRing, AnswerButton

PrimeBlitzTests/
└── GameViewModelTests.swift  # XCTest unit tests (prime logic + state)
```

## 🧪 Running Tests

Open in Xcode → Product → Test (`⌘U`)

## 📋 Requirements

- iOS 16+
- Xcode 14+
- Swift 5.7+

## 🔧 Git History

20 commits split across:
- GBC Cloud VM (accessed via VNC at `mcmini.gbccloud.com`)
- Windows machine (via GitHub Desktop / Git Bash)
