#!/bin/zsh

# macOS デフォルト設定スクリプト
# デフォルト値から変更されているもののみ記載

echo "[Log] Configuring macOS defaults..."

# ============================================================
# 外観 (Appearance)
# システム設定 > 外観
# ============================================================

# 外観モードを自動（時刻で切り替え）にする（デフォルト: ライト固定）
defaults write NSGlobalDomain AppleInterfaceStyleSwitchesAutomatically -bool true


# ============================================================
# デスクトップとDock (Desktop & Dock)
# システム設定 > デスクトップとDock
# ============================================================

# Dock のアイコンサイズ（デフォルト: 64）
defaults write com.apple.dock tilesize -int 45

# Dock を自動的に表示/非表示（デフォルト: false）
defaults write com.apple.dock autohide -bool true

# 最近使ったアプリをDockに表示しない（デフォルト: true）
defaults write com.apple.dock show-recents -bool false

# Spaces を最近の使用順に自動的に並べ替えない（デフォルト: true）
defaults write com.apple.dock mru-spaces -bool false

# ホットコーナー: 左上・右下を無効化（誤爆防止）（デフォルト: 0 = 未設定）
defaults write com.apple.dock wvous-tl-corner -int 1
defaults write com.apple.dock wvous-tl-modifier -int 0
defaults write com.apple.dock wvous-br-corner -int 1
defaults write com.apple.dock wvous-br-modifier -int 0

# ジェスチャー: デスクトップ表示を無効化（デフォルト: true）
defaults write com.apple.dock showDesktopGestureEnabled -bool false

# ジェスチャー: Launchpad を無効化（デフォルト: true）
defaults write com.apple.dock showLaunchpadGestureEnabled -bool false

# タイトルバーのダブルクリック動作をオフ（デフォルト: zoom）
defaults write NSGlobalDomain AppleMiniaturizeOnDoubleClick -bool false


# ============================================================
# キーボード (Keyboard)
# システム設定 > キーボード
# ============================================================

# キーのリピート速度（デフォルト: 6、低いほど速い）
defaults write NSGlobalDomain KeyRepeat -int 2

# キーリピート開始までの遅延（デフォルト: 68、低いほど速い）
defaults write NSGlobalDomain InitialKeyRepeat -int 35

# 長押しでアクセント文字メニューを表示しない（デフォルト: true）
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# 自動大文字変換を無効化（デフォルト: true）
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

# スペルチェックを無効化（デフォルト: true）
defaults write NSGlobalDomain NSAllowContinuousSpellChecking -bool false


# ============================================================
# トラックパッド (Trackpad)
# システム設定 > トラックパッド
# ============================================================

# タップでクリックを有効化（デフォルト: false）
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# ドラッグをタップで有効化（デフォルト: false）
defaults write com.apple.AppleMultitouchTrackpad Dragging -bool true

# 強めのクリック（Force Click）を無効化（デフォルト: false）
defaults write com.apple.AppleMultitouchTrackpad ForceSuppressed -bool true
defaults write com.apple.AppleMultitouchTrackpad ActuateDetents -bool false

# トラックパッドの速度（デフォルト: 1）
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 1.5


# ============================================================
# マウス (Mouse)
# システム設定 > マウス
# ============================================================

# マウスの速度（デフォルト: 1）
defaults write NSGlobalDomain com.apple.mouse.scaling -int 3


# ============================================================
# Finder
# Finder > 表示 / 環境設定
# ============================================================

# 全ファイルの拡張子を表示（デフォルト: false）
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# パスバーを表示（デフォルト: false）
defaults write com.apple.finder ShowPathbar -bool true

# ステータスバーを表示（デフォルト: false）
defaults write com.apple.finder ShowStatusBar -bool true

# デフォルトの表示形式をリスト表示に（デフォルト: icnv = アイコン表示）
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# ネットワーク・USBドライブに .DS_Store を作らない
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# 拡張子変更時の警告を無効化（デフォルト: true）
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# ゴミ箱を空にする際の確認ダイアログを無効化（デフォルト: true）
defaults write com.apple.finder WarnOnEmptyTrash -bool false


# ============================================================
# コントロールセンター / メニューバー時計
# システム設定 > コントロールセンター
# ============================================================

# 時計: AM/PM を表示（デフォルト: false）
defaults write com.apple.menuextra.clock ShowAMPM -bool true

# 時計: 曜日を表示（デフォルト: false）
defaults write com.apple.menuextra.clock ShowDayOfWeek -bool true

# 時計: 日付を非表示（デフォルト: true）
defaults write com.apple.menuextra.clock ShowDate -bool false

# バッテリー残量をパーセントで表示（デフォルト: false）
defaults write com.apple.menuextra.battery ShowPercent -bool true


# ============================================================
# クラッシュレポート
# ============================================================

# クラッシュ時にダイアログではなく通知に変更（デフォルト: ダイアログ）
defaults write com.apple.CrashReporter UseUNC -int 1


# ============================================================
# TextEdit
# ============================================================

# デフォルトをプレーンテキストに（デフォルト: リッチテキスト）
defaults write com.apple.TextEdit RichText -int 0


# ============================================================
# 設定を反映
# ============================================================

echo "[Log] Restarting affected apps..."
killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true
killall SystemUIServer 2>/dev/null || true

echo "[Log] macOS defaults configuration complete!"
