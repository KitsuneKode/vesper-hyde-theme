set shell := ["bash", "-euo", "pipefail", "-c"]

cwd := justfile_directory()
theme := "Vesper"

validate:
    "{{cwd}}/scripts/validate-theme.sh"

simulate-install:
    "{{cwd}}/scripts/simulate-install.sh"

list-wallpapers:
    @for image in "{{cwd}}/Configs/.config/hyde/themes/{{theme}}/wallpapers/"*; do \
        identify -format '%f\t%wx%h\n' "$image"; \
    done

install: validate
    @if command -v Hyde >/dev/null 2>&1; then \
        env FORCE_THEME_UPDATE=true Hyde theme import "{{theme}}" "{{cwd}}"; \
    elif command -v hydectl >/dev/null 2>&1; then \
        env FULL_THEME_UPDATE=true hydectl theme import --name "{{theme}}" --url "{{cwd}}"; \
    elif [[ -x "$HOME/HyDE/Scripts/themepatcher.sh" ]]; then \
        "$HOME/HyDE/Scripts/themepatcher.sh" "{{theme}}" "{{cwd}}"; \
    else \
        printf 'No supported HyDE theme importer was found.\n' >&2; \
        exit 1; \
    fi

