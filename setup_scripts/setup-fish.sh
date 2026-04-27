#!/bin/zsh

FISH_PATH="/opt/homebrew/bin/fish"

echo "[Log] Setting up fish shell..."

if ! grep -qF "$FISH_PATH" /etc/shells; then
    echo "[Log] Adding fish to /etc/shells..."
    echo "$FISH_PATH" | sudo tee -a /etc/shells
fi

if [[ "$SHELL" != "$FISH_PATH" ]]; then
    echo "[Log] Changing default shell to fish..."
    chsh -s "$FISH_PATH"
else
    echo "[Log] fish is already the default shell."
fi

echo "[Log] fish setup complete!"
