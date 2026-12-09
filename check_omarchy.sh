#!/bin/bash
# Check that all config files are symlinked from the dotfiles repo

BASE=~/.config/
README='/README.md$'

check_symlink_and_exists() {
  local path=$1

  if [[ "$path" =~ $README ]]; then
    return 
  fi

  if ! [ -L "$path" ]; then
    echo "$path is not a symlink"
  fi

  if ! [ -e "$path" ]; then
    echo "$path does not exist"
  fi
}

for c in omarchy/*; do
  if [ "${c#*/}" != "icons" ]; then
    o=${BASE}omarchy/${c#*/}
    check_symlink_and_exists "$o"
  fi
done

for c in hypr/*.lua; do
  o=${BASE}hypr/${c#*/}
  check_symlink_and_exists "$o"
done

# for c in waybar/*; do
#   o=${BASE}waybar/${c#*/}
#   check_symlink_and_exists "$o"
# done

# for c in alacritty/*; do
#   o=${BASE}alacritty/${c#*/}
#   check_symlink_and_exists "$o"
# done

for c in foot/*; do
  o=${BASE}foot/${c#*/}
  check_symlink_and_exists "$o"
done

for c in herdr/*; do
  o=${BASE}herdr/${c#*/}
  check_symlink_and_exists "$o"
done

for c in herdr-app/*.json; do
  o=${BASE}herdr-app/${c#*/}
  check_symlink_and_exists "$o"
done

for c in lazygit/*; do
  o=${BASE}lazygit/${c#*/}
  check_symlink_and_exists "$o"
done

for c in nvim/*.lua; do
  o=${BASE}nvim/${c#*/}
  check_symlink_and_exists "$o"
done
for c in nvim/lua/config/*; do
  o=${BASE}nvim/${c#*/}
  check_symlink_and_exists "$o"
done
for c in nvim/lua/plugins/*; do
  o=${BASE}nvim/${c#*/}
  check_symlink_and_exists "$o"
done

for c in ripgrep/*; do
  o=${BASE}ripgrep/${c#*/}
  check_symlink_and_exists "$o"
done

# for c in solaar/*; do
#   o=${BASE}solaar/${c#*/}
#   check_symlink_and_exists "$o"
# done

# for c in television/*; do
#   o=${BASE}television/${c#*/}
#   check_symlink_and_exists "$o"
# done

for c in tmux/*; do
  if [ "${c#*/}" = "gitmux.conf" ]; then
    o=~/.gitmux.conf
  else
    o=${BASE}tmux/${c#*/}
  fi
  check_symlink_and_exists "$o"
done

for c in voxtype/*; do
  o=${BASE}voxtype/${c#*/}
  check_symlink_and_exists "$o"
done

for c in Code/*; do
  o=${BASE}Code/User/${c#*/}
  check_symlink_and_exists "$o"
done

# gitconfig/config is symlinked to ~/.config/git/config
o=${BASE}git/config
check_symlink_and_exists "$o"

# X/XCompose is symlinked to ~/.XCompose
o=~/.XCompose
check_symlink_and_exists "$o"

# ideavim/ideavimrc is symlinked to ~/.ideavimrc
o=~/.ideavimrc
check_symlink_and_exists "$o"

# bash/inputrc is symlinked to ~/.inputrc
o=~/.inputrc
check_symlink_and_exists "$o"
