#!/usr/bin/env bash
# Purpose: Safely uninstall the ransomguard symlink.
# Usage: ./uninstall.sh [--prefix DIR] --confirm
# Required environment variables: none
# Safety notes: Does not remove backups, reports, config, vaults, or user data.
set -Eeuo pipefail
PREFIX="${HOME}/.local/bin"; CONFIRM=0
while [[ $# -gt 0 ]]; do case "$1" in --prefix) PREFIX="${2:-}"; shift 2 ;; --confirm) CONFIRM=1; shift ;; -h|--help) echo "Usage: ./uninstall.sh [--prefix DIR] --confirm"; exit 0 ;; *) echo "Unknown option: $1" >&2; exit 1 ;; esac; done
[[ "$CONFIRM" == 1 ]] || { echo "Refusing uninstall without --confirm" >&2; exit 1; }
rm -f -- "$PREFIX/ransomguard"
echo "Removed symlink only: $PREFIX/ransomguard"
