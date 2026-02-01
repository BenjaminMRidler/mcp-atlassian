# Claude Code Integration Guide

This guide shows how to integrate your MCP Atlassian server with Claude Code for seamless Atlassian operations.

## Prerequisites

1. **MCP Atlassian server running**: 
   ```bash
   docker-compose up -d
   # Server should be running at http://localhost:18888/mcp
   ```

2. **Claude Code installed** with MCP support

## Quick Setup

### 1. Add the MCP Server

```bash
claude mcp add --transport http mcp-atlassian http://localhost:18888/mcp
```

### 2. Verify Connection

```bash
claude mcp list
```

You should see:
```
mcp-atlassian: http://localhost:18888/mcp (HTTP) - ✓ Connected
```

### 3. Check Server Details

```bash
claude mcp get mcp-atlassian
```

## What You Can Do

Once integrated, you can use Claude Code to:

### **Confluence Operations**
- Search for pages and content
- Browse spaces and pages
- Create and update content
- Manage comments and attachments

### **Jira Operations**  
- Search for issues across projects
- View issue details and comments
- Create and update issues
- Manage workflows and transitions
- Handle attachments

### **Cross-Platform**
- Link Jira issues to Confluence pages
- Search across both platforms
- Unified content management

## Example Usage

Simply ask Claude Code to help with Atlassian tasks:

- *"Show me recent Jira issues in the ALTU project"*
- *"Search for pages about deployment in Confluence"*
- *"Create a new Jira issue for bug tracking"*
- *"Update the status of ALTU-123"*

## Server Management

### Start/Stop Server
```bash
# Start
docker-compose up -d

# Stop  
docker-compose down

# View logs
docker-compose logs -f mcp-atlassian
```

### Check Health
```bash
# Container status (should show "healthy")
docker-compose ps

# Test endpoint
curl http://localhost:18888/mcp
# Should return "Not Acceptable" (this is correct!)
```

### Remove Integration
```bash
claude mcp remove mcp-atlassian -s local
```

## Troubleshooting

### Server Not Connected
1. Check if Docker container is running: `docker-compose ps`
2. Verify port 18888 is accessible: `curl http://localhost:18888/mcp`
3. Check logs: `docker-compose logs mcp-atlassian`

### Authentication Issues
1. Verify `.env.local` has correct credentials
2. Test PAT tokens work in Atlassian web interface
3. Enable debug logging: Add `MCP_VERBOSE=true` to `.env.local` and restart

### Tools Not Available
1. Check MCP server status: `claude mcp list`
2. Verify Atlassian URLs are correct in `.env.local`
3. Ensure SSL verification settings match your instance

## Configuration Files

- **Claude Code Config**: `~/.claude.json` (MCP server settings)
- **Server Environment**: `.env.local` (Atlassian credentials) 
- **Docker Config**: `docker-compose.yml` (Server deployment)

## Security Notes

- MCP server runs locally only (not exposed externally)
- Credentials stored in `.env.local` (gitignored)
- Uses your personal PAT tokens for authentication
- All communication is local HTTP (no external exposure)

## Multi-IDE Integration

### Cursor Integration

```json
{
  "mcpServers": {
    "mcp-atlassian": {
      "transport": {
        "type": "http",
        "url": "http://localhost:18888/mcp"
      },
      "description": "Atlassian MCP Server for Jira and Confluence integration"
    }
  }
}
```

**Setup Steps:**
1. Open Cursor Settings (Ctrl/Cmd + ,)
2. Search for "MCP" or go to Extensions → MCP
3. Add the above JSON configuration
4. Restart Cursor

### Codex CLI Integration

```json
{
  "mcp": {
    "servers": {
      "mcp-atlassian": {
        "transport": {
          "type": "http",
          "url": "http://localhost:18888/mcp"
        },
        "description": "Atlassian MCP Server for Jira and Confluence integration",
        "capabilities": {
          "tools": true,
          "resources": true
        }
      }
    }
  }
}
```

**Setup Steps:**
1. Add to `~/.codex/config.json` or `~/.config/codex/mcp.json`
2. Or use CLI: `codex mcp add --name mcp-atlassian --type http --url http://localhost:18888/mcp`
3. Restart Codex CLI

### Codex IDE Integration

```json
{
  "mcpServers": {
    "mcp-atlassian": {
      "transport": {
        "type": "http",
        "url": "http://localhost:18888/mcp"
      },
      "name": "Atlassian MCP Server",
      "description": "Integration with Jira and Confluence for project management and documentation",
      "capabilities": ["tools", "resources"],
      "enabled": true
    }
  }
}
```

**Setup Steps:**
1. Open Codex IDE Settings → Extensions → MCP
2. Add the above configuration
3. Or manually add server with URL: `http://localhost:18888/mcp`
4. Restart Codex IDE

**Quick Setup Script:**
Run `./codex-setup-commands.sh` for automated setup assistance.

---

🎉 **Integration Complete!** You can now use Claude Code to seamlessly work with your Atlassian instance.