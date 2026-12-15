#!/bin/bash

while getopts ":d:vh" opt
do
    case "$opt" in
        d)
            if [ ! -d "$OPTARG" ]
            then
                echo "Error: Directory does not exist: $OPTARG"
                exit 1
            fi

            echo "Directory: $OPTARG"
            ;;
        v)
            echo "Verbose mode enabled"
            ;;
        h)
            echo "Usage: $0 [-d DIRECTORY] [-v] [-h]"
            ;;
        \?)
            echo "Unknown option: -$OPTARG"
            exit 1
            ;;
        :)
            echo "Option -$OPTARG requires an argument"
            exit 1
            ;;
    esac
done
