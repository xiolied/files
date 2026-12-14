if status is-interactive
    set -U fish_greeting ""

fish_add_path ~/.config/scripts

# aliases
alias ls='eza -lh --group-directories-first --icons=auto'
alias lsa='ls -a'
alias lt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'

# functions
function pacinstall
    set -l pkgs (
        pacman -Slq | fzf --multi \
            --with-shell='sh -c' \
            --prompt="Install > " \
            --preview='
                if pacman -Qq {1} >/dev/null 2>&1; then
                    printf "\033[1;32m[INSTALLED]\033[0m\n\n"
                fi
                pacman -Si --color=always {1}
            ' \
            --preview-window='right:60%:wrap:border-sharp' \
            --bind='ctrl-/:toggle-preview' \
            --bind='ctrl-d:preview-half-page-down,ctrl-u:preview-half-page-up'
    )

    if test (count $pkgs) -gt 0
        sudo pacman -S --needed $pkgs
    end
end


# function fish_prompt
#     echo -n (set_color --bold normal)"in "(set_color --bold green)(prompt_pwd)(set_color normal)" \$ "
# end

zoxide init fish | source
starship init fish | source
end


