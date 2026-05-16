#!/usr/bin/env bash
set -Eeuo pipefail
VERSION="0.1.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CONFIG_FILE="${CONFIG_FILE:-$PROJECT_DIR/config/config.example.env}"
DRY_RUN="${DRY_RUN:-0}"
VERBOSE="${VERBOSE:-0}"
CONFIRM="${CONFIRM:-0}"
UNDERSTAND_DELETE="${UNDERSTAND_DELETE:-0}"
on_error() { local exit_code=$? line_no=${1:-unknown}; log_error "Command failed at line $line_no with exit code $exit_code"; exit "$exit_code"; }
trap 'on_error $LINENO' ERR
load_config() { if [[ -n "${CONFIG_FILE:-}" && -f "$CONFIG_FILE" ]]; then set -a; source "$CONFIG_FILE"; set +a; fi; }
print_version() { printf '%s %s\n' "$1" "$VERSION"; }
