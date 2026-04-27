#!/bin/zsh

SCRIPT_DIR="${0:a:h}/setup_scripts"

"$SCRIPT_DIR/install-brew-packages.sh"
"$SCRIPT_DIR/configure-macos-defaults.sh"
"$SCRIPT_DIR/setup-fish.sh"
"$SCRIPT_DIR/setup-symlinks.sh"
"$SCRIPT_DIR/setup-ssh.sh"

echo "[Log] Setup complete!"
