# antigravity-email

An **Email** plugin for [Google Antigravity](https://antigravity.google/docs/marketplace/) providing RFC 5322, MIME, and MBOX email intelligence via MCP tools, progressive-disclosure agent skills, and always-on safety rules, created with ❤ by [@mariozaizar](https://www.mariozaizar.com/) in California, US.

![antigravity-email preview](.github/social.png)

## Features

- **MCP Email Tools (`mcp_config.json`)**: Structured email parsing (`parse_email`), `Received:` hop delivery reports with Mermaid diagrams (`delivery_report`), 2-pass PII anonymization (`anonymize_email`), RFC 2047 / Base64 / Quoted-Printable decoding (`decode_mime`), safe attachment inspection and non-clobbering extraction (`extract_attachment`), and sanitized HTML previews (`preview_email`).
- **Agent Skill (`skills/email-analysis/SKILL.md`)**: Progressive-disclosure workflow guiding Antigravity agents through safe, structured `.eml` and `.mbox` inspection and redaction.
- **Plugin Rules (`rules/AGENTS.md`)**: Safety and fidelity guardrails active whenever the plugin is enabled.
- **Editor UI Companion**: Pair with [`vscode-email`](https://open-vsx.org/extension/mariozaizar/email) on **Open VSX** for syntax highlighting, folding, hover tooltips, and live preview panes inside Antigravity IDE.

## Architecture

```text
antigravity-email  (this repository: thin Google Antigravity plugin)
  ├── plugin.json
  ├── images/icon.png
  ├── mcp_config.json ──▶ scripts/run-mcp.mjs ──▶ email-mcp-server.cjs
  ├── skills/email-analysis/SKILL.md
  └── rules/AGENTS.md
```

All runtime parsing, decoding, sanitization, and anonymization live in the zero-dependency [`mariozaizar/email-language-server`](https://github.com/mariozaizar/email-language-server) repository.

## Installation

See **[INSTALL.md](INSTALL.md)** for Antigravity Agent Marketplace installation, local config installation (`~/.gemini/config/plugins/email`), and local development overrides (`EMAIL_MCP_SERVER_PATH`).

## References

- **Website**: [mariozaizar.github.io/antigravity-email](https://mariozaizar.github.io/antigravity-email/)
- **Documentation**:
  - [INSTALL.md](INSTALL.md)
  - [CHANGELOG.md](CHANGELOG.md)
  - [AGENTS.md](AGENTS.md)
- **Community & Policies**:
  - [ACCESSIBILITY.md](ACCESSIBILITY.md)
  - [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
  - [LICENSE.md](LICENSE.md)
  - [SECURITY.md](SECURITY.md)
- **Sibling Packages**:
  - [email-language-server](https://github.com/mariozaizar/email-language-server) *(Shared zero-dependency LSP & MCP runtime)*
  - [grok-email](https://github.com/mariozaizar/grok-email) *(Grok Build & Cursor agent plugin)*
  - [vscode-email](https://github.com/mariozaizar/vscode-email) *(Visual Studio Code & Open VSX: syntax highlighting & preview UI)*
  - [zed-email](https://github.com/mariozaizar/zed-email) *(Zed)*
  - [tree-sitter-email](https://github.com/mariozaizar/tree-sitter-email) *(Tree-sitter grammar & Wasm scanner)*
  - [email.sublime-syntax](https://github.com/mariozaizar/email.sublime-syntax) *(Sublime Text 4 & bat)*
  - [eml-tmLanguage](https://github.com/mariozaizar/eml-tmLanguage) *(Sublime Text 3 & TextMate 2)*
  - [language-eml](https://github.com/mariozaizar/language-eml) *(Pulsar & Atom)*
  - [emails](https://github.com/mariozaizar/emails) *(Shared test fixture corpus)*
