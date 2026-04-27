#!/bin/zsh

if ! command -v brew &> /dev/null; then
    echo "[Log] Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "[Log] Homebrew is already installed."
fi

echo "[Log] Updating Homebrew..."
brew update
