#!/bin/zsh

KEY_PATH="$HOME/.ssh/id_ed25519"

if [[ -f "$KEY_PATH" ]]; then
    echo "[Log] SSH key already exists at $KEY_PATH. Skipping."
else
    echo "[Log] Generating SSH key (ed25519)..."
    print -n "Email for SSH key: "
    read ssh_email
    ssh-keygen -t ed25519 -C "$ssh_email" -f "$KEY_PATH" -N ""
    echo "[Log] SSH key generated."
fi

echo "[Log] Adding key to ssh-agent..."
eval "$(ssh-agent -s)"
ssh-add "$KEY_PATH"

echo ""
echo "[Log] Public key (add this to GitHub etc.):"
cat "${KEY_PATH}.pub"
