#!/bin/bash

# Compile and run the Java program
echo "Compiling and running the program..."

# Compile all Java files
find . -name "*.java" -exec javac {} \;

if [ $? -eq 0 ]; then
    echo "Compilation successful! Running the program..."
    echo "----------------------------------------"
    java Main
else
    echo "Compilation failed!"
    exit 1
fi
