#!/bin/bash

# Compile all Java files in the project
echo "Compiling all Java files..."
find . -name "*.java" -exec javac {} \;

if [ $? -eq 0 ]; then
    echo "Compilation successful!"
    echo "To run the program, use: java Main"
else
    echo "Compilation failed!"
    exit 1
fi
