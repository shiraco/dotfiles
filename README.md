# dotfiles

macOS の環境設定ファイル。

| ファイル | 内容 |
|---|---|
| `Brewfile` | Homebrew の formula / cask / tap と VSCode 拡張機能 |
| `.gitconfig` | Git の設定と alias |
| `.gitignore_global` | すべてのリポジトリで無視するファイル |
| `.vimrc` | Vim の設定 |
| `.zshrc` | zsh の設定（PATH・補完・`HOMEBREW_BUNDLE_FILE`） |
| `ssh/config` | SSH の設定（GitHub 用、キーチェーン連携）。秘密鍵は含まない |
| `~/.gitconfig.local`（リポジトリ外） | マシン固有・秘密の Git 設定。`.gitconfig` から読み込む |
| `~/.zshrc.local`（リポジトリ外） | マシン固有・秘密の zsh 設定。`.zshrc` から読み込む |
| `~/.ssh/config.local`（リポジトリ外） | 知られたくないホストの SSH 設定。`ssh/config` から読み込む |

## 新しい Mac のセットアップ

```bash
# 1. Homebrew をインストール（https://brew.sh）
# 2. このリポジトリを clone
git clone https://github.com/shiraco/dotfiles.git ~/dotfiles

# 3. 設定ファイルをシンボリックリンクで配置（既存ファイルは先に退避する）
for f in .zshrc .gitconfig; do [ -f ~/$f ] && [ ! -L ~/$f ] && mv ~/$f ~/$f.bak; done
ln -s ~/dotfiles/.zshrc ~/.zshrc
ln -s ~/dotfiles/.gitconfig ~/.gitconfig
ln -s ~/dotfiles/.gitignore_global ~/.gitignore_global
ln -s ~/dotfiles/.vimrc ~/.vimrc
mkdir -p ~/.ssh && chmod 700 ~/.ssh
ln -s ~/dotfiles/ssh/config ~/.ssh/config
source ~/.zshrc

# 4. まとめてインストール（HOMEBREW_BUNDLE_FILE は .zshrc で設定済み）
brew bundle
```

退避した `~/.zshrc.bak` などにマシン固有の設定があれば、`~/.zshrc.local` に移す。

SSH 鍵は Mac ごとに作り直す（リポジトリには入れない）。`gh auth login` で SSH を選べば、鍵の作成と GitHub への登録まで行われる。

## 注意事項（public リポジトリ）

このリポジトリは public。秘密情報を入れないこと。

- **`~/.gitconfig` はリポジトリのファイルそのもの**。シンボリックリンクなので、`git config --global ...` やツールによる書き込みは `~/dotfiles/.gitconfig` に直接入る。
- **マシン固有・秘密の Git 設定は `~/.gitconfig.local` に書く**。`.gitconfig` の末尾で `[include]` しているので自動で読み込まれ、`*.local` は `.gitignore` で除外済み。
  ```bash
  git config --file ~/.gitconfig.local user.email "work@example.com"
  ```
- **`~/.zshrc` もリポジトリのファイルそのもの**。インストーラが「`~/.zshrc` に追記」する設定（`export XXX_API_KEY=...` など）はそのまま public になるので、`~/.zshrc.local` に移す。特定のマシンにしかないパスを使う alias や設定も `~/.zshrc.local` に書く。
- **`ssh/config` に書いたホスト名は公開される**。社内サーバーや自宅の IP など知られたくないホストは `~/.ssh/config.local` に書く。秘密鍵（`~/.ssh/id_*`）は絶対に入れない。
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
