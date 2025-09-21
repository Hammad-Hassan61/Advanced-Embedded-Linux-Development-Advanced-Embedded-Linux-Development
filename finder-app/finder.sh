#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: Two arguments required. Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1
searchstr=$2

# Check if directory exists
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a valid directory"
    exit 1
fi

# Count number of files
num_files=$(find "$filesdir" -type f | wc -l)

# Count matching lines
num_matches=$(grep -r "$searchstr" "$filesdir" | wc -l)

# Output result
echo "The number of files are $num_files and the number of matching lines are $num_matches"

exit 0