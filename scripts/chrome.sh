url=https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
if "$dry"; then
  echo "Install Google Chrome Stable from $url"
elif ! dpkg-query -W -f='${Status}' google-chrome-stable 2>/dev/null | grep -qx 'install ok installed'; then
  (
    tmp=$(mktemp -d)
    trap 'rm -rf -- "$tmp"' EXIT
    curl -fsSL "$url" -o "$tmp/chrome.deb"
    sudo apt-get install -y --no-remove "$tmp/chrome.deb"
  )
fi
