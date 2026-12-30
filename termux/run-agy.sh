#!/data/data/com.termux/files/usr/bin/bash
# Added for the Termux/Ubuntu community copy, 2026-12-30.
set -eu
if [ -f /etc/os-release ] && command -v free-antigravity >/dev/null 2>&1; then
    exec free-antigravity "$@"
fi
exec proot-distro login ubuntu -- /bin/bash -lc 'exec free-antigravity "$@"' -- "$@"
