#!/bin/bash
# CloudSyncGuardian - Real-time directory monitor and sync tool

SRC_DIRS="$HOME/temp"            # Change this to the directory you want to monitor
BACKUP_DIR="$HOME/cloud_backups" # Local backup directory
LOG_FILE="$HOME/cloudsyncguardian.log"

mkdir -p "$BACKUP_DIR"

inotifywait -m -r -e modify,create,delete "$SRC_DIRS" --format '%w%f %e' |
while read FILE EVENT; do
    TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
    rsync -a --delete "$SRC_DIRS/" "$BACKUP_DIR/"
    echo "$TIMESTAMP - Change detected in $FILE ($EVENT)" >> "$LOG_FILE"
done

