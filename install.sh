#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
dry=false
modules=()
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=true ;;
    -h|--help) echo 'bash install.sh [--dry-run] [development node python docker copyq chrome dotfiles vscode | all]'; exit ;;
    all) modules+=(development node python docker copyq chrome dotfiles vscode) ;;
    development|node|python|docker|copyq|chrome|dotfiles|vscode) modules+=("$arg") ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done
if (( ! ${#modules[@]} )); then modules=(development node copyq chrome); fi

run() {
  if "$dry"; then printf '%q ' "$@"; printf '\n'
  else "$@"
  fi
}

packages=()
for module in development node python docker copyq chrome dotfiles vscode; do
  [[ " ${modules[*]} " == *" $module "* ]] || continue
  case "$module" in
    node) packages+=(git curl ca-certificates); setup_node=true ;;
    chrome) packages+=(curl ca-certificates); setup_chrome=true ;;
    copyq) packages+=(copyq python3-gi); setup_copyq=true ;;
    dotfiles) apply_dotfiles=true ;;
    vscode) apply_vscode=true ;;
    *) source "scripts/$module.sh" ;;
  esac
done

if ! "$dry"; then
  if (( EUID == 0 )) || ! grep -qx 'ID=ubuntu' /etc/os-release; then
    echo 'Run as a regular user on Ubuntu.' >&2
    exit 1
  fi
  if [[ ${setup_chrome:-} && $(dpkg --print-architecture) != amd64 ]]; then
    echo 'Chrome requires amd64. Select modules without chrome.' >&2
    exit 1
  fi
  if [[ ${apply_vscode:-} ]] && ! command -v code >/dev/null; then
    echo 'Install VS Code and add code to PATH first.' >&2
    exit 1
  fi
fi
is_installed() {
  [[ $(dpkg-query -W -f='${db:Status-Status}' "$1" 2>/dev/null) == installed ]]
}

if ! "$dry"; then
  missing=()
  for package in "${packages[@]}"; do
    if ! is_installed "$package"; then missing+=("$package"); fi
  done
  packages=("${missing[@]}")
  if [[ ${setup_chrome:-} ]] && is_installed google-chrome-stable; then
    unset setup_chrome
  fi
  if (( ${#packages[@]} )) || [[ ${setup_chrome:-} ]]; then
    if ! sudo -v; then
      echo 'Installing missing system packages requires sudo. Run ./install.sh as your regular user in an interactive terminal.' >&2
      exit 1
    fi
  fi
fi

if (( ${#packages[@]} )); then
  run sudo apt-get update
  run sudo apt-get install -y --no-remove "${packages[@]}"
fi
if [[ ${apply_dotfiles:-} ]]; then source scripts/dotfiles.sh; fi
if [[ ${setup_node:-} ]]; then source scripts/node.sh; fi
if [[ ${setup_chrome:-} ]]; then source scripts/chrome.sh; fi
if [[ ${setup_copyq:-} ]]; then source scripts/copyq.sh; fi
if [[ ${apply_vscode:-} ]]; then
  while read -r extension || [[ $extension ]]; do
    [[ $extension && $extension != '#'* ]] || continue
    run code --install-extension "$extension"
  done < vscode/extensions.txt
fi
