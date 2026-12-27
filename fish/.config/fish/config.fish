# PATH (fish_add_path skips duplicates)
fish_add_path -g ~/.local/bin

# Default editor
set -gx EDITOR nvim
set -gx VISUAL nvim

# nvim as man pager
set -gx MANPAGER 'nvim +Man!'

if status is-interactive
    set -g fish_greeting

    set -g fish_key_bindings fish_vi_key_bindings

    set -g fish_cursor_default block
    set -g fish_cursor_insert block
    set -g fish_cursor_replace_one block
    set -g fish_cursor_replace block
    set -g fish_cursor_visual block
    set -g fish_cursor_external block

    # Fuzzy reverse search (Ctrl-R, Ctrl-T, Alt-C)
    fzf --fish | source

    # Aliases
    alias grep 'grep --color=auto'
    alias diff 'diff --color=auto'
    alias vi nvim
    alias mkdir 'mkdir -p'
    alias lockdots 'chmod -R a-w "$HOME/.dotfiles"'
    alias unlockdots 'chmod -R u+w "$HOME/.dotfiles"'
    alias syncmusic 'rsync -avP ~/Music/hermitpurple/ hermitpurple:~/selfhost/music/'
end

# Prompt: host is in dir to
function fish_prompt
    echo -n (set_color magenta)(prompt_hostname) \
        (set_color yellow)'is in' \
        (set_color green)(prompt_pwd -d 0) \
        (set_color yellow)'to '
    set_color normal
end

function fish_user_key_bindings
    bind -M insert ctrl-y accept-autosuggestion
    bind -M insert ctrl-p up-or-search
    bind -M insert ctrl-n down-or-search
end

function fish_mode_prompt
    switch $fish_bind_mode
        case default
            set_color red
            echo -n '(N)'
        case insert
            set_color green
            echo -n '(I)'
        case replace_one replace
            set_color cyan
            echo -n '(I)' 
        case visual
            set_color magenta
            echo -n '(V)'
    end
    set_color normal
end
