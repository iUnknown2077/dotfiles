# Add user-local binaries to PATH
fish_add_path -g $HOME/.local/bin

# Export environment variables
set -gx GOBIN $HOME/.local/bin
set -gx CARGO_INSTALL_ROOT $HOME/.local
set -q EDITOR; or set -gx EDITOR nvim
set -q VISUAL; or set -gx VISUAL nvim
set -gx MANPAGER "nvim +Man!"

if status is-interactive
    # Disable welcome message
    set -g fish_greeting

    # Greetings on terminal open
    if command -q cowsay; and command -q lolcat; and test -f ~/.config/fish/scripts/greeting.fish
        source ~/.config/fish/scripts/greeting.fish
    end

    # Cross-shell prompt
    command -q starship; and starship init fish | source

    # Smarter cd command
    command -q zoxide; and zoxide init fish --cmd cd | source

    # Cat clone with syntax highlighting and git information
    command -q bat; and alias cat="bat -pp"

    # Recursively search the current directory for lines matching a pattern
    command -q rg; and alias grep="rg --color=auto"

    # Use fd as fzf's default file source
    if command -q fd
        set -gx FZF_DEFAULT_COMMAND "fd --hidden --follow --exclude .git"
        set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
        set -gx FZF_ALT_C_COMMAND "fd --type d --hidden --follow --exclude .git"
    end

    # Command-line fuzzy finder
    command -q fzf; and fzf --fish | source

    # Modern replacement for ls
    if command -q eza
        set -l eza_opts --color=auto --group-directories-first --icons=auto
        alias ls="eza -lh $eza_opts"
        alias lsa="eza -lha $eza_opts"
        alias lt="eza -lT -L=2 --git $eza_opts"
        alias lta="eza -lTa -L=2 --git $eza_opts"
    end

    # Change the working directory
    abbr -a .. "cd .."
    abbr -a ... "cd ../.."
    abbr -a .... "cd ../../.."

    # System information tool
    abbr -a ff fastfetch

    # The stupid content tracker
    abbr -a ga "git add"
    abbr -a gaa "git add --all"
    abbr -a gs "git status -sb"
    abbr -a gd "git diff"
    abbr -a gds "git diff --staged"
    abbr -a gcl "git clone"
    abbr -a gcm --set-cursor 'git commit -m "%"'
    abbr -a gpl "git pull"
    abbr -a gps "git push"
end
