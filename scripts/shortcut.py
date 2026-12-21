from gi.repository import Gio

media = "org.gnome.settings-daemon.plugins.media-keys"
settings = Gio.Settings.new(media)
shell = Gio.Settings.new("org.gnome.shell.keybindings")
paths = settings.get_strv("custom-keybindings")
path = "/" + media.replace(".", "/") + "/custom-keybindings/copyq/"
shortcut = Gio.Settings.new_with_path(media + ".custom-keybinding", path)

for other in paths:
    item = Gio.Settings.new_with_path(media + ".custom-keybinding", other)
    if other != path and item.get_string("binding").lower() == "<super>v":
        raise SystemExit("Win+V already has a custom binding. Free it in Settings first.")

key = "toggle-message-tray"
bindings = shell.get_strv(key)
shell.set_strv(key, [b for b in bindings if b.lower() != "<super>v"])
shortcut.set_string("name", "CopyQ clipboard history")
shortcut.set_string("command", "copyq toggle")
shortcut.set_string("binding", "<Super>v")
if path not in paths:
    settings.set_strv("custom-keybindings", paths + [path])
Gio.Settings.sync()
