# dotfiles

## Usage

### 1. このリポジトリをクローン

```sh
git clone <repo-url> ~/dotfiles
```

### 2. スクリプトに実行権限を付与

```sh
chmod +x ~/dotfiles/setup_scripts/*.sh ~/dotfiles/setup.sh
```

### 3. 全セットアップを一括実行

```sh
~/dotfiles/setup.sh
```

以下の順で実行されます：

| スクリプト | 内容 |
|---|---|
| `install-brew-packages.sh` | Homebrew + formulae + casks + MAS + VS Code 拡張機能 |
| `configure-macos-defaults.sh` | macOS の設定を適用 |
| `setup-fish.sh` | fish をデフォルトシェルに設定 |
| `setup-symlinks.sh` | dotfiles を `~/` にシンボリックリンク |
| `setup-ssh.sh` | SSH 鍵 (ed25519) の生成 |

---

### 個別実行

各スクリプトは単体でも実行できます。

```sh
~/dotfiles/setup_scripts/setup-symlinks.sh   # dotfiles のリンクだけ更新
~/dotfiles/setup_scripts/setup-ssh.sh        # SSH 鍵だけ生成
```

## Structure

```
dotfiles/
├── setup.sh                     # メインエントリポイント
├── home/                        # ~/  に展開される dotfiles
│   └── .config/
│       └── fish/
│           └── config.fish
└── setup_scripts/
    ├── install-brew-packages.sh # Homebrew 関連をまとめて実行
    ├── install-homebrew.sh
    ├── install-brew-formulae.sh
    ├── install-brew-casks.sh
    ├── install-mas-apps.sh
    ├── install-vscode-extensions.sh
    ├── configure-macos-defaults.sh
    ├── setup-fish.sh
    ├── setup-symlinks.sh
    └── setup-ssh.sh
```
