# AGENTS.md

This document provides operational context, technical constraints, testing protocols, and contribution rules for AI coding agents working in `antigravity-email`.

## Project Overview

`antigravity-email` is a thin [Google Antigravity](https://antigravity.google/docs/marketplace/) plugin providing RFC 5322, MIME, and MBOX email intelligence via MCP tools, progressive-disclosure skills, and plugin rules.

The runtime MCP server lives in its own standalone repository:
- **[`mariozaizar/email-language-server`](https://github.com/mariozaizar/email-language-server)**: Zero-runtime-dependency TypeScript/Node.js LSP (`email-language-server.cjs`) and MCP (`email-mcp-server.cjs`) bundles.

### Key Components

- `plugin.json`: Antigravity plugin manifest (`name: "email"`, `displayName: "Email"`, `logo`, `suggestedPrompts`). Keep top-level keys strictly within the Antigravity `plugin.json` schema.
- `images/icon.png`: Square Email Toolkit plugin icon.
- `mcp_config.json` & `scripts/run-mcp.mjs`: Zero-dependency MCP stdio launcher (checks `EMAIL_MCP_SERVER_PATH`, `PATH`, then SHA-256-verified GitHub Release cache).
- `skills/email-analysis/SKILL.md`: Progressive-disclosure agent skill for structured email analysis.
- `rules/AGENTS.md`: Plain Markdown plugin rules (no frontmatter).
- `docs/`: Zero-dependency GitHub Pages promotional landing page (`https://mariozaizar.github.io/antigravity-email/`).

### Technical Constraints & Verification

- Keep launcher scripts zero-dependency (Node.js 20+ built-ins only) and verify SHA-256 checksums when downloading release assets.
- Keep `rules/AGENTS.md` plain Markdown without YAML frontmatter.
- Validate JSON manifests and launcher syntax before opening a PR:
  ```bash
  node -e "for (const f of ['plugin.json','mcp_config.json']) JSON.parse(require('node:fs').readFileSync(f,'utf8'));"
  node --check scripts/run-mcp.mjs
  ```

## Pull Request & Contribution Rules

- **AI Contribution Policy**: All AI-assisted contributions must follow [AI_POLICY.md](AI_POLICY.md) (human accountability, local verification, human communication, and no unattended bot submissions).
- **Branch Protection & Direct Pushes**: AI agents must **never** push commits directly to the default branch (`main`). All work must be developed on a dedicated feature or topic branch and submitted via a Pull Request.
- **No Self-Merging**: AI agents must **never** merge Pull Requests into `main`. Merging is reserved for human maintainers, as merging to `main` automatically triggers `.github/workflows/release.yml`.
- **Focused Scope**: Keep changes focused on a single feature, fix, or enhancement.
- **Changelog & Full Release Preparation**:
  - Propose the appropriate [Semantic Versioning](https://semver.org/) bump in `plugin.json` and `CHANGELOG.md` (with today's date in `YYYY-MM-DD` and updated comparison links).
- **Security**: Never file public issues or PRs for security vulnerabilities. Refer to `SECURITY.md` for private disclosure via GitHub Security Advisories.
