#!/bin/bash
# View n8n logs

echo "Displaying n8n logs (press Ctrl+C to exit)..."
docker-compose logs -f n8n
