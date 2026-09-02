#########################
#        .ZSHRC         #
#########################

# Keys

bindkey -e
bindkey "^[[3~" delete-char
bindkey "^e" end-of-line
bindkey "^a" beginning-of-line


# Options

unsetopt menu_complete
setopt append_history
setopt prompt_subst
setopt auto_menu
setopt always_to_end
setopt complete_in_word
setopt hist_ignore_dups
setopt inc_append_history


# Plugins

setopt NULL_GLOB GLOB_DOTS
if [ $(uname) = "Linux" ]; then
	export UNAME="$(grep "^NAME=" /etc/os-release | cut -d'"' -f2)"
else
	export UNAME="Darwin"
fi


for file in $HOME/zshrc.d/*; do
	source $file
done

for file in $HOME/shell/*; do
	source $file
done
unset UNAME
unsetopt NULL_GLOB GLOB_DOTS

#Launch!

rm -rf "$HOME/.local/state/nvim/swap"
source <(fzf --zsh)
eval "$(starship init zsh)"
eval "$(zoxide init --cmd cd zsh)"
fastfetch -l ~/logos/flower1
