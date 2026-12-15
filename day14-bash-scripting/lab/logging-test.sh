#!/bin/bash

LOG_FILE="day14-bash-scripting/lab/script.log"

log() {
    local message="$1"
    local timestamp

    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$timestamp] $message" | tee -a "$LOG_FILE"
}

log "Script started"
log "Checking system"
log "Script finished"
