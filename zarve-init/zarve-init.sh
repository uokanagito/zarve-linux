#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="${ZARVE_INIT_LOG:-/tmp/zarve-init.log}"
TARGET_HOST="${ZARVE_NET_CHECK_HOST:-1.1.1.1}"

log() {
    local level="$1"
    shift
    local msg="$*"
    local ts
    ts="$(date '+%Y-%m-%d %H:%M:%S')"
    printf '[%s] [%s] %s\n' "$ts" "$level" "$msg" | tee -a "$LOG_FILE"
}

check_root() {
    if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
        log "WARN" "Not running as root. Skipping system-level changes for test."
        return 1
    fi
    log "INFO" "Root privilege check passed."
    return 0
}

check_network() {
    log "INFO" "Checking network via ${TARGET_HOST}..."
    if ping -c 1 -W 3 "$TARGET_HOST" >/dev/null 2>&1; then
        log "INFO" "Network is reachable."
    else
        log "WARN" "Network check failed or blocked."
    fi
}

main() {
    log "INFO" "Starting zarve-init skeleton..."
    check_root || true
    check_network
    log "INFO" "zarve-init skeleton finished."
}

main "$@"
