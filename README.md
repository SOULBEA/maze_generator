# Maze Generator Visualizer

An interactive maze generator built in C using the Raylib graphics library. This project implements the recursive backtracking algorithm to create perfect mazes with real-time visualization.


## Features

- **Recursive Backtracking Algorithm**: Generates perfect mazes using depth-first search
- **Real-time Visualization**: Watch the maze generation process step-by-step
- **Interactive Controls**: Multiple viewing modes for different use cases
- **Color-coded Visualization**:
  - 🔵 Blue: Visited cells
  - 🔴 Red: Backtracked cells
  - 🟡 Gold: Current position
  - ⬜ White: Maze walls

## Algorithm

The maze generator uses the recursive backtracking algorithm:

1. Start with a grid where all walls are enabled
2. Choose a random starting cell and mark it as visited
3. Randomly select an unvisited neighbor
4. Remove the wall between the current cell and chosen neighbor
5. Move to the chosen neighbor and repeat
6. If no unvisited neighbors exist, backtrack to the previous cell
7. Continue until all cells have been visited

This algorithm guarantees a perfect maze—one with exactly one path between any two cells.

## Prerequisites

- C Compiler (GCC recommended)
- [Raylib](https://www.raylib.com/) graphics library

### Installing Raylib

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get install libraylib-dev
```

**macOS (Homebrew):**
```bash
brew install raylib
```

**Windows:**
Download from [raylib releases](https://github.com/raysan5/raylib/releases) or use a package manager like vcpkg.

## Building

```bash
gcc maze_generator.c -o maze_generator -lraylib -lm
```

## Usage

Run the compiled executable:
```bash
./maze_generator
```

### Controls

| Key | Action |
|-----|--------|
| `S` | Generate one step at a time |
| `A` | Generate the entire maze instantly |
| `P` | Toggle animation mode (auto-play) |
| `1` | Slow down animation speed |
| `2` | Speed up animation speed |
| `D` | Toggle path visualization on/off |

## Configuration

You can modify these constants in the code to customize the maze:

```c
#define WIDTH 800        // Window width
#define HEIGHT 800       // Window height

int width = 10;          // Maze grid width
int height = 10;         // Maze grid height
float anim_frame_time = 0.2f;  // Animation speed (seconds per step)
```

## How It Works

### Data Structures

- **Maze**: Contains grid dimensions and boolean arrays for right and down walls
- **Point**: Represents a cell coordinate (x, y)
- **PointList**: Dynamic array for tracking visited cells, current path, and backtracked cells

### Key Functions

- `maze_gen_step()`: Performs one iteration of the maze generation algorithm
- `one_step()`: Attempts to move to an unvisited neighbor
- `remove_wall_between()`: Removes the wall between two adjacent cells
- `draw_maze()`: Renders the maze and visualization

## Technical Details

- **Language**: C
- **Graphics Library**: Raylib
- **Lines of Code**: ~250
- **Algorithm**: Recursive Backtracking (Depth-First Search)
- **Time Complexity**: O(n) where n is the number of cells
- **Space Complexity**: O(n) for storing visited cells and path

## Future Enhancements

- [ ] Add maze solving algorithms (A*, Dijkstra)
- [ ] Export maze as image
- [ ] Multiple maze generation algorithms (Prim's, Kruskal's)
- [ ] Adjustable grid size from UI
- [ ] Save/load maze configurations

## Acknowledgments

- Built with [Raylib](https://www.raylib.com/) by Ramon Santamaria
- Inspired by classic maze generation algorithms

## Contributing

Contributions are welcome! Feel free to submit issues or pull requests.

---

**Enjoy generating mazes! 🎮**
