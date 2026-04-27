#!/bin/zsh

SCRIPT_DIR="${0:a:h}"

"$SCRIPT_DIR/install-homebrew.sh"
"$SCRIPT_DIR/install-brew-formulae.sh"
"$SCRIPT_DIR/install-brew-casks.sh"
"$SCRIPT_DIR/install-mas-apps.sh"
"$SCRIPT_DIR/install-vscode-extensions.sh"

echo "[Log] Installation complete!"
