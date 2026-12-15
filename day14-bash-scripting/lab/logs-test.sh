#!/bin/bash

shopt -s nullglob

log_dir="day14-bash-scripting/lab/logs"

logs=("$log_dir"/*.txt)

if [ ${#logs[@]} -eq 0 ]
then
    echo "No log files found"
    exit 0
fi

echo "Found ${#logs[@]} log files"

for log in "${logs[@]}"
do
    echo "Log file: $log"
done
