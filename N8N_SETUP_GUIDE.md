# n8n Setup & Development Guide

Complete guide for setting up and working with n8n workflow automation platform.

## Table of Contents

- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Installation Methods](#installation-methods)
- [Configuration](#configuration)
- [Helper Scripts](#helper-scripts)
- [Working with n8n](#working-with-n8n)
- [Troubleshooting](#troubleshooting)
- [Resources](#resources)

## Prerequisites

Before setting up n8n, ensure you have one of the following:

### Option 1: Docker (Recommended)
- Docker: version 20.10 or higher
- Docker Compose: version 2.0 or higher

### Option 2: Node.js
- Node.js: version 18.10 or higher
- npm: version 9.x or higher

### System Requirements
- 2GB RAM minimum (4GB recommended)
- 1GB free disk space
- Modern web browser (Chrome, Firefox, Safari, Edge)

## Quick Start

### Using Docker (Recommended)

1. **Start n8n:**
   ```bash
   ./n8n-scripts/start.sh
   ```

2. **Access n8n:**
   Open your browser to: http://localhost:5678

3. **Default credentials:**
   - Username: `admin`
   - Password: `changeme123`
   - **⚠️ Change these immediately after first login!**

4. **View logs:**
   ```bash
   ./n8n-scripts/logs.sh
   ```

5. **Stop n8n:**
   ```bash
   ./n8n-scripts/stop.sh
   ```

### Using npm (Alternative)

If Docker is not available, you can install n8n via npm:

```bash
# Install globally
npm install n8n -g

# Run n8n
n8n start

# Or run with npx (no installation needed)
npx n8n
```

## Installation Methods

### Method 1: Docker Compose (Recommended)

This repository includes a complete `docker-compose.yml` configuration:

```bash
# Start n8n
docker-compose up -d

# View logs
docker-compose logs -f n8n

# Stop n8n
docker-compose down

# Update n8n
docker-compose pull n8n
docker-compose up -d
```

**Benefits:**
- Isolated environment
- Easy updates and rollbacks
- Persistent data in Docker volumes
- No conflicts with system packages

### Method 2: npm Global Installation

```bash
# Install n8n globally
npm install n8n -g

# Start n8n
n8n start

# Start with custom settings
N8N_PORT=8080 n8n start
```

### Method 3: npx (No Installation)

```bash
# Run without installing
npx n8n

# With custom settings
N8N_PORT=8080 npx n8n
```

### Method 4: Desktop App

Download the n8n desktop app from: https://n8n.io/desktop

## Configuration

### Environment Variables

Copy the example environment file:

```bash
cp .env.n8n.example .env.n8n
```

Edit `.env.n8n` with your settings. Key configurations:

#### Basic Settings
```env
N8N_PORT=5678
N8N_HOST=localhost
N8N_PROTOCOL=http
```

#### Authentication
```env
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=your-username
N8N_BASIC_AUTH_PASSWORD=your-secure-password
```

#### Database
```env
# SQLite (default)
DB_TYPE=sqlite
DB_SQLITE_DATABASE=/home/node/.n8n/database.sqlite

# PostgreSQL (production)
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=postgres
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_DATABASE=n8n
DB_POSTGRESDB_USER=n8n
DB_POSTGRESDB_PASSWORD=secure-password
```

#### Timezone
```env
GENERIC_TIMEZONE=America/New_York
TZ=America/New_York
```

### Applying Configuration

After modifying the environment file:

```bash
# Restart n8n
./n8n-scripts/restart.sh

# Or with docker-compose
docker-compose down
docker-compose up -d
```

## Helper Scripts

All helper scripts are located in the `n8n-scripts/` directory:

### Core Operations

| Script | Description |
|--------|-------------|
| `start.sh` | Start n8n container |
| `stop.sh` | Stop n8n container |
| `restart.sh` | Restart n8n container |
| `logs.sh` | View n8n logs in real-time |
| `version.sh` | Check installed n8n version |
| `shell.sh` | Open shell inside n8n container |

### Maintenance

| Script | Description |
|--------|-------------|
| `update.sh` | Update n8n to latest version |
| `backup.sh` | Create backup of n8n data |
| `restore.sh` | Restore from backup |

### Usage Examples

```bash
# Start n8n
./n8n-scripts/start.sh

# Monitor logs
./n8n-scripts/logs.sh

# Create backup
./n8n-scripts/backup.sh

# Restore from specific backup
./n8n-scripts/restore.sh ./n8n-backups/n8n_backup_20260123_120000.tar.gz

# Update n8n
./n8n-scripts/update.sh

# Access container shell
./n8n-scripts/shell.sh
```

## Working with n8n

### Creating Your First Workflow

1. Open n8n at http://localhost:5678
2. Click "Add workflow" or press `Ctrl/Cmd + N`
3. Click the `+` button to add a node
4. Select a trigger node (e.g., "Schedule Trigger")
5. Add action nodes to process data
6. Connect nodes by dragging between them
7. Click "Execute Workflow" to test
8. Click "Active" to enable the workflow

### Workflow Best Practices

1. **Use descriptive names**: Name workflows and nodes clearly
2. **Add notes**: Document complex logic with notes
3. **Handle errors**: Use error workflows for fault tolerance
4. **Test thoroughly**: Use test data before going live
5. **Version control**: Export and commit workflows regularly

### Importing/Exporting Workflows

#### Export Workflow
1. Open the workflow
2. Click the three dots menu `...`
3. Select "Download"
4. Save to `n8n-workflows/` directory

#### Import Workflow
1. Go to "Workflows" menu
2. Click "Import from File"
3. Select the workflow JSON file
4. Review and activate

### Managing Credentials

1. **Never commit credentials to git**
2. Use environment variables for sensitive data
3. Set up credentials in n8n UI:
   - Settings → Credentials → Add Credential
4. Reference credentials in workflow nodes

### Working with Webhooks

n8n provides webhook URLs for HTTP triggers:

```
http://localhost:5678/webhook/your-webhook-path
http://localhost:5678/webhook-test/your-webhook-path (for testing)
```

Configure webhook URLs in `.env.n8n`:
```env
WEBHOOK_URL=http://your-domain.com/
```

### Custom Nodes

Install community nodes:
1. Settings → Community Nodes
2. Search for the node
3. Click Install

Or via command line:
```bash
docker exec n8n npm install <node-package-name>
./n8n-scripts/restart.sh
```

Place custom node code in `n8n-custom-nodes/` directory.

## Troubleshooting

### Common Issues

#### Port Already in Use
```bash
# Check what's using port 5678
lsof -i :5678

# Change the port in docker-compose.yml or .env.n8n
N8N_PORT=8080
```

#### Can't Connect to n8n
```bash
# Check if container is running
docker ps

# Check logs for errors
./n8n-scripts/logs.sh

# Restart n8n
./n8n-scripts/restart.sh
```

#### Workflow Not Executing
- Check if workflow is active (toggle in top right)
- Review execution logs in n8n UI
- Check webhook URLs are correct
- Verify credentials are properly configured

#### Database Locked (SQLite)
```bash
# Restart n8n
./n8n-scripts/restart.sh

# For persistent issues, consider PostgreSQL
# Edit docker-compose.yml to enable PostgreSQL
```

#### Memory Issues
Increase Docker memory allocation:
- Docker Desktop → Settings → Resources → Memory
- Increase to 4GB or higher

### Getting Help

- **n8n Documentation**: https://docs.n8n.io/
- **Community Forum**: https://community.n8n.io/
- **GitHub Issues**: https://github.com/n8n-io/n8n/issues
- **Discord Server**: https://discord.gg/n8n

### Logs and Debugging

```bash
# View container logs
./n8n-scripts/logs.sh

# Access container shell
./n8n-scripts/shell.sh

# Check n8n version
./n8n-scripts/version.sh

# View execution logs in n8n UI
# Go to: Executions tab in each workflow
```

## Production Considerations

### Security

1. **Change default credentials** immediately
2. **Use HTTPS** with reverse proxy (nginx, Caddy)
3. **Enable JWT authentication** for API access
4. **Set strong encryption key** for credentials
5. **Regular backups** of data and workflows

### Performance

1. **Use PostgreSQL** instead of SQLite
2. **Enable queue mode** for high-volume workflows
3. **Increase worker count** for parallel execution
4. **Monitor resource usage** (CPU, RAM, disk)
5. **Set execution timeouts** appropriately

### High Availability

For production deployments:

1. **Use external database** (PostgreSQL, MySQL)
2. **Enable queue mode** with Redis
3. **Run multiple workers** for scaling
4. **Set up monitoring** (Prometheus, Grafana)
5. **Implement backup strategy**

Example production setup:
```yaml
# docker-compose.yml with Redis and PostgreSQL
services:
  n8n:
    environment:
      - EXECUTIONS_MODE=queue
      - QUEUE_BULL_REDIS_HOST=redis
      - DB_TYPE=postgresdb
      - DB_POSTGRESDB_HOST=postgres

  postgres:
    # PostgreSQL configuration

  redis:
    # Redis configuration
```

### Backup Strategy

```bash
# Automated daily backups
crontab -e

# Add this line for daily backups at 2 AM
0 2 * * * /path/to/n8n-scripts/backup.sh

# Keep backups for 30 days
find ./n8n-backups -name "n8n_backup_*.tar.gz" -mtime +30 -delete
```

## Advanced Configuration

### Reverse Proxy with nginx

```nginx
server {
    listen 80;
    server_name n8n.yourdomain.com;

    location / {
        proxy_pass http://localhost:5678;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # WebSocket support
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
```

### SSL with Let's Encrypt

```bash
# Install Certbot
apt-get install certbot python3-certbot-nginx

# Get certificate
certbot --nginx -d n8n.yourdomain.com

# Auto-renewal is handled by Certbot
```

### Custom Docker Build

```dockerfile
# Dockerfile
FROM n8nio/n8n:latest

# Install custom packages
RUN apk add --no-cache \
    python3 \
    py3-pip

# Install custom npm packages
RUN npm install -g <your-package>

# Copy custom nodes
COPY ./custom-nodes /home/node/.n8n/custom
```

## Resources

### Official Resources
- **Website**: https://n8n.io/
- **Documentation**: https://docs.n8n.io/
- **GitHub**: https://github.com/n8n-io/n8n
- **Templates**: https://n8n.io/workflows/

### Community
- **Forum**: https://community.n8n.io/
- **Discord**: https://discord.gg/n8n
- **Reddit**: https://reddit.com/r/n8n
- **Twitter/X**: https://twitter.com/n8n_io

### Learning Resources
- [n8n Academy](https://n8n.io/academy/)
- [YouTube Tutorials](https://www.youtube.com/@n8n-io)
- [Blog](https://n8n.io/blog/)
- [Use Cases](https://n8n.io/use-cases/)

### Integration Guides
- [API Documentation](https://docs.n8n.io/api/)
- [Node Development](https://docs.n8n.io/integrations/creating-nodes/)
- [Webhooks Guide](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/)

## Next Steps

1. ✅ Set up n8n using this guide
2. 📚 Complete the [n8n Academy](https://n8n.io/academy/) tutorials
3. 🔍 Explore [workflow templates](https://n8n.io/workflows/)
4. 🛠️ Build your first automation workflow
5. 🚀 Share your workflows with the community

## Support

If you encounter issues:

1. Check the [Troubleshooting](#troubleshooting) section
2. Search the [Community Forum](https://community.n8n.io/)
3. Review [GitHub Issues](https://github.com/n8n-io/n8n/issues)
4. Ask in the [Discord Server](https://discord.gg/n8n)

---

**Happy Automating! 🚀**

For questions or improvements to this guide, please open an issue or pull request.
