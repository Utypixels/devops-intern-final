
#!/usr/bin/env bash

set -euo pipefail

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Hostname: $(hostname)"
echo "Operating System: $(. /etc/os-release && echo "$PRETTY_NAME")"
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
