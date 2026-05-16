#!/usr/bin/env bash
set -Eeuo pipefail
fail() { log_error "$*"; exit 1; }
require_command() { command -v "$1" >/dev/null 2>&1 || fail "Missing dependency: $1. Install it with your OS package manager and retry."; }
optional_command() { command -v "$1" >/dev/null 2>&1; }
ensure_not_root_user() { if [[ "$(id -u 2>/dev/null || echo 1)" == "0" && "${ALLOW_ROOT:-0}" != "1" ]]; then fail "Refusing to run as root by default. Set ALLOW_ROOT=1 only after reading the security docs."; fi; }
validate_non_empty_path() { local value="${1:-}" label="${2:-path}"; [[ -n "$value" ]] || fail "$label must not be empty."; }
normalize_path() { local value="$1"; if command -v realpath >/dev/null 2>&1; then realpath -m "$value"; else printf '%s\n' "$value"; fi; }
reject_dangerous_path() {
  local value="${1:-}" label="${2:-path}" normalized
  validate_non_empty_path "$value" "$label"
  normalized="$(normalize_path "$value")"
  case "$normalized" in /|/home|/etc|/var|/usr|/bin|/sbin|/lib|/lib64|/opt|/root|[A-Za-z]:/|[A-Za-z]:\\) fail "Refusing dangerous $label: $normalized" ;; esac
}
require_confirm() { [[ "${CONFIRM:-0}" == "1" ]] || fail "Destructive mode requires --confirm."; }
require_ghost_delete_confirm() { require_confirm; [[ "${UNDERSTAND_DELETE:-0}" == "1" ]] || fail "GhostBackup deletion requires --i-understand-permanent-delete."; }
run_or_dry() { if [[ "${DRY_RUN:-0}" == "1" ]]; then log_info "DRY-RUN: $*"; else "$@"; fi; }
