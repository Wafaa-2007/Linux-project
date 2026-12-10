#!/bin/bash

BACKUP_DIR="./backup"
BACKUP_FILE="$BACKUP_DIR/project_backup.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Searching for text files..."

find . -maxdepth 3 -type f -name "*.txt" \
    -not -path "./backup/*" \
    -not -path "./.git/*" \
    -print

echo ""
echo "Creating backup..."

if tar -czf "$BACKUP_FILE" \
    --exclude="./backup" \
    --exclude="./.git" \
    .
then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_FILE"
else
    echo "Error: Backup creation failed!"
    exit 1
fi
