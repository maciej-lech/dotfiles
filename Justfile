# Symlink every package into its target; stow links each folder as a whole unless it
# contains .stow-no-folding, then its subfolders are handled the same way
stow:
    #!/usr/bin/env bash
    set -euo pipefail
    shopt -s nullglob dotglob
    declare -A target=([home]="$HOME" [config]="$HOME/.config" [local]="$HOME/.local")
    prepare() {
        local d t
        for d in "$1"/*/; do
            d=${d%/}
            t="$2/${d##*/}"
            [[ ${d##*/} == .git ]] && continue
            if [[ -e $d/.stow-no-folding ]]; then
                [[ -L $t ]] && { echo "error: $t must be a real folder, remove the link and rerun" >&2; exit 1; }
                mkdir -p "$t"
                prepare "$d" "$t"
            elif [[ -d $t && ! -L $t ]]; then
                echo "error: $t is a real folder, move it aside and rerun" >&2
                exit 1
            fi
        done
    }
    for pkg in home config local; do
        mkdir -p "${target[$pkg]}"
        prepare "$pkg" "${target[$pkg]}"
        stow --ignore='\.stow-no-folding' --target="${target[$pkg]}" "$pkg"
    done
