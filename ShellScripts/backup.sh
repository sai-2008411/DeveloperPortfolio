#!/bin/bash
# Author: Sai Rudra Sharma
if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi
if [ ! -d "$1" ]; then
  echo "Error: folder '$1' does not exist."
  exit 1
fi

DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"
TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/backup_$TS.tar.gz"

if tar -czf "$FILE" -C "$(dirname "$1")" "$(basename "$1")"; then
  SIZE=$(du -h "$FILE" | cut -f1)
  echo "Backup successful: $(basename "$FILE") (Size: $SIZE)"
  echo "$TS - SUCCESS - $(basename "$FILE") ($SIZE)" >> "$DEST/backup.log"
else
  echo "Backup failed."
  echo "$TS - FAILED - $1" >> "$DEST/backup.log"
  exit 1
fi
