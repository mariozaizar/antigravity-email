# Installation

## Requirements

- **Node.js 20+** on `PATH` (used to run the zero-dependency `email-mcp-server.cjs` bundle).
- **Recommended IDE Companion**: Install **Email Toolkit** (`mariozaizar.email`) from [Open VSX](https://open-vsx.org/extension/mariozaizar/email) for syntax highlighting, outlines, folding, and preview panes in Antigravity IDE.

## 1. Install from Antigravity Agent Marketplace

Search for **Email Toolkit** (`email-toolkit`) in the Antigravity **Agent Marketplace** and install with one click.

## 2. Install Manually (Local / Workspace)

Clone this repository into your Antigravity plugins directory:

```bash
# Global Antigravity plugins directory
git clone https://github.com/mariozaizar/antigravity-email.git ~/.gemini/config/plugins/email-toolkit

# Or workspace-scoped
git clone https://github.com/mariozaizar/antigravity-email.git .agents/plugins/email-toolkit
```

On first launch, `scripts/run-mcp.mjs` automatically downloads and SHA-256-verifies the pinned `email-mcp-server.cjs` release bundle from [`mariozaizar/email-language-server`](https://github.com/mariozaizar/email-language-server/releases) into `~/.cache/email-language-server/`.

## 3. Local Development Overrides

To test against a local checkout of `email-language-server`, set:

```bash
export EMAIL_MCP_SERVER_PATH="/path/to/email-language-server/dist/email-mcp-server.cjs"
```

Or pin a specific release tag via `EMAIL_LS_VERSION=v0.1.0`.
