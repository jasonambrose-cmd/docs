# n8n Custom Nodes

This directory is for custom n8n nodes and community nodes.

## Installing Community Nodes

From the n8n UI:
1. Go to Settings > Community Nodes
2. Search for the node you want to install
3. Click Install

From the command line:
```bash
docker exec n8n npm install <node-package-name>
```

## Creating Custom Nodes

For creating custom nodes, refer to the official documentation:
https://docs.n8n.io/integrations/creating-nodes/

### Custom Node Structure

```
n8n-custom-nodes/
├── nodes/
│   └── YourCustomNode/
│       ├── YourCustomNode.node.ts
│       └── YourCustomNode.node.json
└── credentials/
    └── YourCustomApi.credentials.ts
```

## Loading Custom Nodes

1. Place your custom node code in this directory
2. The directory is mounted in the docker-compose.yml
3. Restart n8n to load the new nodes:
   ```bash
   ./n8n-scripts/restart.sh
   ```

## Popular Community Nodes

- **n8n-nodes-playwright**: Browser automation
- **n8n-nodes-puppeteer**: Web scraping
- **n8n-nodes-discord**: Discord integration
- **n8n-nodes-twitter**: Twitter/X integration
- **n8n-nodes-redis**: Redis database operations

## Resources

- [Community Nodes Documentation](https://docs.n8n.io/integrations/community-nodes/)
- [Node Development Guide](https://docs.n8n.io/integrations/creating-nodes/)
- [n8n Community Forum](https://community.n8n.io/)
