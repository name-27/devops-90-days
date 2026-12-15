#!/bin/bash

if [ "$#" -lt 1 ]
then
    echo "Usage: $0 DIRECTORY"
    exit 1
fi

log_dir="$1"

if [ ! -d "$log_dir" ]
then
    echo "Error: Directory does not exist: $log_dir"
    exit 1
fi

echo "Directory: $log_dir"
echo "Directory exists"
