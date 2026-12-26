# Sokoban

A classic box-pushing puzzle game made with Godot, developed for a Godot course. Push every box onto a target in as few moves as you can.

## Screenshots


| Level selector | Gameplay | Level completed |
|:---:|:---:|:---:|
| ![Level selector](screenshots/level_selector.png) | ![Gameplay](screenshots/gameplay.png) | ![Level completed](screenshots/level_completed.png) |

## Features

- 40 levels, all available from the level selector
- Levels loaded from a JSON file
- Move counter
- Best score for each level, saved between sessions
- Boxes change appearance when they reach a target
- Instant level restart

## Controls

| Input | Action |
|---|---|
| Left mouse button | Choose a level |
| Arrow keys | Move |
| R | Restart the level |
| Esc | Return to the level selector |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/Sokoban.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `Sokoban` folder.
3. Press **F5** to run the game.

## How to play

Move around the warehouse and push the boxes onto the targets. You can push only one box at a time, and you can't pull them. The level is complete when every target has a box on it.

## Project structure

```
Sokoban/
├── assets/      # Sprite sheet, background, panel and font
├── classes/     # Level layout parsing
├── data/        # Level definitions (JSON)
├── globals/     # Autoloads: game manager, level data and score saving
├── resources/   # Tile set and label settings
└── scenes/      # Game scenes and their scripts
```
