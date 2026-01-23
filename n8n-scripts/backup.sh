#!/bin/bash
# Backup n8n data

BACKUP_DIR="./n8n-backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/n8n_backup_$TIMESTAMP.tar.gz"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "Creating backup of n8n data..."

# Stop n8n to ensure data consistency
echo "Stopping n8n..."
docker-compose stop n8n

# Backup Docker volume
echo "Backing up data..."
docker run --rm \
  -v n8n_data:/data \
  -v "$(pwd)/$BACKUP_DIR":/backup \
  alpine \
  tar czf "/backup/n8n_backup_$TIMESTAMP.tar.gz" -C /data .

# Also backup workflows directory if it exists
if [ -d "./n8n-workflows" ]; then
  tar czf "$BACKUP_DIR/n8n_workflows_$TIMESTAMP.tar.gz" ./n8n-workflows
  echo "Workflows directory backed up."
fi

# Restart n8n
echo "Starting n8n..."
docker-compose start n8n

echo ""
echo "Backup completed successfully!"
echo "Backup location: $BACKUP_FILE"
echo ""
echo "To restore this backup, use: ./n8n-scripts/restore.sh $BACKUP_FILE"
