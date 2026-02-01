#!/bin/bash
# Codex CLI and IDE MCP Setup Commands

echo "Setting up MCP Atlassian server for Codex CLI and IDE..."

# Ensure Docker server is running
echo "1. Starting MCP Atlassian server..."
docker-compose up -d

# Wait for server to be ready
echo "2. Waiting for server to be ready..."
sleep 10

# Test server connectivity
echo "3. Testing server connectivity..."
curl -s http://localhost:18888/mcp > /dev/null
if [ $? -eq 0 ]; then
    echo "   ✓ MCP server is responding"
else
    echo "   ✗ MCP server is not responding - check Docker logs"
    exit 1
fi

# Setup for Codex CLI
echo "4. Setting up Codex CLI..."
echo "   Add the following to your Codex CLI configuration:"
echo "   File: ~/.codex/config.json or ~/.config/codex/mcp.json"
cat codex-cli-config.json

echo ""
echo "5. Setting up Codex IDE..."
echo "   Add the following to your Codex IDE settings:"
echo "   File: Codex IDE Settings → MCP Servers"
cat codex-ide-config.json

echo ""
echo "6. Alternative setup methods:"
echo ""
echo "   For Codex CLI:"
echo "   codex mcp add --name mcp-atlassian --type http --url http://localhost:18888/mcp"
echo ""
echo "   For Codex IDE:"
echo "   - Open Settings → Extensions → MCP"
echo "   - Add new server with URL: http://localhost:18888/mcp"
echo ""
echo "✓ Setup complete! Restart Codex CLI/IDE to apply changes."