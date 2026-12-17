#!/usr/bin/env bash
# AihocOps healthcheck: RAM, disk, dan container Docker.
# Aman: hanya baca. Tidak mengubah apa pun.
set -u

echo "=== $(date -u '+%Y-%m-%d %H:%M UTC') ==="

echo "--- RAM ---"
free -h || echo "free: gagal"

echo "--- DISK ---"
df -h / | tail -n +1

echo "--- DOCKER ---"
if docker ps >/dev/null 2>&1; then
    docker ps --format '{{.Names}}\t{{.Status}}\t{{.Image}}'
elif command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
    sudo -n docker ps --format '{{.Names}}\t{{.Status}}\t{{.Image}}'
else
    echo "Akses docker ditolak. Remediasi: sudo usermod -aG docker \$USER lalu re-login."
    exit 2
fi
