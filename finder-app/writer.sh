#!/bin/bash

# argument check
# $1 : filedir
# $2 : writefile
if [[ $# -lt 2 ]]; then
    exit 1
fi

# create folder
if ! mkdir -p "$(dirname "$1")"; then
    exit 1
fi

# create file
if ! printf '%s\n' "$2" > "$1"; then
    exit 1
fi
