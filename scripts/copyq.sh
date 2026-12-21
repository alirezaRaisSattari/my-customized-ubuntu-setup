autostart="${XDG_CONFIG_HOME:-$HOME/.config}/autostart"
run mkdir -p "$autostart"
if "$dry"; then
  echo 'Autostart CopyQ and bind Super+V to copyq toggle on GNOME'
  return
fi
if [[ ! -e $autostart/copyq.desktop ]]; then
  printf '%s\n' '[Desktop Entry]' Type=Application Name=CopyQ Exec=copyq > "$autostart/copyq.desktop"
fi
if [[ ${XDG_CURRENT_DESKTOP:-} == *GNOME* && -n ${DBUS_SESSION_BUS_ADDRESS:-} ]]; then
  /usr/bin/python3 scripts/shortcut.py
  copyq </dev/null >/dev/null 2>&1 &
else
  echo 'Run bash install.sh copyq again from your GNOME desktop to set Win+V.'
fi
