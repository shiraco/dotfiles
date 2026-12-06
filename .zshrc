# ~/.zshrc  (~/dotfiles/.zshrc へのシンボリックリンク。public リポジトリなので秘密情報を書かない)

# --- 補完 ---
autoload -Uz compinit && compinit
command -v uv >/dev/null && eval "$(uv generate-shell-completion zsh)"

# --- オプション ---
setopt interactive_comments

# --- PATH ---
typeset -U path PATH  # 重複を自動で除く
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
export PATH="/opt/homebrew/opt/python@3.14/libexec/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# --- Homebrew Bundle: ~/dotfiles/Brewfile を既定にする ---
export HOMEBREW_BUNDLE_FILE="$HOME/dotfiles/Brewfile"

# --- マシン固有・秘密の設定は ~/.zshrc.local に書く（リポジトリに含めない） ---
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
