# dotfiles

macOS の環境設定ファイル。

| ファイル | 内容 |
|---|---|
| `Brewfile` | Homebrew の formula / cask / tap と VSCode 拡張機能 |
| `.gitconfig` | Git の設定と alias |
| `.gitignore_global` | すべてのリポジトリで無視するファイル |
| `.vimrc` | Vim の設定 |

## 新しい Mac のセットアップ

```bash
# 1. Homebrew をインストール（https://brew.sh）
# 2. このリポジトリを clone
git clone https://github.com/shiraco/dotfiles.git ~/dotfiles

# 3. Brewfile の場所を設定（~/.zshrc に追記）
echo 'export HOMEBREW_BUNDLE_FILE="$HOME/dotfiles/Brewfile"' >> ~/.zshrc
source ~/.zshrc

# 4. まとめてインストール
brew bundle
```

設定ファイルを使う場合はシンボリックリンクを張る（既存ファイルは先に退避する）。

```bash
ln -s ~/dotfiles/.gitconfig ~/.gitconfig
ln -s ~/dotfiles/.gitignore_global ~/.gitignore_global
ln -s ~/dotfiles/.vimrc ~/.vimrc
```

## Brewfile の更新

普段は `brew install` で入れ、ときどき今の環境を書き出して差分を確認する。

```bash
brew bundle dump --force
git -C ~/dotfiles diff
git -C ~/dotfiles commit -am "Update Brewfile"
git -C ~/dotfiles push
```

## 確認用コマンド

```bash
brew bundle check --verbose   # Brewfile にあって未インストールのもの
brew bundle cleanup           # インストール済みで Brewfile にないもの（削除はしない）
```
