# bizhawk-lua

A collection of Lua scripts for the BizHawk emulator, designed to assist with tool-assisted speedrunning (TAS), game debugging, and memory inspection.

## Overview

This repository contains Lua scripts used within the [BizHawk emulator](https://tasvideos.org/BizHawk) to enhance gameplay analysis, automate repetitive tasks, and provide real-time insights into game memory.

These tools are intended for:
- Tool-Assisted Speedrunning (TAS)
- Game state debugging
- Memory address exploration
- Input and frame analysis
- Gameplay automation and visualization

## Features

- **Memory Inspection Tools**
  Read and display in-game memory values such as health, position, timers, RNG states, and more.

- **Speedrunning Utilities**
  Frame advance helpers, input display, lag/frame tracking, and precise timing tools.

- **Debug Overlays**
  On-screen rendering of game state data for real-time analysis.

- **Automation Scripts**
  Scripts for repetitive actions, state manipulation, and testing game behaviors.

- **Custom Game Support**
  Game-specific scripts tailored to particular titles or mechanics.

## Requirements

- [BizHawk Emulator](https://tasvideos.org/BizHawk)
- Lua scripting enabled in BizHawk (default in most builds)

## Installation

1. Download and install BizHawk.
2. Clone this repository:
   ```bash
   git clone https://github.com/lutfailham96/BizHawk-lua.git
   ```
3. Open BizHawk and load your game ROM.
4. Load a Lua script:
  - Tools → Lua Console → Script → Open Script
  - Select a script from this repository.

## Contributing
Contributions are welcome!
Feel free to submit pull requests for:
- New game support scripts
- Memory maps
- Debugging utilities
- Performance improvements
- Documentation improvements

## License
This project is licensed under the MIT License.
