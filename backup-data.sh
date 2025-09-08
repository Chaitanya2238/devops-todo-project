#!/bin/bash

# Backup script for Todo application data
# Note: Currently the app uses in-memory storage, but this script can be
# adapted when a persistent database is added

BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/todo_backup_$TIMESTAMP.json"

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

# In a real application, you would add commands to export data
# For example, with a PostgreSQL database:
# pg_dump -U username -d database_name > $BACKUP_FILE

# For demonstration purposes, we'll create a dummy backup file
echo '{
  "backup_date": "'$(date)'",
  "app": "todo-app",
  "version": "1.0",
  "data": []
}' > $BACKUP_FILE

echo "Backup created at $BACKUP_FILE"

# Keep only the 5 most recent backups
ls -t $BACKUP_DIR/todo_backup_*.json | tail -n +6 | xargs rm -f

echo "Cleanup completed. Keeping the 5 most recent backups."
