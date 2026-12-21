export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ ! -s $NVM_DIR/nvm.sh ]]; then
  run git clone --depth 1 --branch v0.40.3 https://github.com/nvm-sh/nvm.git "$NVM_DIR"
fi
if "$dry"; then
  echo 'Load nvm in Bash and Zsh'
  run nvm install --lts
  return
fi
(
  set +u
  source "$NVM_DIR/nvm.sh" --no-use
  nvm install --lts
  nvm alias default 'lts/*'
  npm --version
)
for profile in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if ! grep -Fq 'nvm.sh' "$profile" 2>/dev/null; then
    printf '\nexport NVM_DIR=%q\n[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"\n' "$NVM_DIR" >> "$profile"
  fi
done
