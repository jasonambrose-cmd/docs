#!/bin/bash
# Start n8n using Docker Compose

echo "Starting n8n..."
docker-compose up -d

echo ""
echo "n8n is starting up..."
echo "Access n8n at: http://localhost:5678"
echo ""
echo "Default credentials (change these!):"
echo "  Username: admin"
echo "  Password: changeme123"
echo ""
echo "To view logs, run: ./n8n-scripts/logs.sh"
echo "To stop n8n, run: ./n8n-scripts/stop.sh"
