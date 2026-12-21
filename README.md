# Ubuntu developer setup

Designed for a fresh Ubuntu 24.04 LTS workstation with sudo and the Ubuntu Universe repository enabled. Download or clone this project, open its directory and run as your normal user.

```bash
git clone https://github.com/alirezaRaisSattari/my-customized-ubuntu-setup.git
cd my-customized-ubuntu-setup
bash install.sh --dry-run
bash install.sh
```

Run from an amd64 Ubuntu GNOME desktop. The default installs development tools, Node.js LTS with npm, CopyQ and Chrome. A preview prints commands without checking package availability. Run ./install.sh as your regular user in a terminal. It requests sudo only for missing system packages, including Chrome. It refreshes APT before installing missing repository packages and approves installs automatically.

## Choose what to install

Explicit module names replace the default selection. Run modules again after editing their lists.

```bash
bash install.sh development node python docker
bash install.sh dotfiles
bash install.sh vscode
bash install.sh --dry-run all
```

| Module | What to expect |
| --- | --- |
| development | Edit packages.txt, one package per line. Includes Git, build tools and Zsh. Your login shell stays unchanged. |
| node | Installs or reuses nvm, installs Node.js LTS with its bundled npm and sets LTS as default. Adds nvm loading to Bash and Zsh startup files. Open a new terminal to run node -v and npm -v. |
| copyq | Starts CopyQ at login. Win+V toggles clipboard history on GNOME, replacing the notification shortcut. Other notification shortcuts stay in place. Wayland may limit clipboard capture. Avoid copying sensitive data into history. |
| chrome | Installs Google Chrome Stable from Google's amd64 Debian package if missing. |
| python | Python 3, pip and venv. Create a project environment with python3 -m venv .venv. |
| docker | Ubuntu's docker.io and Compose v2. Use sudo docker compose version to check it. Skip this module if you already use Docker CE. |
| dotfiles | Copies missing Bash, Zsh and Git configuration files. Ubuntu usually provides .bashrc already, so merge any aliases you want manually. |
| vscode | Requires the code CLI on PATH before installation, including for all. Edit vscode/extensions.txt to choose extensions. |

## Before publishing

This repository is public. Keep credentials, SSH keys and tokens in a separate secure store. Review staged files with git diff --cached. Ignore rules only cover common filenames. Configure your Git identity locally after setup.

## Verify changes

Run `bash tests/smoke.sh` as a regular Ubuntu user. It checks syntax, previews, invalid arguments and repeated dotfile installation in a temporary home directory. GitHub Actions runs the same checks. Test actual package installation in a disposable Ubuntu VM before relying on it for a reinstall.
