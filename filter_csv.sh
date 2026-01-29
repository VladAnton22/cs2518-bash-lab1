#!/bin/env bash

# Check if input file name is provided
if [ -z "$1" ]; then
    echo "Input file name not provided."
# Check if input file exists
elif [ ! -e "$1" ]; then
    echo "Input file not found: $1"
# Check if output file is provided
elif [ -z "$2" ]; then
    echo "Output file name not provided."
# Check if output file name already exists
elif [ -e "$2" ]; then
    echo "File with name $2 already exists."
else
    head -n 1 "$1" > "$2"       # Print the header line

    tail -n +2 "$1" |       # Ignore first line
    awk -F',' '$3 <= 1000 {print $0}' >> "$2"       # Filter each line by temperature
    echo "Filtering complete. Results saved to $2."
fi