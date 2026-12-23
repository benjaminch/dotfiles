# >>> lig pre >>>
if command -v lig >/dev/null 2>&1; then
  eval "$(lig init zsh pre)"
fi
# <<< lig pre <<<

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="/Users/benjaminch/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="simple"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# Caution: this setting can cause issues with multiline prompts (zsh 5.7.1 and newer seem to work)
# See https://github.com/ohmyzsh/ohmyzsh/issues/5765
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  fzf
)

source $ZSH/oh-my-zsh.sh

# Use native Zsh completion on Tab; keep the other fzf key bindings.
bindkey '^I' expand-or-complete

# Initialize zoxide
# --cmd z: Use 'z' command instead of default 'cd'
# This gives you: z <path>, zi (interactive), za (add), zq (query), zr (remove)
eval "$(zoxide init zsh --cmd z)"

# sobriquet - fuzzy finder for shell aliases
sobriquet() {
  case "$1" in
    init|generate|config|stats|audit|tip|--help|-h|--version|-V)
      command sobriquet "$@"
      return
      ;;
  esac
  local selected
  selected=$(command sobriquet "$@" 2>/dev/null)
  local exit_code=$?
  if [[ $exit_code -eq 0 && -n "$selected" ]]; then
    print -z "$selected"
  fi
  return $exit_code
}

# Alias tips - show reminders when you use full commands instead of aliases
# To enable: set SOBRIQUET_TIPS_ENABLE=1 in your shell config
_sobriquet_preexec() {
  if [[ "${SOBRIQUET_TIPS_ENABLE:-0}" == "1" ]]; then
    local cmd="$1"
    local tip
    tip=$(command sobriquet tip "$cmd" 2>/dev/null)
    if [[ -n "$tip" ]]; then
      echo "$tip"
    fi
  fi
}

autoload -U add-zsh-hook
add-zsh-hook preexec _sobriquet_preexec

# Short alias
alias sq=sobriquet

# Enable alias tips (set to 0 to disable)
export SOBRIQUET_TIPS_ENABLE=1

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Global aliases
source ~/.zshrc_aliases

# Qovery aliases (private, not in dotfiles)
if [ -f ~/.zshrc_qovery_aliases ]; then
  source ~/.zshrc_qovery_aliases
fi

# Command history with atuin
eval "$(atuin init zsh)"

# Theme starship
eval "$(starship init zsh)"

# Google Cloud SDK
if [ -f "$(brew --prefix)/share/google-cloud-sdk/path.zsh.inc" ]; then
  source "$(brew --prefix)/share/google-cloud-sdk/path.zsh.inc"
  source "$(brew --prefix)/share/google-cloud-sdk/completion.zsh.inc"
fi

# Atuin env
if [ -f "$HOME/.atuin/bin/env" ]; then
  . "$HOME/.atuin/bin/env"
fi

# Broot launcher
if [ -f "$HOME/.config/broot/launcher/bash/br" ]; then
  source "$HOME/.config/broot/launcher/bash/br"
fi

# >>> lig post >>>
if command -v lig >/dev/null 2>&1; then
  eval "$(lig init zsh post)"
fi
# <<< lig post <<<
