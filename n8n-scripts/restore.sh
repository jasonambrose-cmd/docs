#!/bin/bash
# Restore n8n data from backup

if [ -z "$1" ]; then
  echo "Usage: ./restore.sh <backup-file>"
  echo ""
  echo "Available backups:"
  ls -lh ./n8n-backups/*.tar.gz 2>/dev/null || echo "No backups found"
  exit 1
fi

BACKUP_FILE="$1"

if [ ! -f "$BACKUP_FILE" ]; then
  echo "Error: Backup file not found: $BACKUP_FILE"
  exit 1
fi

echo "WARNING: This will overwrite your current n8n data!"
read -p "Are you sure you want to continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
  echo "Restore cancelled."
  exit 0
fi

# Stop n8n
echo "Stopping n8n..."
docker-compose down

# Restore data
echo "Restoring data from $BACKUP_FILE..."
docker run --rm \
  -v n8n_data:/data \
  -v "$(pwd)":/backup \
  alpine \
  sh -c "cd /data && rm -rf * && tar xzf /backup/$BACKUP_FILE"

# Start n8n
echo "Starting n8n..."
docker-compose up -d

echo ""
echo "Restore completed successfully!"
echo "n8n is starting up with restored data..."
echo "Access n8n at: http://localhost:5678"
