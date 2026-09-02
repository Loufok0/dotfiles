PWD="$(pwd)"
DATE="$(date +%Y%m%d%H%M%S)"

mkdir -p ~/.config/

rm -r ~/zshrc.d 2>/dev/null
ln -s "$PWD/zshrc.d" ~/zshrc.d

rm -r ~/shell 2>/dev/null
ln -s "$PWD/shell" ~/shell

if [ -f ~/.zshrc ]; then
	cp ~/.zshrc "$PWD/backups/.zshrc.bak.$DATE"
	mv --no-clobber ~/.zshrc "$PWD/.zshrc" 2>/dev/null
	rm ~/.zshrc
fi
ln -s "$PWD/.zshrc" ~/.zshrc

mkdir -p ~/.config/nvim/
if [ -f ~/.config/nvim/init.lua ]; then
	cp ~/.config/nvim/init.lua "$PWD/backups/.vimrc.bak.$DATE"
	mv --no-clobber ~/.config/nvim/init.lua "$PWD/nvim/init.lua" 2>/dev/null
	rm ~/.config/nvim/init.lua
fi
ln -s "$PWD/nvim/init.lua" ~/.config/nvim/init.lua


ls -la "$PWD/shell"
ls -la "$HOME/shell"
readlink "$HOME/shell"

