#!/bin/sh

set -eu

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo ""
echo "USER INFORMATION"
echo "Current User: $(whoami)"
echo "Effective UID: $(id -u)"

echo ""
echo "HOST INFORMATION"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Date: $(date -Iseconds)"

echo ""
echo "DISK INFORMATION"
df -h /

echo ""
echo "MEMORY INFORMATION"
free -h

echo ""
echo "DOCKER INFORMATION"

if docker info >/dev/null 2>&1; then
    echo "Docker Status: Running"
else
    echo "Docker Status: Not Running or Unavailable"
fi

echo ""
echo "======================================"
echo "       END OF SYSTEM REPORT"
echo "======================================"
