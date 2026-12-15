#!/bin/bash

name="DevOps"

echo "Hello, $name"

if [ $name = "DevOps" ]
then
    echo "Welcome to Bash scripting"
fi

files=$(ls *.txt)

echo $files
