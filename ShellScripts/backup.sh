#!/bin/bash
# backup.sh - backs up a folder into a timestamped tar.gz
SRC="$HOME/DeveloperPortfolio/Linux"
DEST="$HOME/backups"
mkdir -p "$DEST"
FILE="$DEST/linux_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FILE" "$SRC"
echo "Backup created: $FILE"
