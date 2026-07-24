#!/usr/bin/env bash

# mantoc - show manual pages toc
#
# Usage: mantoc [-s] [-j] [mansect] page

# TODO: manコマンドの終了コードをチェック
# TODO: -s と -j を同時に指定するとサブセクションがインデントされない
# TODO: -s と -j と同時に指定するとサブセクションのジャンプに失敗する

exec_man() {
    local pattern=$1
    shift
    LESS_TERMCAP_md=$'\e[01;31m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_se=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[01;44;33m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    PAGER="less -p '$pattern'" \
    command exec man "$@"
}

show_toc() {
    local manfile="$1"
    local subsect="$2"
    if [[ "$subsect" = 0 ]]; then
        zgrep -i '^\.sh ' "$manfile" | sed -E -e 's/^\.sh +//i' -e 's/["\\]//g'
    else
        zgrep -i '^\.s[hs] ' "$manfile" | sed -E -e 's/^\.sh +//i' -e 's/^\.ss +/    /i' -e 's/["\\]//g'
    fi
}

opt_jump=0
opt_subsect=0
while getopts js opt; do
    case $opt in
        j)
            opt_jump=1;;
        s)
            opt_subsect=1;;
        ?)
            echo 'mantoc [-j] [-s] [mansect] page'
            exit 2
            ;;
    esac
done

shift $(( $OPTIND - 1 ))
if [ $# -lt 1 ]; then
    echo 'mantoc [-j] [-s] [mansect] page'
    exit 2
fi

arg_mansect=
arg_page=
if [ $# -gt 1 ]; then
    arg_mansect=$1
    arg_page=$2
else
    arg_page=$1
fi

manfile=$(man -w $arg_mansect $arg_page 2>/dev/null)
if [ ! -f "$manfile" ]; then
    echo "No manual entry for $arg_page"
    exit 1
fi

if [[ "$opt_jump" = 0 ]]; then
    show_toc "$manfile" "$opt_subsect"
else
    declare -A toc
    while read -r -a words; do
        num=${words[0]}
        rest="${words[*]:1}"
        toc[$num]="$rest"
        printf '%4d %s\n' $num "$rest"
    done < <(show_toc "$manfile" "$opt_subsect" | cat -n)
    read -p 'Number: ' input < /dev/tty
    pattern="^${toc[$input]}"
    exec_man "$pattern" "$arg_mansect" "$arg_page"
fi
