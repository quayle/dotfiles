# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

fpath+=~/.zsh/completions

bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/rafal/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

autoload -Uz promptinit
promptinit
prompt fade blue

# Display current branch in RPROMPT
function current_branch {
    is_git_dir=`git rev-parse --is-inside-work-tree`
    if [[ "x$is_git_dir" = "xtrue" ]]; then
      : # This is a valid git repository (but the current working
        # directory may not be the top level.
        # Check the output of the git rev-parse command if you care)

        if test -n "$(git rev-list -n1 --all)"; then
            echo '(' `git rev-parse --abbrev-ref HEAD` ')'
        else
            echo "(empty git repo)"
        fi
    else
      : # this is not a git repository
    fi
} 

RPROMPT='$(current_branch)'

# Useful keybindings
bindkey '^r' history-incremental-search-backward
bindkey '^R' history-incremental-pattern-search-backward
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word
bindkey \^K kill-line
bindkey \^U backward-kill-line

# Disable /etc/hosts completion, as it has no use for me and slows down zsh
zstyle ':completion:*' hosts off

# ZSH tab completion of git commands is very slow. How can I turn it off
# http://superuser.com/questions/458906/ddg#459057
__git_files () {
    _wanted files expl 'local files' _files
}

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

alias vimdiff="vim -d"

if command -v kubectl > /dev/null 2>&1
then
    source <(kubectl completion zsh)
    export MINIKUBE_IN_STYLE=false
fi

eval "$(direnv hook zsh)"

alias youtube-mp3='youtube-dl --extract-audio --audio-format mp3'
