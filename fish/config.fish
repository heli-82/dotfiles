fish_add_path $HOME/.local/bin
fish_add_path $HOME/miniconda3/bin
fish_add_path $HOME/go/bin

set fish_greeting

export DEVKITPRO="/opt/devkitpro"
export DEVKITA64="$DEVKITPRO/devkitA64"
export PATH="$PATH:$DEVKITA64/bin"
export PATH="$PATH:$DEVKITPRO/tools/bin/"
export ANDROID_NDK_HOME="/opt/android-ndk"

alias clr clear
alias zl zellij
alias nv nvim
alias clr clear
alias cls clear
alias hx helix
alias fih fish
#alias pacman "doas pacman"
alias ca "cargo add"
alias cb "cargo build"
alias cr "cargo run"
alias ls "lsd"
alias scoof "spoofdpi"
alias vv "python -m venv .venv"
alias va venv_activate
alias dementia "sudo awg-quick up wg0"
alias no-dementia "sudo awg-quick down wg0"
alias cia "ciadpi -f 1 --md5sig --disoob 3+s"

set -gx EDITOR helix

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
