# ~/.config/fish/config.fish

# Source ~/.alias if it exists
if test -s ~/.alias
    source ~/.alias
end

# bun
set -x BUN_INSTALL "$HOME/.bun"
set -x PATH $BUN_INSTALL/bin $PATH
set -x ANDROID_HOME /home/destiny/Android/sdk
set -x PATH $PATH $ANDROID_HOME/emulator
set -x PATH $PATH $ANDROID_HOME/tools
set -x PATH $PATH $ANDROID_HOME/tools/bin
set -x PATH $PATH $ANDROID_HOME/platform-tools

# Aliases
alias proj 'cd ~/Documents/projects'
alias mobi 'cd ~/Documents/projects/mobiholder-app'
alias db 'cd ~/Documents/dbs/'
alias pamcan pacman
alias ls 'eza --icons'
alias clear "printf '\033[2J\033[3J\033[1;1H'"
alias q 'qs -c ii'

# Starship prompt init
starship init fish | source

# Load quickshell sequences if they exist
if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt > /dev/tty
end

# Custom fish prompt — bash-like: user@host:~/dir$
function fish_prompt
    set_color normal
    set user_color (set_color green)
    set host_color (set_color cyan)
    set dir_color  (set_color blue)

    printf '%s%s%s@%s%s:%s%s%s$ ' \
        $user_color $USER \
        $host_color (string split . $hostname)[1] \
        $dir_color (prompt_pwd) \
        (set_color normal)
end

# set -x BUN_FORCE_IPV4 true
# set -x NODE_OPTIONS "--dns-result-order=ipv4first"

# pnpm
set -gx PNPM_HOME "/home/destiny/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/destiny/Downloads/cloud/google-cloud-sdk/path.fish.inc' ]; . '/home/destiny/Downloads/cloud/google-cloud-sdk/path.fish.inc'; end

# opencode
fish_add_path /home/destiny/.opencode/bin
