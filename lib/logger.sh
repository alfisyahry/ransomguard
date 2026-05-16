#!/usr/bin/env bash
set -Eeuo pipefail
LOG_LEVEL="${LOG_LEVEL:-INFO}"
VERBOSE="${VERBOSE:-0}"
_log_ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }
_log_emit() {
  local level="$1"; shift
  if [[ "$level" == "DEBUG" && "$VERBOSE" != "1" ]]; then return 0; fi
  printf '[%s] [%s] %s\n' "$(_log_ts)" "$level" "$*" >&2
}
log_info() { _log_emit INFO "$@"; }
log_warn() { _log_emit WARN "$@"; }
log_error() { _log_emit ERROR "$@"; }
log_debug() { _log_emit DEBUG "$@"; }
