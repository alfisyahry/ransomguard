#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
./bin/ransomguard --help >/dev/null
./bin/ransomguard --version
./bin/ransomguard --watch /var/www --threshold 100 --dry-run
