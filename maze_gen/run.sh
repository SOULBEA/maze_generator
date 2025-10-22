#!/bin/bash

set -e
  
#gcc -o main main.c -I/opt/raylib/src -L/opt/raylib/src -lraylib -lGL -lm -lpthread -ldl
gcc main.c -o main.exe -lraylib -lopengl32 -lgdi32 -lwinmm

./main
