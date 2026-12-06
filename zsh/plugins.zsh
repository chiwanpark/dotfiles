ZSH_PLUGIN_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zsh/plugins"
zsh_plugins=(
    romkatv/powerlevel10k:powerlevel10k.zsh-theme
    zdharma-continuum/fast-syntax-highlighting:fast-syntax-highlighting.plugin.zsh
)

zsh-plugins-install() {
    local plugin repo dir
    for plugin in $zsh_plugins; do
        repo=${plugin%%:*}
        dir="$ZSH_PLUGIN_HOME/${repo:t}"
        if [[ ! -d $dir ]]; then
            git clone --quiet --depth=1 "https://github.com/$repo.git" "$dir" || return
        fi
    done
    "$ZSH_PLUGIN_HOME/powerlevel10k/gitstatus/install"
}

zsh-plugins-update() {
    local plugin
    for plugin in $zsh_plugins; do
        git -C "$ZSH_PLUGIN_HOME/${${plugin%%:*}:t}" pull --quiet --ff-only || return
    done
    zsh-plugins-install
}
