#!/bin/bash
# Update n8n to the latest version

echo "Updating n8n to the latest version..."

# Pull latest image
echo "Pulling latest n8n image..."
docker-compose pull n8n

# Recreate container with new image
echo "Recreating n8n container..."
docker-compose up -d n8n

echo ""
echo "n8n has been updated to the latest version!"
echo "Access n8n at: http://localhost:5678"
echo ""
echo "To view the current version, run: ./n8n-scripts/version.sh"
