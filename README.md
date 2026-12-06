# dotfiles

macOS の環境設定ファイル。

| ファイル | 内容 |
|---|---|
| `Brewfile` | Homebrew の formula / cask / tap と VSCode 拡張機能 |
| `.gitconfig` | Git の設定と alias |
| `.gitignore_global` | すべてのリポジトリで無視するファイル |
| `.vimrc` | Vim の設定 |
| `~/.gitconfig.local`（リポジトリ外） | マシン固有・秘密の Git 設定。`.gitconfig` から読み込む |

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

設定ファイルはシンボリックリンクで使う（既存ファイルは先に退避する）。

```bash
[ -f ~/.gitconfig ] && mv ~/.gitconfig ~/.gitconfig.bak
ln -s ~/dotfiles/.gitconfig ~/.gitconfig
ln -s ~/dotfiles/.gitignore_global ~/.gitignore_global
ln -s ~/dotfiles/.vimrc ~/.vimrc
```

## 注意事項（public リポジトリ）

このリポジトリは public。秘密情報を入れないこと。

- **`~/.gitconfig` はリポジトリのファイルそのもの**。シンボリックリンクなので、`git config --global ...` やツールによる書き込みは `~/dotfiles/.gitconfig` に直接入る。
- **マシン固有・秘密の Git 設定は `~/.gitconfig.local` に書く**。`.gitconfig` の末尾で `[include]` しているので自動で読み込まれ、`*.local` は `.gitignore` で除外済み。
  ```bash
  git config --file ~/.gitconfig.local user.email "work@example.com"
  ```
- **commit 前に必ず差分を確認する**。トークン・パスワード・認証用ヘルパーの設定などが紛れ込んでいないか見る。
  ```bash
  git -C ~/dotfiles diff
  ```
- `.ssh/`、`*.pem`、`*.key`、`id_*`、`.env` などは `.gitignore` で除外しているが、ファイル名を変えれば入ってしまうので過信しない。
- `brew bundle dump` は使っているツール名を書き出すだけで秘密情報は含まないが、private な tap や社内ツールの名前が出ていないかは確認する。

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
