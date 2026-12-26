#!/usr/bin/env bash

set -e

# Colors
BLUE='\e[1;34m'
GREEN='\e[0;32m'
RED='\033[0;31m'
NC='\033[0m'

nos_rebuild () {
  sudo nixos-rebuild switch --flake ~/.nixos-btw#nixos-btw
}

nos_update () {
  sudo nix flake update --flake ~/.nixos-btw
  sudo nixos-rebuild switch --flake ~/.nixos-btw#nixos-btw
}

nos_refresh () {
  trash-empty
  nix-collect-garbage
  nix-store --optimise
  sudo nix flake update --flake ~/.nixos-btw
  sudo nixos-rebuild switch --flake ~/.nixos-btw#nixos-btw
}

nos_edit () {
  nvim ~/.nixos-btw/configuration.nix
}

# Output
echo -e "${BLUE}
    _   ___      ____  _____    ______            __    
   / | / (_)  __/ __ \/ ___/   /_  __/___  ____  / /____
  /  |/ / / |/_/ / / /\__ \     / / / __ \/ __ \/ / ___/
 / /|  / />  </ /_/ /___/ /    / / / /_/ / /_/ / (__  ) 
/_/ |_/_/_/|_|\____//____/    /_/  \____/\____/_/____/  
${NC}
"

echo -e "${RED}Kernel Version:${NC} $(uname -sr)"
echo -e "${RED}NixOS Version:${NC} $(nixos-version)"
echo -e "${RED}Packages Installed:${NC} $(nix-store -q --references /run/current-system/sw | wc -l)"

birth_install=$(stat -c %W /)
current=$(date +%s)
time_progression=$((current - birth_install))
days_difference=$((time_progression / 86400))
echo -e "${RED}Days Installed:${NC} $days_difference"

echo -e ""

while true; do
  options=("Rebuild" "Update" "Refresh" "Edit" "Quit")

  echo -e "${GREEN}Select an option:${NC} "
  select opt in "${options[@]}"; do
    case $REPLY in
      1) nos_rebuild; exit 1 ;;
      2) nos_update; exit 1 ;;
      3) nos_refresh; exit 1 ;;
      4) nos_edit; exit 1 ;;
      5) exit 1 ;;
      *) echo "Invalid option $REPLY" >&2
    esac
  done
done

