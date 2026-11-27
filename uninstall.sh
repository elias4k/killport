#!/usr/bin/env bash
#
# Script de desinstalación para killport
#

set -e

TARGET="/usr/local/bin/killport"

if [ ! -f "$TARGET" ]; then
    echo "killport no está instalado en $TARGET."
    exit 0
fi

echo "Desinstalando killport de $TARGET..."
if [ "$EUID" -ne 0 ]; then
    sudo rm -f "$TARGET"
else
    rm -f "$TARGET"
fi

echo "killport ha sido desinstalado correctamente."
