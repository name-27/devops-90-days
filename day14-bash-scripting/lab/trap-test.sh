#!/bin/bash

set -Eeuo pipefail

trap 'echo "ERROR: Script failed on line $LINENO"' ERR

echo "Step 1"

ls /directory_that_does_not_exists

echo "Step 2"
