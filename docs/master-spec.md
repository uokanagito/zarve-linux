# Zarve Linux Core Spec
- Base: Debian 13 (Trixie)
- Philosophy: 부팅·네트워크·패키지·안정성 우선
- Architecture: Debian 13 ➔ zarve-init ➔ zpkg ➔ Sway Edition (Wayland/Sway/Waybar) / Desktop Edition (XFCE)
- Default Browser: Firefox (Wayland, RAM 2GB+)
- Package Strategy:
  1. zpkg (Python/Bash 기반 apt/dpkg 래퍼: update/upgrade/install/remove/search)
  2. Zarve 전용 apt Repository 구축
  3. 후순위 검토: .zrv 포맷 및 Zarve Vault
