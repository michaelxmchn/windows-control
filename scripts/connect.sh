#!/bin/bash
# 从 Linux 连接 Windows

WINDOWS_IP="$1"

if [ -z "$WINDOWS_IP" ]; then
    echo "用法: ./connect.sh <Windows-Tailscale-IP>"
    echo ""
    echo "示例:"
    echo "  ./connect.sh 100.x.x.x"
    echo ""
    echo "或者直接 SSH:"
    echo "  ssh michael@100.x.x.x"
    exit 1
fi

echo "=========================================="
echo "  连接到 Windows: $WINDOWS_IP"
echo "=========================================="
echo ""

ssh michael@$WINDOWS_IP
