# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

### Environment Setup
```bash
# Install dependencies using uv
uv sync
uv sync --frozen --all-extras --dev

# Activate virtual environment
source .venv/bin/activate  # Linux/macOS
.venv\Scripts\activate.ps1  # Windows PowerShell

# Set up pre-commit hooks
pre-commit install

# Copy environment configuration
cp .env.example .env
```

### Testing
```bash
# Run all tests
uv run pytest

# Run tests with coverage
uv run pytest --cov=mcp_atlassian

# Run specific test files
uv run pytest tests/unit/jira/test_issues.py
uv run pytest tests/integration/test_authentication.py
```

### Code Quality
```bash
# Run all pre-commit checks
pre-commit run --all-files

# Individual tools (run by pre-commit)
ruff check .                    # Linting
ruff format .                   # Formatting  
pyright                         # Type checking
```

### Running the Server
```bash
# Development with environment file
mcp-atlassian --env-file .env

# Direct execution
uv run mcp-atlassian

# With verbose logging
mcp-atlassian -v    # INFO level
mcp-atlassian -vv   # DEBUG level

# OAuth setup wizard
mcp-atlassian --oauth-setup

# Different transport modes
mcp-atlassian --transport sse --port 8000
mcp-atlassian --transport streamable-http --port 8000
```

## Architecture Overview

### Core Structure
- **MCP Server Implementation**: Built on FastMCP framework with Model Context Protocol support
- **Dual Service Support**: Separate modules for Jira (`src/mcp_atlassian/jira/`) and Confluence (`src/mcp_atlassian/confluence/`)
- **Client Architecture**: Each service uses dedicated client classes with authentication handling
- **Transport Flexibility**: Supports stdio, SSE, and streamable-http transports

### Key Modules
- `servers/`: FastMCP server definitions and lifecycle management
  - `main.py`: Primary server orchestration with health checks and context management
  - `jira.py` / `confluence.py`: Service-specific MCP tool implementations
  - `context.py`: Shared application context for caching and configuration
- `models/`: Pydantic models for API responses and data validation
- `utils/`: Cross-cutting concerns (logging, environment, OAuth, SSL)
- `preprocessing/`: Content transformation for LLM consumption

### Authentication Flow
The codebase supports multiple authentication methods with automatic detection:
1. **Username/API Token** (Cloud - recommended)
2. **Personal Access Token** (Server/Data Center - recommended) 
3. **OAuth 2.0** (Cloud only - advanced)
4. **Basic Auth** (Server/Data Center fallback)

Authentication precedence is handled in client initialization with environment variable detection.

### Tool Registration Pattern
Each service follows a consistent pattern:
1. Client configuration and authentication setup
2. FastMCP tool registration with input/output schemas
3. Context injection for shared resources (caching, configs)
4. Read-only mode filtering based on environment settings

### Content Processing
- **Markdown Conversion**: HTML content converted to markdown for LLM processing
- **ADF Support**: Atlassian Document Format handling for rich content
- **Link Processing**: Automatic URL resolution and formatting
- **Security**: Sensitive data masking in logs and responses

## Important Development Notes

### Configuration Management
- Environment variables take precedence over CLI arguments
- Configuration classes in `config.py` files handle validation and defaults
- Service availability is auto-detected based on provided credentials

### Error Handling
- Custom exceptions in `exceptions.py` for service-specific errors
- Comprehensive logging with configurable verbosity levels
- Graceful degradation when services are unavailable

### Testing Strategy  
- Unit tests for individual components (`tests/unit/`)
- Integration tests for API interactions (`tests/integration/`)
- Fixture-based mocking in `tests/fixtures/`
- Real API validation tests (require credentials)

### Security Considerations
- API tokens and sensitive data are masked in logs (see `utils/logging.py`)
- SSL verification configurable for Server/Data Center deployments  
- Support for client certificate authentication (mTLS)
- OAuth token storage uses secure keyring when available