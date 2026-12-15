#!/bin/bash

files=("report.txt" "server logs.txt" "backup.txt")

echo "Without quotes:"
for file in ${files[@]}
do
    echo "File: $file"
done

echo "With quotes:"
for file in "${files[@]}"
do
    echo "File: $file"
done
