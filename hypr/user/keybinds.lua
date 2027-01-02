--- Keybinds ---

-- Terminal: floating, centered, fixed size
hl.unbind("SUPER + ALT + RETURN")
hl.bind(
	"SUPER + ALT + RETURN",
	hl.dsp.exec_cmd("kitty", { float = true, center = true, size = { "monitor_h*0.5*4/3", "monitor_h*0.5" } })
)
-- TUI, File manager
hl.unbind("SUPER + ALT + E")
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("kitty -1 fish -c yazi"))
-- GUI, File manager
hl.unbind("SUPER + E")
hl.bind("SUPER + E", hl.dsp.global("quickshell:fileManagerOpen"))
-- Browser
hl.unbind("SUPER + W")
hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox"))
-- Code editor
hl.unbind("SUPER + C")
hl.bind("SUPER + C", hl.dsp.exec_cmd("kitty -1 fish -c nvim"))
-- Text editor
hl.unbind("SUPER + X")
hl.bind("SUPER + X", hl.dsp.exec_cmd("obsidian"))
-- Task manager
hl.unbind("CTRL + SHIFT + ESCAPE")
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.global("quickshell:monitorAppToggle"))
