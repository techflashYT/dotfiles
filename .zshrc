# other env vars
export PATH="$PATH:/opt/devkitpro/devkitPPC/bin:/opt/devkitpro/portlibs/ppc/bin/:$HOME/bin/:$HOME/bin/cross-arm/arm-unknown-linux-gnueabi/bin:$HOME/bin/cross-ppc/powerpc-unknown-linux-gnu/bin:$HOME/.local/bin"

if [ $(tty) = "/dev/tty1" ]; then
	exec startx &> ~/.xsession-errors
fi

export LESSHISTFILE="-"

# devkitpro env
if [ -f /etc/profile.d/devkit-env.sh ]; then
	source /etc/profile.d/devkit-env.sh
fi

export EDITOR=nvim


LS_COLORS='rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:'
alias ls='ls --color=auto'
setopt HIST_IGNORE_SPACE

# The following lines were added by compinstall

zstyle ':completion:*' completer _expand _complete _ignored _correct _approximate
zstyle ':completion:*' expand prefix suffix
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' list-suffixes true
zstyle ':completion:*' matcher-list '' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=** r:|=** l:|=*'
zstyle ':completion:*' menu select=1
zstyle ':completion:*' preserve-prefix '//[^/]##/'
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' squeeze-slashes true
zstyle :compinstall filename '/home/techflash/.zshrc'

autoload -Uz compinit
compinit -d ~/.cache/zsh/zcompdump-$ZSH_VERSION
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.config/zsh/history
HISTSIZE=100000
SAVEHIST=100000
setopt autocd beep extendedglob nomatch notify
bindkey -e
# End of lines configured by zsh-newuser-install


# Configure characters so that it handles them correctly
bindkey -v
bindkey '^R' history-incremental-search-backward
bindkey "^A"      beginning-of-line
bindkey "^[[H"    beginning-of-line
bindkey "^[[1~"   beginning-of-line
bindkey "^[[7~"   beginning-of-line
bindkey "^E"      end-of-line
bindkey "^[[F"    end-of-line
bindkey "^[[4~"   end-of-line
bindkey "^[[8~"   end-of-line
bindkey "^[[3~"   delete-char
bindkey "^[[1;5D" backward-word
bindkey "^[b"     backward-word
bindkey "^[[1;5C" forward-word
bindkey "^[f"     forward-word
bindkey "^F"     forward-char
bindkey "^[[5;5~" beep
bindkey "^[[6;5~" beep
bindkey "^[[3;5~" delete-word
bindkey "^[[3^" delete-word



TERM_PROC=$(ps -o 'cmd=' -p $(ps -o 'ppid=' -p $$))
bckspc1() {
	bindkey "^H"      backward-delete-word
	bindkey "^?"      backward-delete-char
}

bckspc2() {
	bindkey "^?"      backward-delete-word
	bindkey "^H"      backward-delete-char
}
if [[ $TERM_PROC == *cool-retro-term* ]]; then
	export TF_TERM_DISCOVERY="cool-retro-term"
	bckspc2
elif [[ $TERM_PROC  == *gnome* ]]; then
	export TF_TERM_DISCOVERY="gnome-terminal"
	bckspc1
elif [[ $TERM_PROC == *konsole* ]]; then
	export TF_TERM_DISCOVERY="konsole"
	bckspc1
elif [[ $TERM_PROC == *rxvt* ]]; then
	bckspc1
else
	bckspc1
fi



source /usr/lib/spaceship-prompt/spaceship.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Set the initial terminal height
TERM_HEIGHT=$(tput lines)

# Function to move the cursor to the bottom of the screen
move_cursor_to_bottom() {
    tput cup $TERM_HEIGHT 0
}
# Function to update the terminal height
update_terminal_height() {
    TERM_HEIGHT=$(tput lines)
}

# Function to be executed before each prompt
precmd() {
    move_cursor_to_bottom
}

# Function to be executed before each command
preexec() {
    update_terminal_height
    move_cursor_to_bottom
}
                                                                                                                                                    
# Initial call to set up the terminal height
update_terminal_height

eval "$(zoxide init zsh)"
alias cd=z
transfer() {
sudo bash <<EOF
    set -eo pipefail
    source_size="\$(blockdev --getsize64 "$1" 2>/dev/null || stat --printf="%s" "$1")"
      dd if="$1" ibs=1M status=none \
    | pv -s "\$source_size" 2>"$(tty)" \
    | dd of="$2" obs=1M oflag=direct status=none
EOF
}

