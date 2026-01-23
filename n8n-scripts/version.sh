#!/bin/bash
# Check n8n version

echo "n8n version information:"
echo ""
docker exec n8n n8n --version 2>/dev/null || echo "n8n is not running. Start it with: ./n8n-scripts/start.sh"
