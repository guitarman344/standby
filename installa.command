#!/bin/zsh
# Doppio clic dal Finder: compila e installa Standby.
cd "$(dirname "$0")"
./build.sh --install
echo ""
echo "Fatto. Puoi chiudere questa finestra."
