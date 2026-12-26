#!/usr/bin/env bash

set -e

# Colors
BLUE='\e[1;34m'
GREEN='\e[0;32m'
NC='\033[0m'

# Themes
modus () {
  # terminal
  if [ -d /home/"$USER"/.dotfiles/.config/ghostty ]; then
    sed -i 's@theme*.*@theme\ =\ Modus Vivendi@g' /home/"$USER"/.dotfiles/.config/ghostty/config
  elif [ -d /home/"$USER"/.dotfiles/.config/wezterm ]; then
    sed -i 's/color_scheme\ =\ "*.*/color_scheme\ =\ "Modus-Vivendi",/g' /home/"$USER"/.dotfiles/.config/wezterm/wezterm.lua 
  else
    echo "Terminal not updated"
  fi
	# editors
	if [ -d /home/"$USER"/.dotfiles/.config/nvim ]; then
    sed -i 's@colorscheme\ *.*@colorscheme modus")@g' /home/"$USER"/.dotfiles/.config/nvim/lua/core/interface.lua
	elif [ -d /home/"$USER"/.dotfiles/.config/emacs ]; then
    sed -i "s/load-theme\ '*.*/load-theme 'modus-vivendi\ :no-confirm)/g" /home/"$USER"/.dotfiles/.config/emacs/init.el
	else
		echo "Editor not updated"
	fi
  # WMs
	sed -i 's@themes/*.*@themes/modus.conf@g' /home/"$USER"/.dotfiles/.config/mango/config.conf
  mmsg dispatch reload_config
}

onedark () {
  # terminal
  if [ -d /home/"$USER"/.dotfiles/.config/ghostty ]; then
    sed -i 's@theme*.*@theme\ =\ One Half Dark@g' /home/"$USER"/.dotfiles/.config/ghostty/config
  elif [ -d /home/"$USER"/.dotfiles/.config/wezterm ]; then
    sed -i 's/color_scheme\ =\ "*.*/color_scheme\ =\ "OneHalfDark",/g' /home/"$USER"/.dotfiles/.config/wezterm/wezterm.lua 
  else
    echo "Terminal not updated"
  fi
  # editors
  if [ -d /home/"$USER"/.dotfiles/.config/nvim ]; then
    sed -i 's@colorscheme\ *.*@colorscheme onedark")@g' /home/"$USER"/.dotfiles/.config/nvim/lua/core/interface.lua
  elif [ -d /home/"$USER"/.dotfiles/.config/emacs ]; then
    sed -i "s/load-theme\ '*.*/load-theme 'doom-one\ :no-confirm)/g" /home/"$USER"/.dotfiles/.config/emacs/init.el
  else
    echo "Editor not updated"
  fi
  # WMs
  sed -i 's@themes/*.*@themes/onedark.conf@g' /home/"$USER"/.dotfiles/.config/mango/config.conf
  mmsg dispatch reload_config
}

spacegray () {
	# terminal
  if [ -d /home/"$USER"/.dotfiles/.config/ghostty ]; then
    sed -i 's@theme*.*@theme\ =\ Spacegray@g' /home/"$USER"/.dotfiles/.config/ghostty/config
  elif [ -d /home/"$USER"/.dotfiles/.config/wezterm ]; then
    sed -i 's/color_scheme\ =\ "*.*/color_scheme\ =\ "SpaceGray",/g' /home/"$USER"/.dotfiles/.config/wezterm/wezterm.lua 
  else
    echo "Terminal not updated"
  fi
	# editors
	if [ -d /home/"$USER"/.dotfiles/.config/nvim ]; then
    sed -i 's@colorscheme\ *.*@colorscheme nordic")@g' /home/"$USER"/.dotfiles/.config/nvim/lua/core/interface.lua
	elif [ -d /home/"$USER"/.dotfiles/.config/emacs ]; then
    sed -i "s/load-theme\ '*.*/load-theme 'doom-spacegrey\ :no-confirm)/g" /home/"$USER"/.dotfiles/.config/emacs/init.el
	else
		echo "Editor not updated"
	fi
  # WMs
	sed -i 's@themes/*.*@themes/spacegray.conf@g' /home/"$USER"/.dotfiles/.config/mango/config.conf
  mmsg dispatch reload_config
}

tokyonight () {
  # terminal
  if [ -d /home/"$USER"/.dotfiles/.config/ghostty ]; then
    sed -i 's@theme*.*@theme\ =\ TokyoNight@g' /home/"$USER"/.dotfiles/.config/ghostty/config
  elif [ -d /home/"$USER"/.dotfiles/.config/wezterm ]; then
    sed -i 's/color_scheme\ =\ "*.*/color_scheme\ =\ "Tokyo Night",/g' /home/"$USER"/.dotfiles/.config/wezterm/wezterm.lua 
  else
    echo "Terminal not updated"
  fi
	# editors
	if [ -d /home/"$USER"/.dotfiles/.config/nvim ]; then
    sed -i 's@colorscheme\ *.*@colorscheme tokyonight")@g' /home/"$USER"/.dotfiles/.config/nvim/lua/core/interface.lua
	elif [ -d /home/"$USER"/.dotfiles/.config/emacs ]; then
    sed -i "s/load-theme\ '*.*/load-theme 'doom-tokyo-night\ :no-confirm)/g" /home/"$USER"/.dotfiles/.config/emacs/init.el
	else
		echo "Editor not updated"
	fi
  # WMs
	sed -i 's@themes/*.*@themes/tokyonight.conf@g' /home/"$USER"/.dotfiles/.config/mango/config.conf
  mmsg dispatch reload_config
}


# Output
echo -e "${BLUE}
▗▄▄▄▖▗▖ ▗▖▗▄▄▄▖▗▖  ▗▖▗▄▄▄▖     ▗▄▄▖▗▖ ▗▖▗▄▄▄▖▗▄▄▄▖▗▄▄▖▗▖ ▗▖▗▄▄▄▖▗▄▄▖ 
  █  ▐▌ ▐▌▐▌   ▐▛▚▞▜▌▐▌       ▐▌   ▐▌ ▐▌  █    █ ▐▌   ▐▌ ▐▌▐▌   ▐▌ ▐▌
  █  ▐▛▀▜▌▐▛▀▀▘▐▌  ▐▌▐▛▀▀▘     ▝▀▚▖▐▌ ▐▌  █    █ ▐▌   ▐▛▀▜▌▐▛▀▀▘▐▛▀▚▖
  █  ▐▌ ▐▌▐▙▄▄▖▐▌  ▐▌▐▙▄▄▖    ▗▄▄▞▘▐▙█▟▌▗▄█▄▖  █ ▝▚▄▄▖▐▌ ▐▌▐▙▄▄▖▐▌ ▐▌
${NC}
"

while true; do
  options=("Modus" "One Dark" "Spacegray" "Tokyo Night" "Quit")

  echo -e "${GREEN}Select an option:${NC} "
  select opt in "${options[@]}"; do
    case $REPLY in
      1) modus; exit 1 ;;
      2) onedark; exit 1 ;;
      3) spacegray; exit 1 ;;
      4) tokyonight; exit 1 ;;
      5) exit 1 ;;
      *) echo "Invalid option $REPLY" >&2
    esac
  done
done
