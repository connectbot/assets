# Shared typography for the original Play graphics and localized campaigns.
export LANG=C.UTF-8
font='Essential PragmataPro'

require_font() {
    if [[ ,$(fc-match -f '%{family}' "$1"), != *,"$1",* ]]; then
        echo "Install $1 to render the Play artwork." >&2
        exit 1
    fi
}

require_font "$font"

headline_font() {
    local face
    case "$1" in
        ja) face='Noto Sans CJK JP' ;;
        ko) face='Noto Sans CJK KR' ;;
        zh_CN) face='Noto Sans CJK SC' ;;
        zh_TW) face='Noto Sans CJK TC' ;;
        ar) face='Noto Sans Arabic' ;;
        he) face='Noto Sans Hebrew' ;;
        hi) face='Noto Sans Devanagari' ;;
        th) face='Noto Sans Thai' ;;
        *) face=$font ;;
    esac
    require_font "$face" || return 1
    printf '%s' "$face"
}
