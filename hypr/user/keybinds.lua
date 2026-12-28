--- Keybinds ---

-- Apps
hl.bind("SUPER + ALT + RETURN", hl.dsp.exec_cmd("kitty", { float = true, center = true, size = { 900, 600 } })) -- Terminal: floating, centered, fixed size
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("kitty -1 fish -c yazi")) -- TUI, File manager
hl.unbind("SUPER + E")
hl.bind("SUPER + E", hl.dsp.exec_cmd("~/.config/quickshell/ii/scripts/filemanager/launch.sh")) -- GUI, File manager
hl.unbind("SUPER + W")
hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox")) -- Browser
hl.unbind("SUPER + C")
hl.bind("SUPER + C", hl.dsp.exec_cmd("kitty -1 fish -c nvim")) -- Code editor
hl.unbind("SUPER + X")
hl.bind("SUPER + X", hl.dsp.exec_cmd("obsidian")) -- Text editor
hl.unbind("CTRL + SHIFT + ESCAPE")
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("kitty -1 fish -c btop")) -- Task manager
