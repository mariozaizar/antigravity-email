#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_NAME="email"
PLUGINS_DIR="${HOME}/.gemini/config/plugins"
TARGET_LINK="${PLUGINS_DIR}/${PLUGIN_NAME}"

ACTION="link"

usage() {
  cat <<'EOF'
Usage: ./scripts/link_antigravity.sh [options]

Link or unlink this antigravity-email working copy in Google Antigravity
(~/.gemini/config/plugins/email) for local development.

Options:
  link        Link this checkout into Antigravity (default)
  --unlink    Unlink the symlink from Antigravity
  --status    Show current link status
  -h, --help  Show this help message

Examples:
  ./scripts/link_antigravity.sh
  ./scripts/link_antigravity.sh --status
  ./scripts/link_antigravity.sh --unlink
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    link)
      ACTION="link"
      ;;
    unlink|--unlink)
      ACTION="unlink"
      ;;
    status|--status)
      ACTION="status"
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown option '$1'" >&2
      echo >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

case "$ACTION" in
  status)
    if [[ -L "$TARGET_LINK" ]]; then
      echo "Linked: $TARGET_LINK -> $(readlink "$TARGET_LINK")"
    elif [[ -e "$TARGET_LINK" ]]; then
      echo "Installed (non-symlink directory): $TARGET_LINK"
    else
      echo "Not linked: $TARGET_LINK"
    fi
    ;;
  link)
    if [[ -e "$TARGET_LINK" && ! -L "$TARGET_LINK" ]]; then
      echo "Error: $TARGET_LINK exists and is not a symlink. Remove or back it up first." >&2
      exit 1
    fi
    mkdir -p "$PLUGINS_DIR"
    ln -sfnv "$REPO_ROOT" "$TARGET_LINK"
    echo "Done! Start a new Antigravity conversation (or refresh/restart the app) to use Email."
    ;;
  unlink)
    if [[ -L "$TARGET_LINK" ]]; then
      rm -v "$TARGET_LINK"
      echo "Done! Unlinked $PLUGIN_NAME from Antigravity."
    elif [[ -e "$TARGET_LINK" ]]; then
      echo "Error: $TARGET_LINK is not a symlink; refusing to remove." >&2
      exit 1
    else
      echo "Nothing to unlink: $TARGET_LINK does not exist."
    fi
    ;;
esac
