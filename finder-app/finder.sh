#!/bin/bash

# argument check
# $1 : filedir
# $2 : searchstr
if [[ $# -lt 2 ]]; then
    exit 1
fi

if [[ ! -d "$1" ]]; then
    exit 1
fi

file_num=$(find "$1" -type f | wc -l)
line_num=$(grep -r "$2" $1   | wc -l)

echo "The number of files are ${file_num} and the number of matching lines are ${line_num}" 
