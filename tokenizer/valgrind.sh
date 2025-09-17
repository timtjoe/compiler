#!/bin/bash

# This script runs the tokenizer executable with Valgrind to check for memory errors.
# It expects a single command-line argument: the filename of the input file to test.

# Check if an input file was provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <input_file>"
    exit 1
fi

INPUT_FILE=$1
EXECUTABLE="./bin/tokenizer"

# Check if the executable exists
if [ ! -f "$EXECUTABLE" ]; then
    echo "Error: Executable '$EXECUTABLE' not found. Please run 'make' first."
    exit 1
fi

# Run Valgrind on the executable with the specified input file
valgrind --leak-check=full \
         --show-leak-kinds=all \
         --track-origins=yes \
         --verbose \
         --log-file="valgrind_output.log" \
         $EXECUTABLE "$INPUT_FILE"

# Display a message to the user
echo "Valgrind analysis complete. Check 'valgrind_output.log' for details."
echo "If there are no memory leaks or errors, the log file will show a 'LEAK SUMMARY' with 0 bytes lost."
