for name in .bashrc .zshrc .gitconfig; do
  target="$HOME/$name"
  if [[ -e $target || -L $target ]]; then
    echo "Keeping $target"
  else
    run cp -n "dotfiles/$name" "$target"
  fi
done
