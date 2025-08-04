export LANG=en_US.UTF-8
export ZSH="$HOME/.oh-my-zsh"
export PATH=$HOME/.local/bin:$PATH
export EDITOR=nvim
export LD_LIBRARY_PATH="./fmod/api/core/lib/x86_64:./fmod/api/studio/lib/x86_64"

ZSH_THEME="xiong-chiamiov-plus"

plugins=(git colored-man-pages zsh-cargo-completion)

source $ZSH/oh-my-zsh.sh

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

alias cia="ciadpi -f 1 --md5sig --disoob 3+s"
alias hx="helix"
alias pacman="sudo pacman"
alias clr="clear"
alias ls="lsd"
alias cr="cargo run"
alias nv="nvim"
alias lv="lvim"
#alias cia="ciadpi -f 1 --md5sig --disoob 5+s"
alias пиздец="neofetch"
alias vv="python -m venv .venv"
alias va="source .venv/bin/activate"
alias pipfix="python3 -m ensurepip"
alias tmux="tmux -2"
alias clown="git clone"
alias yt-parallel=".//home/heli/Projects/repos/yt-parallel/yt-parallel.sh"
alias cock="cargo"
alias dementia="sudo awg-quick up wg0"
alias no-dementia="sudo awg-quick down wg0"

source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh

eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"
eval "$(starship init zsh)"

_fzf_compgen_path(){
    fd --hidden --exclude .git . "$1"
}

_fzf_compgen_dir(){
    fd --type=d --hidden --exclude .git . "$1"
}

autoload -U compinit
compinit -d
