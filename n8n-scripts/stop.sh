#!/bin/bash
# Stop n8n Docker container

echo "Stopping n8n..."
docker-compose down

echo "n8n has been stopped."
echo "Data is preserved in Docker volumes."
echo "To start again, run: ./n8n-scripts/start.sh"
