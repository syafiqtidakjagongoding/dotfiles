# 1. PATH & ENV
export XDG_CONFIG_HOME="$HOME/.config"
export EDITOR=nvim
export NVM_DIR="$HOME/.nvm"
export JAVA_HOME=/usr/lib/jvm/default
export ZSH="$HOME/ohmyzsh"
# 2. PLUGINS (Daftarkan plugin git di sini agar 'gst' jalan)
plugins=(
  git 
  vi-mode
  z
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
  fzf
)

if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
else
  # Fallback kalau ternyata foldernya yang satu lagi
  export ZSH="$HOME/.oh-my-zsh/custom/plugins"
  source "$ZSH/oh-my-zsh.sh"
fi

typeset -U path
path=(
  $HOME/.local/bin $HOME/bin $HOME/.cargo/bin $HOME/go/bin 
  /usr/local/go/bin $HOME/flutter/bin $HOME/.bun/bin $path
)
export PATH

# 2. OPTIMASI AUTOCOMPLETE (Sangat penting di Artix)
autoload -Uz compinit
compinit -C

# 3. MANAGE PLUGINS MANUAL (Tanpa Oh My Zsh yang rusak)
# Kita panggil langsung dari folder custom kamu
#PLUGIN_DIR="$HOME/.oh-my-zsh/custom/plugins"
#[ -f $PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source $PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
#[ -f $PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source $PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh

# 4. EVALS (Mesin utama terminalmu)
eval "$(oh-my-posh init zsh --config ~/.poshthemes/catppuccin_latte.omp.json)"
eval "$(zoxide init zsh)"
eval "$(pyenv init - zsh)"
source <(fzf --zsh)

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# 6. ALIASES
alias vi="nvim"
alias vim="nvim"
alias nv="nvim"
alias ls="eza"
alias ll="ls -alh"
alias ai="tgpt"
alias antigravity="/opt/Antigravity IDE/bin/antigravity-ide"

export OLLAMA_API_BASE="http://localhost:11434"
export CHROME_EXECUTABLE="/usr/bin/chromium"
export TERMINAL="foot"

# 7. EXTERNAL FILES
[ -f ~/.sharedrc ] && source ~/.sharedrc
[ -f ~/.hiddenrc ] && source ~/.hiddenrc
[[ -e ~/.phpbrew/bashrc ]] && source ~/.phpbrew/bashrc

# opencode
export PATH=/home/syafiq/.opencode/bin:$PATH

alias code=/opt/vscode/code


#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
#phpbrew use php-8.3.30
