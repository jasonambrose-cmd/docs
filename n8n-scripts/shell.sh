#!/bin/bash
# Open a shell inside the n8n container

echo "Opening shell in n8n container..."
echo "Type 'exit' to leave the shell."
echo ""

docker exec -it n8n /bin/sh
