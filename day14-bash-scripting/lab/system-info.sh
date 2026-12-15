#!/bin/bash

set -Eeuo pipefail

# Directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"

REPORT_DIR=""

VERBOSE=false

# Create log directory
mkdir -p "$LOG_DIR"

# Files
LOG_FILE="$LOG_DIR/system-info.log"

# Logging function
log() {
    local message="$1"
    local timestamp

    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    echo "[$timestamp] $message" | tee -a "$LOG_FILE"
}

# Verbose output
verbose() {
    if [ "$VERBOSE" = true ]
    then
        echo "[VERBOSE] $1"
    fi
}

# Cleanup function
cleanup() {
    local exit_code=$?

    if [ "$exit_code" -eq 0 ]
    then
        log "System information script finished successfully"
    else
        log "System information script failed with exit code: $exit_code"
    fi
}

# Error handling
trap 'log "ERROR: Script failed on line $LINENO"' ERR
trap cleanup EXIT

# Parse arguments
while getopts ":d:vh" opt
do
    case "$opt" in
        d)
            REPORT_DIR="$OPTARG"
            ;;
        v)
            VERBOSE=true
            ;;
        h)
            echo "Usage: $0 [-d DIRECTORY] [-v] [-h]"
            exit 0
            ;;
        \?)
            echo "Unknown option: -$OPTARG" >&2
            exit 1
            ;;
        :)
            echo "Option -$OPTARG requires an argument" >&2
            exit 1
            ;;
    esac
done

# Default report directory
REPORT_DIR="${REPORT_DIR:-$SCRIPT_DIR/reports}"

# Validate report directory
if [ -e "$REPORT_DIR" ] && [ ! -d "$REPORT_DIR" ]
then
    echo "Error: Report path exists but is not a directory: $REPORT_DIR" >&2
    exit 1
fi

# Create directories if they do not exist
mkdir -p "$REPORT_DIR"

# Report file
REPORT_FILE="$REPORT_DIR/system-info-$(date '+%Y%m%d-%H%M%S').txt"

# Generate system report
generate_report() {
    verbose "Generating system report"

    {
        echo "SYSTEM INFORMATION REPORT"
        echo "========================="
        echo
        echo "Hostname: $(hostname)"
        echo "Date: $(date)"
        echo
        echo "CPU INFORMATION"
        lscpu | grep -E '^(Architecture|Model name|CPU\(s\)|Thread\(s\) per core|Core\(s\) per socket|Socket\(s\)|Virtualization):'
        echo
        echo "UPTIME"
        uptime
        echo
        echo "MEMORY"
        free -h
        echo
        echo "DISK USAGE"
        df -h
        echo
        echo "TOP PROCESSES"
        ps aux --sort=-%cpu | head -n 6 | grep -v '[p]s aux'
    } > "$REPORT_FILE"

    log "System report created: $REPORT_FILE"
    verbose "Report saved to: $REPORT_FILE"
}

# Start script
log "System information script started"

generate_report
