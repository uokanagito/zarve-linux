#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
    DEFAULT_LOG="/var/log/zarve-init.log"
else
    DEFAULT_LOG="/tmp/zarve-init.log"
fi

LOG_FILE="${ZARVE_INIT_LOG:-$DEFAULT_LOG}"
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
        log "WARN" "Not running as root. Skipping system-level service changes."
        return 1
    fi
    log "INFO" "Root privilege check passed."
    return 0
}

check_system() {
    local os_name mem_mb kernel_ver
    os_name="$(grep '^PRETTY_NAME=' /etc/os-release 2>/dev/null | cut -d'"' -f2 || echo 'Unknown OS')"
    mem_mb="$(awk '/MemTotal/ {printf "%.0f", $2/1024}' /proc/meminfo)"
    kernel_ver="$(uname -r)"

    log "INFO" "OS: ${os_name} | Kernel: ${kernel_ver} | RAM: ${mem_mb} MB"
    if [[ "$mem_mb" -lt 1800 ]]; then
        log "WARN" "Available RAM is under 2GB (${mem_mb} MB). Firefox Wayland may swap."
    fi
}

check_services() {
    local is_root="$1"
    local svc
    for svc in NetworkManager systemd-timesyncd; do
        if systemctl is-active --quiet "$svc" 2>/dev/null; then
            log "INFO" "Service active: ${svc}"
        else
            if [[ "$is_root" -eq 1 ]] && systemctl list-unit-files "${svc}.service" >/dev/null 2>&1; then
                log "WARN" "Service inactive: ${svc}. Attempting to start..."
                systemctl start "$svc" || log "ERROR" "Failed to start ${svc}"
            else
                log "WARN" "Service inactive or unmanaged: ${svc}"
            fi
        fi
    done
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
    local is_root=0
    log "INFO" "Starting zarve-init v0.1-alpha..."
    if check_root; then
        is_root=1
    fi
    check_system
    check_services "$is_root"
    check_network
    log "INFO" "zarve-init v0.1-alpha finished."
}

main "$@"
