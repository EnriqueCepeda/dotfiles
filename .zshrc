# Path to oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export UPDATE_ZSH_DAYS=7
COMPLETION_WAITING_DOTS="true"

#THEME
ZSH_THEME="spaceship"

#PLUGINS
plugins=(gitignore git z virtualenv ubuntu sudo python 
	zsh-syntax-highlighting vscode alias-finder command-not-found 
	zsh-autosuggestions colored-man-pages web-search tmux timer)

export ZSH_ALIAS_FINDER_AUTOMATIC=true
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
source $ZSH/oh-my-zsh.sh

# ALIASES
alias zshconfig="nvim ~/.zshrc"
alias open="xdg-open"

# PERSONAL ENVIRONMENT VARIABLES
source ~/.env.zsh

# PRIVATE KEYS
source ~/.keys.zsh

# FUNCTIONS
# gwtcd <branch>: cd to the worktree that has the branch, else check it out here
gwtcd() {
  local dir
  dir=$(git worktree list --porcelain | awk -v b="refs/heads/$1" \
    '/^worktree /{w=substr($0,10)} $1=="branch" && $2==b{print w}')
  if [ -n "$dir" ]; then cd "$dir"; else git checkout "$1"; fi
}
