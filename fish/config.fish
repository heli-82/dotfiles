fish_add_path $HOME/.local/bin

alias clr "clear"
alias zl "zellij"
alias nv "nvim"
alias clr "clear"
alias pacman "sudo pacman"
alias ca "cargo add"
alias cb "cargo build"
alias cr "cargo run"
alias scoof "spoofdpi"
alias vv "python -m venv .venv"
alias va "venv_activate"
alias cia "ciadpi -f 1 --md5sig --disoob 3+s"

set -gx EDITOR nvim

function greeting
	echo -e "Good morning, \e[;33msunshine\e[m!"
end

function venv_activate
	source .venv/bin/activate.fish
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end
zoxide init fish | source
starship init fish | source
