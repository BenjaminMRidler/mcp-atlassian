# Docker Setup for MCP Atlassian

This guide helps you run MCP Atlassian as a Docker container, exposing it as an HTTP server that your AI agents can connect to.

## Quick Start

1. **Copy the environment template:**
   ```bash
   cp .env.example .env.local
   ```

2. **Edit `.env.local` with your Atlassian credentials:**
   ```bash
   # Basic Atlassian Cloud setup
   JIRA_URL=https://your-company.atlassian.net
   JIRA_USERNAME=your-email@company.com
   JIRA_API_TOKEN=your-jira-api-token

   CONFLUENCE_URL=https://your-company.atlassian.net/wiki
   CONFLUENCE_USERNAME=your-email@company.com
   CONFLUENCE_API_TOKEN=your-confluence-api-token
   ```

3. **Build and start the container:**
   ```bash
   docker-compose up --build
   ```

4. **Test the connection:**
   ```bash
   # Test MCP endpoint (should return 406 - this is correct!)
   curl http://localhost:18888/mcp
   
   # Check container health
   docker-compose ps
   ```

Your MCP server is now running at `http://localhost:18888/mcp`

## Environment Configuration

### Required Variables (choose one method):

#### Method 1: Basic Authentication (Recommended for Cloud)
```bash
JIRA_URL=https://your-domain.atlassian.net
JIRA_USERNAME=your-email@example.com
JIRA_API_TOKEN=your-api-token

CONFLUENCE_URL=https://your-domain.atlassian.net/wiki
CONFLUENCE_USERNAME=your-email@example.com
CONFLUENCE_API_TOKEN=your-api-token
```

#### Method 2: OAuth 2.0 (Advanced)
```bash
ATLASSIAN_OAUTH_ENABLE=true
ATLASSIAN_OAUTH_CLIENT_ID=your-client-id
ATLASSIAN_OAUTH_CLIENT_SECRET=your-client-secret
ATLASSIAN_OAUTH_REDIRECT_URI=http://localhost:8080/callback
ATLASSIAN_OAUTH_SCOPE=read:jira-work write:jira-work offline_access
ATLASSIAN_OAUTH_CLOUD_ID=your-cloud-id
```

### Optional Configuration:
```bash
# Server settings
MCP_PORT=18888
MCP_VERBOSE=false
LOG_LEVEL=WARNING

# Security
READ_ONLY_MODE=false
JIRA_SSL_VERIFY=true
CONFLUENCE_SSL_VERIFY=true
```

## Connecting AI Agents

Once running, your AI agents can connect to the MCP server at:
- **Base URL**: `http://localhost:18888`
- **MCP Endpoint**: `http://localhost:18888/mcp`
- **Health Status**: Check with `docker-compose ps` (should show "healthy")

### Example: Connecting Claude
Configure your AI agent to make HTTP requests to the MCP endpoint for Atlassian operations.

## Useful Commands

```bash
# Start in background
docker-compose up -d

# View logs
docker-compose logs -f

# Stop the server
docker-compose down

# Rebuild after code changes
docker-compose up --build

# Use different port
MCP_PORT=19000 docker-compose up

# Enable debug logging
echo "MCP_VERBOSE=true" >> .env.local
docker-compose restart
```

## Troubleshooting

### Container won't start:
```bash
# Check logs
docker-compose logs mcp-atlassian

# Verify environment file
cat .env.local
```

### Can't connect from AI agent:
```bash
# Test MCP endpoint (should return "Not Acceptable" - that's correct!)
curl http://localhost:18888/mcp

# Check container health status
docker-compose ps

# Check if port is accessible
telnet localhost 18888
```

### Authentication issues:
```bash
# Enable verbose logging
echo "MCP_VERBOSE=true" >> .env.local
docker-compose restart

# Check logs for auth details
docker-compose logs -f mcp-atlassian
```

## Security Notes

- **Never commit `.env.local`** - it contains your credentials
- Use API tokens instead of passwords
- Keep SSL verification enabled in production
- Consider using OAuth for better security
- The container runs as non-root user for security

## Phase 2 Preview

For production deployment, we'll add:
- GitHub Actions integration with secrets
- Multiple environment profiles
- External secret manager support
- Kubernetes manifests

For now, this local setup gives you a working MCP server for your AI agents!