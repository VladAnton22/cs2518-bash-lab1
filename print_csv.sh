#!/bin/env bash

# Check file name was provided
if [ -z "$1" ]; then
    echo "No input file provided."
# Check if file exists
elif [ -e "$1" ]; then
    tail -n +2 "$1" |    # Ignore first line
    while IFS=',' read -r id time temp pressure; do     # Read line by line and split into the different fields
        readable_time=$(date -d @"$time" "+%Y-%m-%d %H:%M:%S")      # Convert unix timestamp to normal date format
        echo "ID: $id, Time: $readable_time, Temp: $temp, Pressure: $pressure"
    done
else
    echo "File not found: $1"
fi