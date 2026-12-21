#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for file in install.sh scripts/*.sh; do bash -n "$file"; done
export HOME
HOME=$(mktemp -d)
trap 'rm -rf -- "$HOME"' EXIT
plan=$(bash install.sh --dry-run)
[[ $plan == *"nvm install --lts"* && $plan != *docker* ]]
[[ $plan == *"Super+V"* && $plan == *google-chrome-stable* ]]
plan=$(bash install.sh --dry-run all)
[[ $plan == *docker-compose-v2* && $plan == *ms-python.python* ]]
[[ ! -e $HOME/.gitconfig ]]
if bash install.sh --dry-run invalid; then exit 1; fi
echo original > "$HOME/.bashrc"
bash install.sh dotfiles
echo custom >> "$HOME/.zshrc"
bash install.sh dotfiles
grep -qx original "$HOME/.bashrc"
grep -qx custom "$HOME/.zshrc"
cmp dotfiles/.gitconfig "$HOME/.gitconfig"
