#!/usr/bin/env bash
# Purpose: Safely install ransomguard by creating a local symlink.
# Usage: ./install.sh [--prefix DIR]
# Required environment variables: none
# Safety notes: Does not install dependencies or modify shell profiles automatically.
set -Eeuo pipefail
PREFIX="${HOME}/.local/bin"
while [[ $# -gt 0 ]]; do case "$1" in --prefix) PREFIX="${2:-}"; shift 2 ;; -h|--help) echo "Usage: ./install.sh [--prefix DIR]"; exit 0 ;; *) echo "Unknown option: $1" >&2; exit 1 ;; esac; done
mkdir -p "$PREFIX"
ln -sfn "$(pwd)/bin/ransomguard" "$PREFIX/ransomguard"
echo "Installed symlink: $PREFIX/ransomguard"
