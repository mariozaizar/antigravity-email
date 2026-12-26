# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.0.3] - 2026-12-26

### Added

- **Automated `email-language-server` Sync Workflow (`.github/workflows/sync-email-language-server.yml`)**: Checks weekly (and via manual dispatch) for new releases of [`mariozaizar/email-language-server`](https://github.com/mariozaizar/email-language-server), verifies the release bundle SHA-256 checksum, updates `scripts/run-mcp.mjs`, validates manifests and launcher syntax, and opens or updates a Pull Request.

### Changed

- **MCP Server Runtime (`email-language-server@v0.4.1`)**: Bumped default `email-mcp-server.cjs` release tag from `v0.1.0` to `v0.4.1` and pinned its SHA-256 digest in `scripts/run-mcp.mjs`.

### Security

- **Fail-Closed Checksum Verification (`scripts/run-mcp.mjs`)**: Verified default downloads against the committed `DEFAULT_ASSET_SHA256` digest and required a valid `.sha256` response when overriding `EMAIL_LS_VERSION` (instead of skipping verification on fetch failure).

## [0.0.2] - 2026-12-21

### Added

- **Local Development Link Helper (`scripts/link_antigravity.sh`)**: Added a shell script to link, check status (`--status`), and unlink (`--unlink`) a local checkout into `~/.gemini/config/plugins/email`.
- **GitHub Pages Site (`docs/`)**: Added a zero-dependency promotional landing page (`https://mariozaizar.github.io/antigravity-email/`) with light/dark theme toggle, plugin/MCP capabilities overview, 8-card feature grid, and ecosystem section.
- **Social Preview Banner (`.github/social.png`)**: Added a `1280×640` Gmail Red social banner matching `email-language-server` (also wired into `README.md` and `docs/images/social.png`).

### Changed

- Renamed plugin identity and MCP server from `email-toolkit` / **Email Toolkit** to `email` / **Email** across `plugin.json`, `mcp_config.json`, skills, rules, and documentation.
- Replaced `assets/logo.svg` with `images/icon.png` matching the sister Email repositories.
- Updated `plugin.json` `homepage` and `README.md` website link to point to `https://mariozaizar.github.io/antigravity-email/`.

## [0.0.1] - 2026-12-21

### Added

- **Initial Google Antigravity Plugin Scaffold (`v0.0.1`)**:
  - `plugin.json` manifest (`email-toolkit` / **Email Toolkit**) with `suggestedPrompts` and `assets/logo.svg`.
  - `mcp_config.json` and zero-dependency launcher `scripts/run-mcp.mjs` backed by `email-mcp-server.cjs` from [`mariozaizar/email-language-server`](https://github.com/mariozaizar/email-language-server).
  - `skills/email-analysis/SKILL.md` progressive-disclosure skill and `rules/AGENTS.md` plugin rules.
  - Project documentation, policies, and automated GitHub release workflow.

[Unreleased]: https://github.com/mariozaizar/antigravity-email/compare/v0.0.3...HEAD
[0.0.3]: https://github.com/mariozaizar/antigravity-email/compare/v0.0.2...v0.0.3
[0.0.2]: https://github.com/mariozaizar/antigravity-email/compare/v0.0.1...v0.0.2
[0.0.1]: https://github.com/mariozaizar/antigravity-email/releases/tag/v0.0.1
