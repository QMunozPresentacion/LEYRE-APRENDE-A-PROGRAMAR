#!/usr/bin/env bash
# Alternativa sin Docker: levanta el binario directamente con socat.
set -e

PORT="${1:-4309}"
cd "$(dirname "$0")"

if ! command -v socat >/dev/null 2>&1; then
    echo "No esta instalado socat. Instalalo con: sudo apt-get install socat"
    exit 1
fi

echo "Escuchando en 0.0.0.0:${PORT} con ./smtp1.32.bin"
exec socat "TCP-LISTEN:${PORT},reuseaddr,fork" "EXEC:./smtp1.32.bin,nofork"
