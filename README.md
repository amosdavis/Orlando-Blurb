# Orlando Blurb

A narrative puzzle game where Orlando, a sentient typo, must correct corrupted text fragments to restore meaning to a broken universe.

## About

Orlando Blurb is a cross-platform puzzle game built with Godot 4.2. It features:

- **Word correction puzzles** - Fix typos and restore meaning
- **Narrative progression** - Unlock story fragments as you solve puzzles
- **3 Worlds** - The Inbox, The Archive, and The Void
- **30 Levels** - Increasing in complexity
- **Auto-save** - Never lose your progress
- **Mobile & PC** - Touch and mouse/keyboard support

## Story

Orlando blinked into existence between the letters 'r' and 'l'. He wasn't supposed to be here—a typo in a world of perfect text. But here he was, and something was very wrong with the words around him.

The Blurbs whispered to Orlando. They were fragments of meaning, lost and confused. Someone had to help them find their way back to clarity.

## Getting Started

### Requirements

- [Godot 4.2+](https://godotengine.org/download)

### Running the Game

1. Clone this repository
2. Open the project in Godot
3. Press F5 or click "Run Project"

### Building for Mobile

```bash
# Android
godot --export-release "Android" orlando_blurb.apk

# iOS
godot --export-release "iOS" orlando_blurb.ipa
```

### Building for PC

```bash
# Windows
godot --export-release "Windows Desktop" orlando_blurb.exe

# Linux
godot --export-release "Linux/X11" orlando_blurb.x86_64

# macOS
godot --export-release "macOS" orlando_blurb.dmg
```

## Project Structure

```
orlando-blurb/
├── assets/
│   ├── audio/          # Sound effects and music
│   ├── fonts/          # Custom fonts
│   └── sprites/        # 2D graphics
├── data/
│   └── puzzles.json    # Puzzle definitions and story content
├── scenes/
│   ├── game/           # Core game scenes
│   ├── levels/         # Individual puzzle levels
│   └── ui/             # Menu and UI scenes
├── scripts/
│   ├── game_manager.gd # Global game state
│   ├── save_system.gd  # Save/load functionality
│   ├── puzzle_base.gd  # Base puzzle class
│   └── word_puzzle.gd  # Word correction puzzle type
└── project.godot       # Godot project file
```

## Design Principles

Based on analysis of what makes games fail, Orlando Blurb is designed to avoid common pitfalls:

- **No always-online requirement** - Fully offline playable
- **No microtransactions** - One-time purchase
- **Short sessions** - 2-5 minutes per puzzle, perfect for mobile
- **Auto-save** - Progress saved after each puzzle
- **Simple controls** - Tap/click works everywhere
- **Clear feedback** - Players always know what to do
- **Defined scope** - Complete, finished game with clear ending

## License

All rights reserved.

## Credits

Created with [Godot Engine](https://godotengine.org/)
