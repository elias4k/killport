#!/usr/bin/env bash
#
# Script de instalación para killport en el sistema (/usr/local/bin)
#

set -e

INSTALL_DIR="/usr/local/bin"
SCRIPT_SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/killport"

if [ ! -f "$SCRIPT_SRC" ]; then
    echo "Error: No se encontró el ejecutable $SCRIPT_SRC" >&2
    exit 1
fi

chmod +x "$SCRIPT_SRC"

echo "Instalando killport en $INSTALL_DIR..."
if [ "$EUID" -ne 0 ]; then
    sudo cp "$SCRIPT_SRC" "$INSTALL_DIR/killport"
    sudo chmod 755 "$INSTALL_DIR/killport"
else
    cp "$SCRIPT_SRC" "$INSTALL_DIR/killport"
    chmod 755 "$INSTALL_DIR/killport"
fi

echo "¡Instalación completada con éxito!"
echo "Ahora puedes ejecutar 'killport <puerto>' desde cualquier terminal."
