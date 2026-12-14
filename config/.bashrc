# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# ------------ Enable `nix` commands for environment isolation ----------------
# Install nix if not present
if ! command -v nix &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install \
        | sh -s -- --no-daemon
fi
# Setup nix paths and whatnot
. /home/dmertz/.nix-profile/etc/profile.d/nix.sh
# Alias a bunch of commands
if command -v nix &> /dev/null; then
    . /home/dmertz/.nix-profile/etc/profile.d/nix.sh
    export EDITOR='nix shell nixpkgs#neovim nixpkgs#ruff --command nvim'
    export GIT_PAGER='nix shell nixpkgs#bat --command bat -p'
    # Nix shell aliases
    alias bat='nix shell nixpkgs#bat --command bat'
    alias betterleaks='nix shell nixpkgs#betterleaks --command betterleaks'
    alias chafa='nix shell nixpkgs#chafa --command chafa'
    alias cloc='nix shell nixpkgs#cloc --command cloc'
    alias dust='nix shell nixpkgs#dust --command dust'
    alias dunix='dust /nix/'
    alias fetch='nix shell nixpkgs#fastfetch --command fastfetch'
    alias go='nix shell nixpkgs#go --command go'
    alias gum='nix shell nixpkgs#gum --command gum'
    alias java='nix shell nixpkgs#jre --command java'
    alias lazygit='nix shell nixpkgs#lazygit --command lazygit'
    alias links='nix shell nixpkgs#links2 --command links'
    alias ls='nix shell nixpkgs#eza --command eza'
    alias lh='nix shell nixpkgs#eza --command eza -laGh --time-style=long-iso --no-user'
    alias ll='nix shell nixpkgs#eza --command eza -laB'
    alias lynx='nix shell nixpkgs#lynx --command lynx'
    alias nv='nix shell nixpkgs#neovim nixpkgs#ruff nixpkgs#stylua --command nvim'
    alias nvim='nv'
    alias nvs='nv -S'
    alias pandoc='nix shell nixpkgs#pandoc --command pandoc'
    alias ruby='nix shell nixpkgs#ruby --command ruby'
    alias shellcheck='nix shell nixpkgs#shellcheck --command shellcheck'
    alias stylua='nix shell nixpkgs#stylua --command stylua'
    alias tldr='nix shell nixpkgs#tealdeer --command tldr'
    alias tree='nix shell nixpkgs#eza --command eza -T -L2'
    alias zig='nix shell nixpkgs#zig --command zig'
# If we still failed to install nix, set a couple usable vars/aliases    
else
    export EDITOR=vim
    export GIT_PAGER=less
    alias ll='ls -laB'
    alias lh='ls -laGh'
fi	

# -------------------- Configure prompt ---------------------------------------
export LS_COLORS='di=1:fi=0:ln=31:pi=5:so=5:bd=5:cd=5:or=31:mi=0:ex=35:*.rpm=90'
export CLICOLOR=1
export PS1="\[\e]2; \w (\u)\a\]\!-\[\e[1;38m\]\W\[\e[0m\e[1;37m\] %\[\e[0m\] "

# A bit of sanity in tool preferences
export MANPAGER="less -R --use-color -Dd+r -Du+b"

# F12 for clipboard selection
bind '"\e[24~":"clip-select\r"'
# F8 for clipboard pruning
bind '"\e[19~":"clip-prune\r"'

# -------------------- Configure paths ----------------------------------------
# My personal scripts come first in search order
export PATH="$HOME/bin:$PATH"

# Various local tools come after personal scripts
export PATH="$HOME/.local/bin:$PATH"

# uv (and possibly other binaries)
export PATH="$PATH:$HOME/.local/bin/env"

# Rust
export PATH="$PATH:$HOME/.cargo/bin"

# Golang
export PATH="$PATH:$HOME/go/bin"

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# Configure NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# load nvm bash_completion
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"


# For now, most work is SEIU, and putting uv cache on external drive will 
# allow for more efficient access (same physical drive is needed), use
# `--cache-dir=blah` to override
export UV_CACHE_DIR="/media/dmertz/DQM-Backup/uv-cache"

# PYTHONPATH includes Ada development
export PYTHONPATH="$PYTHONPATH:$HOME/SEIU/ada-unified/server"
export BITDROP_NO_EMAIL=1

# Vite+ bin (https://viteplus.dev)
. "/home/dmertz/.config/vite-plus/env"

# -------------------- Aliases ------------------------------------------------
# Add switches or use substitute executables
alias cd='z'
alias clear-scrollback="printf '\033[3J'"
alias bfg='java -jar /usr/share/bfg-1.15.0.jar'
alias chbash="vim $HOME/.bashrc"
alias cloc='cloc --exclude-list-file=.clocignore'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias g='grep -P --color=always'
alias grep='grep -P --color=auto'
alias load='source ~/.bashrc'
alias mc='mc --nosubshell'
alias public-ip='dig +short myip.opendns.com @resolver1.opendns.com'
alias py='ipython --classic'
alias pytest='uv run pytest -W ignore'
alias shinfo='echo "$SHELL, level $SHLVL, name: $name"'
alias speedtest='speedtest --secure'
alias tree-bin='/usr/bin/tree'
alias v='xdg-open'
alias view='$HOME/bin/view'
alias venv='. .venv/bin/activate; export PYTHONPATH=$(pwd)'
alias weather='clear && curl -s wttr.in/Portland,ME?3nQ'
alias y=yazi

# Interactive DB connections
alias adacat='catalist-rds-ada'
alias postcat='catalist-rds-postgres'
alias redshift='ssh ubuntu@52.39.136.106'

# SSH shortcuts
BOT_LOCAL="192.168.50.2"
alias ada-prod='ssh ubuntu@instance.ada.seiu.org'
alias ada-test='ssh ubuntu@instance.test.ada.dsa.seiu.org'
alias ada-staging='ssh ubuntu@instance.staging.ada.dsa.seiu.org'
alias dsa-runner='ssh ubuntu@ec2-52-26-78-240.us-west-2.compute.amazonaws.com'
alias dsa-wiki='ssh ubuntu@35.85.102.203'
alias bitdrop='ssh ubuntu@44.228.185.80'
alias bot-ui='ssh ec2-user@44.239.233.71'
alias bot-infer="ssh bossbot@$BOT_LOCAL"
alias bot-dmertz="ssh dmertz@$BOT_LOCAL"
alias gitea="ssh ubuntu@35.166.221.187"

# -------------------- General functions/commands -----------------------------
# Often we wish to exit nix shell --offline or other nested shell. 
# Avoid accidentally exiting entire terminal if we are at top level
exit() {
if [[ $SHLVL != 1 ]]; then
    echo "Exiting shell (level $SHLVL; name: $name)"
    builtin exit 2> /dev/null
else
    read -p "Exit the terminal? (yes/no) " yn
    case $yn in 
        y | Y | yes | Yes | YES) builtin exit 2> /dev/null;;
        *) echo "Remaining in shell (level $SHLVL)";;
    esac
fi
}
header() { 
  clear; toilet -f future --filter border " $1 "; echo; sleep 3; 
}
jwtp() {
    jq -R 'gsub("-";"+") | gsub("_";"/") | split(".") | .[1] | @base64d | fromjson' $1
}
jwth() {
    jq -R 'gsub("-";"+") | gsub("_";"/") | split(".") | .[0] | @base64d | fromjson' $1
}

# -------------------- SEIU functions/commands --------------------------------
catalist-rds-ada() {
    local psql
    _USER=${ADACAT_USER:-ada}
    _PORT=${ADACAT_PORT:-5432}
    _HOST=${ADA_HOST:-app-ada-db-test.c7efsggzq3du.us-west-2.rds.amazonaws.com}
    _DB=${ADACAT_DATABASE:-ada}
    _PW=${ADACAT_PASSWORD:-$(pass "ada:$_HOST")}
    _OPT='--search_path=catalist_periodic_install'
    pgcli='uvx --with pgcli pgcli'
    PGOPTIONS=$_OPT PGPASSWORD=$_PW ${pgcli} -h $_HOST -p $_PORT -d $_DB -U $_USER $@
}
catalist-rds-postgres() {
    local psql
    _USER=${ADACAT_USER:-postgres}
    _PORT=${ADACAT_PORT:-5432}
    _HOST=${ADACAT_HOST:-app-ada-db-test.c7efsggzq3du.us-west-2.rds.amazonaws.com}
    _DB=${ADACAT_DATABASE:-ada}
    _PW=${ADACAT_PASSWORD:-$(pass "postgres:$_HOST")}
    _OPT='--search_path=catalist_periodic_install'
    pgcli='uvx --with pgcli pgcli'
    PGOPTIONS=$_OPT PGPASSWORD=$_PW ${pgcli} -h $_HOST -p $_PORT -d $_DB -U $_USER $@
}
ada-env() {
    source $HOME/.bashrc
    cd $HOME/SEIU/ada-unified
    uv sync
    source .venv/bin/activate
    set -a; source .env; set +a
    export PYTHONPATH="$PYTHONPATH:$PWD/server"
    export PATH=$(ruby -e "print ARGV[0].split(':').uniq.join(':')" $PATH)
    export PYTHONPATH=$(ruby -e "print ARGV[0].split(':').uniq.join(':')" $PYTHONPATH)
    mkdir -p /tmp/ada
    mkdir -p /tmp/ada-events
    mkdir -p /tmp/local
    export ADA_PSEUDO_S3="/tmp/ada"
    export ADA_EVENTS_PSEUDO_S3="/tmp/ada-events"
    export ADA_PERSISTENT="/tmp/local"
    export ADA_HOME="$HOME/SEIU/ada-unified/server"
}
cleaning() {
    deactivate 2>/dev/null # Might be in another venv
    source $HOME/.bashrc
    cd $HOME/git/cleaning-data
    uv sync
    source .venv/bin/activate
    export PYTHONPATH=$(ruby -e "print ARGV[0].split(':').uniq.join(':')" $PYTHONPATH)
    nix develop
}

# Show [nix] tag in prompt when inside a nix develop shell named nix-shell-env
__nix_tag() { [[ "${name:-}" == *nix* ]] && echo '[nix] '; }

# Bash-git-prompt
if [ -f "$HOME/.bash-git-prompt/gitprompt.sh" ]; then
    GIT_PROMPT_ONLY_IN_REPO=1
    GIT_PROMPT_END="\[\e[0m\e[1;37m\]\n%\[\e[0m\] "
    _gp_title='\[\e]2; \w (\u)\a\]'
    _gp_venv='${VIRTUAL_ENV_PROMPT:+\[\e[1;33m\](${VIRTUAL_ENV_PROMPT})\[\e[0m\] }'
    _gp_nix='\[\e[1;36m\]$(__nix_tag)\[\e[0m\]'
    _gp_hist='\!-\[\e[2;38m\]\W\[\e[0m\]'
    GIT_PROMPT_START="$_gp_title$_gp_venv$_gp_nix$_gp_hist"
    unset _gp_title _gp_venv _gp_nix _gp_hist
    VIRTUAL_ENV_DISABLE_PROMPT=1
    source $HOME/.bash-git-prompt/gitprompt.sh
fi

# Bash-git-completion
source ~/bin/git-completion.bash

# Some tool looks for SSL certs
export SSL_CERT_DIR=/etc/ssl/certs

# FZF, and indirectly vim that uses plugin to choose files with it
fzf_batstyle="--preview 'bat --style numbers,changes --color=always {} | head -500'"
fzf_prevwin='--preview-window=down,40%,wrap,border-rounded'
export FZF_DEFAULT_OPTS="${fzv_batstyle} ${fzf_prevwin}"
export FZF_DEFAULT_COMMAND='ag -l --hidden -g ""'

# Glow for markdown preview
[ -s "$HOME/.config/glow.sh" ] && source "$HOME/.config/glow.sh"

# Initialize zoxide
eval "$(zoxide init bash)"

# Prompt always starts on new line
get_column() {
  exec < /dev/tty
  local oldstty=$(stty -g)
  stty raw -echo min 0
  echo -en "\033[6n" > /dev/tty
  local pos
  IFS=';' read -r -d R -a pos
  stty $oldstty
  echo "$((${pos[1]} - 1))"
}
__configure_prompt() { if [ "$(get_column)" != 0 ]; then echo; fi }
PROMPT_COMMAND="__configure_prompt;$PROMPT_COMMAND"
export PROMPT_COMMAND=$(ruby -e "print ARGV[0].split(';').uniq.join(';')" \
    $PROMPT_COMMAND)

# Qwen Code PATH
export PATH='/home/dmertz/.local/bin':$PATH

# Marimo shell completions
eval "$(_MARIMO_COMPLETE=bash_source marimo)"

# -------------------- History settings ---------------------------------------
# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# -------------------- Preconfigured stuff (prune as desired) ------------------
# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi
color_prompt=yes

# -------------------------- Final tooling for shell --------------------------
# FZF (especially ctrl-R being usable)
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# -------------------- Remove duplicate path entries --------------------------
# The Ruby version is much more concise, but leave the longer awk as comment
# in case someone wants to use this on a system without Ruby installed.
export PATH=$(ruby -e "print ARGV[0].split(':').uniq.join(':')" $PATH)
export PYTHONPATH=$(ruby -e "print ARGV[0].split(':').uniq.join(':')" $PYTHONPATH)
# export PATH=$(echo -n $PATH | awk -v RS=: \
#     '!($0 in a) {a[$0]; printf("%s%s", length(a) > 1 ? ":" : "", $0)}')
# export PYTHONPATH=$(echo -n $PYTHONPATH | awk -v RS=: \
#     '!($0 in a) {a[$0]; printf("%s%s", length(a) > 1 ? ":" : "", $0)}')

