#!/usr/bin/env bash
# shellcheck source=/etc/os-release

set -euo pipefail

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Hostname: $(hostname)"
OS_NAME=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"')
echo "Operating System: $OS_NAME"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Uptime: $(uptime -p)"
echo "Current User: $(whoami)"

echo "=================================="
echo "       DISK USAGE"
echo "=================================="

df -h /

echo "=================================="
echo "       MEMORY USAGE"
echo "=================================="

free -h

echo "=================================="
echo "System information collected."
