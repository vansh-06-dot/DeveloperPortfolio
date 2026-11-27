#!/bin/bash

# Author: vansh verma
# Purpose: Create a compressed backup of a folder

# Check whether an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist: $1"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Set backup filename
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed archive
if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Backup filename: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    RESULT="SUCCESS"
else
    echo "Error: Backup could not be created."
    RESULT="FAILED"
fi

# Append result to log file
echo "$TIMESTAMP - $RESULT - $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"

if [ "$RESULT" = "FAILED" ]; then
    exit 1
fi
