#!/bin/bash

# Check if log directory argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

LOG_DIR="$1"

# Check if directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory '$LOG_DIR' does not exist."
    exit 1
fi

# Create archive directory if not exists
ARCHIVE_DIR="archives"
mkdir -p "$ARCHIVE_DIR"

# Create filename with date & time
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_FILE="logs_archive_${TIMESTAMP}.tar.gz"

# Compress logs
tar -czf "$ARCHIVE_DIR/$ARCHIVE_FILE" -C "$LOG_DIR" .

# Log the archive creation
echo "$(date +"%Y-%m-%d %H:%M:%S") - Archived '$LOG_DIR' to '$ARCHIVE_DIR/$ARCHIVE_FILE'" >> archive_log.txt

echo "✅ Archive created: $ARCHIVE_DIR/$ARCHIVE_FILE"
