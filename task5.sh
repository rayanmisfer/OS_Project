#!/bin/bash

SOURCE="$HOME/OS_Project/files"
BACKUP="$HOME/OS_Project/backup"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
DEST="$BACKUP/backup_$DATE"

if [ ! -d "$SOURCE" ]; then
    echo "Source directory does not exist."
    exit 1
fi

mkdir -p "$BACKUP"

if cp -r "$SOURCE" "$DEST"; then
    echo "Backup completed successfully."
    echo "Backup location: $DEST"
else
    echo "Backup failed."
    exit 1
fi

FILE=$(find "$DEST" -type f | head -n 1)

if [ -n "$FILE" ]; then
    mkdir -p "$HOME/OS_Project/restored"
    cp "$FILE" "$HOME/OS_Project/restored/"
    echo "File restored successfully."
else
    echo "No files found to restore."
fi
