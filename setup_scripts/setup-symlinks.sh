#!/bin/zsh

DOTFILES_DIR="${0:a:h}/../home"
DOTFILES_DIR="${DOTFILES_DIR:a}"

link() {
    local src="$1" dest="$2"
    if [[ -e "$dest" && ! -L "$dest" ]]; then
        echo "[Warn] $dest already exists (not a symlink). Skipping."
        return
    fi
    mkdir -p "${dest:h}"
    ln -sf "$src" "$dest"
    echo "[Log] Linked ${src#$DOTFILES_DIR/} -> $dest"
}

echo "[Log] Creating symlinks from $DOTFILES_DIR to $HOME..."

# トップレベルの dotfiles (home/.*)
for src in "$DOTFILES_DIR"/.*; do
    filename="${src:t}"
    [[ "$filename" == "." || "$filename" == ".." || "$filename" == ".config" ]] && continue
    link "$src" "$HOME/$filename"
done

# .config 以下はアプリディレクトリ単位でリンク
if [[ -d "$DOTFILES_DIR/.config" ]]; then
    for src in "$DOTFILES_DIR/.config"/*/; do
        appname="${src:t}"
        link "$src" "$HOME/.config/$appname"
    done
fi

echo "[Log] Symlinks setup complete!"
