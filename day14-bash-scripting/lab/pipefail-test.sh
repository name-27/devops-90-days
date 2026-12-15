#!/bin/bash

set -e
set -o pipefail

echo "With pipefail and errexit"

ls /directory_that_does_not_exist | grep something

echo "Finished"
