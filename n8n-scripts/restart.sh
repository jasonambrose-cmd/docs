#!/bin/bash
# Restart n8n container

echo "Restarting n8n..."
docker-compose restart n8n

echo "n8n has been restarted."
echo "Access n8n at: http://localhost:5678"
