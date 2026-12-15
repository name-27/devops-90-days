#!/bin/bash

set -e

echo "Step 1"

if mkdir existing_directory
then
    echo "Directory created"
else
    echo "Directory already exists"
fi

echo "Finished"
