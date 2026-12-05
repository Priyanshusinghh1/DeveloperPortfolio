#!/bin/bash

SOURCE_DIR="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

if [ -z "$SOURCE_DIR" ]; then
    echo "Usage: ./backup.sh <folder_path>"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FOLDER_NAME=$(basename "$SOURCE_DIR")
ARCHIVE="$BACKUP_DIR/${FOLDER_NAME}_backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)
    echo "Backup created successfully."
    echo "Archive: $ARCHIVE"
    echo "Size: $SIZE"
    echo "$(date): $ARCHIVE ($SIZE)" >> "$LOG_FILE"
else
    echo "Backup failed."
    exit 1
fi
