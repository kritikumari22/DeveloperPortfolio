
#!/bin/bash

# Check if folder argument is provided
if [ -z "$1" ]; then
    echo "Error: Please provide a folder path."
    exit 1
fi

# Check if folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup file
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"

# Check backup result
if [ $? -eq 0 ]; then
    echo "Backup successful: $BACKUP_FILE"
    echo "[$(date)] Backup successful: $BACKUP_FILE" >> "$BACKUP_DIR/backup_log.txt"
else
    echo "Backup failed!"
    echo "[$(date)] Backup failed" >> "$BACKUP_DIR/backup_log.txt"
    exit 1
fi
