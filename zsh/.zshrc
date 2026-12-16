source ${ZDOTDIR:-~}/.antidote/antidote.zsh
source ~/.zsh_plugins.zsh

# Enable Bash completion compatibility
autoload -Uz bashcompinit && bashcompinit

# Load slurm plugin
source ~/.zsh_plugins/slurm.plugin.zsh

# Load TMUX automatically
# Load tmux automatically
if command -v tmux >/dev/null 2>&1 \
    && [ -z "${TMUX:-}" ] \
    && [ -z "${VSCODE_TERMINAL:-}" ] \
    && [ "${TERM_PROGRAM:-}" != "vscode" ] \
    && [ -t 0 ] && [ -t 1 ]; then
    tmux new-session -A -s main
fi

# Editor configs
export VISUAL="nano"
export EDITOR="nano"

# Aliases
alias dl="cd ~/Downloads"

# Theme Configs
DEFAULT_USER=bobbyho

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Stata Path
export PATH="/usr/local/stata19:$PATH"

# Rust cargo path
export PATH=$PATH:$HOME/.cargo/bin

# uv autocomplete
if [ -x "$(command -v uv)" ]; then
    eval "$(uv generate-shell-completion zsh)"
    eval "$(uvx --generate-shell-completion zsh)"
fi

# llama.cpp autocomplete
if [ -x "$(command -v llama-cli)" ]; then
    eval "$(llama-cli --completion-bash)"
fi

# codex autocomplete
if [ -x "$(command -v codex)" ]; then
    eval "$(codex completion zsh)"
fi

# URL decode
function urldecode() { : "${*//+/ }"; echo -e "${_//%/\\x}"; }

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=('/home/bobbyho/.juliaup/bin' $path)
export PATH

# <<< juliaup initialize <<<

# Pixi Path
export PATH="/home/bobbyho/.pixi/bin:$PATH"
