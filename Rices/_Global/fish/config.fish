source ~/.config/fish/colors.fish

set -g fish_greeting ""
fastfetch

function fish_prompt
    set_color $terminalcolor
    echo -n ' 󰣇 '
    echo -n (prompt_pwd)
    echo -n ' ❯ '
    set_color normal
end
