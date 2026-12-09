#!/usr/bin/env bash
# update.sh: brings this KFMod254 folder up to the newest build on GitHub (yoyobatty/KFMod254), on Linux.
# Only the files that differ are downloaded; nothing else is touched. Needs bash, curl and coreutils (sha1sum, stat).
#
#   bash update.sh            update now
#   bash update.sh --check    only say what would change
#
# How it works: the build's file list (KFMod254/kfupdate.list) gives every file's git hash. The script hashes the local
# files the same way (it remembers size + date + hash in System/KFUpdate.sh.state, so unchanged files are not read
# again), downloads each file whose hash differs, checks the download's hash and only then puts it in place.
# A .bat or .ini file you edited yourself is kept: the new one is saved beside it as <name>.new.
# Files that are not part of the build (your own maps, your settings, logs) are never touched or deleted.

main() {
    local repo='yoyobatty/KFMod254' branch='main' api='https://api.github.com' raw='https://raw.githubusercontent.com' check=0
    while [ $# -gt 0 ]; do
        case "$1" in
            --check|-Check) check=1 ;;
            --repo) repo="$2"; shift ;;
            --api) api="$2"; shift ;;
            --raw) raw="$2"; shift ;;
            *) echo "unknown option: $1 (use --check)"; return 2 ;;
        esac
        shift
    done
    for c in curl sha1sum stat; do
        command -v "$c" >/dev/null || { echo "update.sh needs $c: install it first."; return 1; }
    done
    local root
    root="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
    local state_file="$root/System/KFUpdate.sh.state"
    echo "KFMod254 updater ($repo)"
    [ -e "$root/../System/UT2004.ini" ] || [ -e "$root/../System/UT2004.exe" ] || [ -e "$root/../System/ut2004-bin" ] \
        || ls "$root/../System/ut2004-bin"* >/dev/null 2>&1 \
        || echo "Note: no UT2004 System folder next to this one. This folder should sit in your UT2004 folder."

    # the newest build's commit (its files are fetched by that id, so a build pushed meanwhile can't mix in)
    local ref
    ref="$(curl -fsSL -H 'User-Agent: KFMod254-updater' "$api/repos/$repo/commits/$branch" 2>/dev/null \
        | grep -o '"sha": *"[0-9a-f]\{40\}"' | head -n 1 | grep -o '[0-9a-f]\{40\}')"
    [ -n "$ref" ] || ref="$branch"
    local list
    if ! list="$(curl -fsSL "$raw/$repo/$ref/KFMod254/kfupdate.list")"; then
        echo "Could not reach GitHub (the build's file list)."
        return 1
    fi
    local title
    title="$(printf '%s\n' "$list" | sed -n 's/^# //p' | head -n 1)"
    echo "Newest build: $title"

    # the hashes this script left last time: path -> sha size mtime kept
    declare -A st_sha st_size st_time st_kept
    if [ -f "$state_file" ]; then
        while IFS=$'\t' read -r s z t k p; do
            [ -n "$p" ] || continue
            st_sha["$p"]="$s"; st_size["$p"]="$z"; st_time["$p"]="$t"; st_kept["$p"]="$k"
        done < "$state_file"
    fi

    local todo=() todo_sha=() todo_edit=() todo_local=() total=0
    local sha size path f lsha z t ext edited
    while IFS=$'\t' read -r sha size path; do
        case "$sha" in '#'*|'') continue ;; esac
        f="$root/$path"
        lsha=''
        if [ -f "$f" ]; then
            z="$(stat -c %s -- "$f")"; t="$(stat -c %Y -- "$f")"
            if [ "${st_size[$path]}" = "$z" ] && [ "${st_time[$path]}" = "$t" ] && [ -n "${st_sha[$path]}" ]; then
                lsha="${st_sha[$path]}"
            else
                lsha="$(blob_sha "$f")"
            fi
        fi
        if [ "$lsha" = "$sha" ]; then
            st_sha["$path"]="$sha"; st_size["$path"]="$z"; st_time["$path"]="$t"; st_kept["$path"]='-'
            continue
        fi
        # a hand-edited file already kept against this very build (its new one saved as .new then): leave it
        if [ -n "$lsha" ] && [ "${st_kept[$path]}" = "$sha" ] && [ "${st_sha[$path]}" = "$lsha" ]; then
            continue
        fi
        edited=0
        ext="${path##*.}"; ext="${ext,,}"
        if [ -n "$lsha" ] && [ -n "${st_sha[$path]}" ] && { [ "${st_sha[$path]}" != "$lsha" ] \
            || { [ -n "${st_kept[$path]}" ] && [ "${st_kept[$path]}" != '-' ]; }; } \
            && { [ "$ext" = bat ] || [ "$ext" = ini ]; }; then
            edited=1
        fi
        todo+=("$path"); todo_sha+=("$sha"); todo_edit+=("$edited"); todo_local+=("$lsha")
        total=$((total + size))
    done <<< "$list"

    if [ ${#todo[@]} -eq 0 ]; then
        [ "$check" = 1 ] || save_state
        echo "Up to date."
        return 0
    fi
    echo "${#todo[@]} file(s) to download, $(( (total + 524288) / 1048576 )) MB:"
    local i how
    for i in "${!todo[@]}"; do
        if [ -z "${todo_local[$i]}" ]; then how='new'
        elif [ "${todo_edit[$i]}" = 1 ]; then how='you edited it: the new one goes to .new'
        else how='changed'; fi
        echo "  ${todo[$i]}  ($how)"
    done
    [ "$check" = 1 ] && return 0

    local failed=0 url tmp dest
    for i in "${!todo[@]}"; do
        path="${todo[$i]}"; f="$root/$path"
        mkdir -p -- "$(dirname -- "$f")"
        tmp="$f.download"
        url="$raw/$repo/$ref/$(urlencode "KFMod254/$path")"
        if curl -fsSL -o "$tmp" "$url" && [ "$(blob_sha "$tmp")" = "${todo_sha[$i]}" ]; then
            if [ "${todo_edit[$i]}" = 1 ]; then
                mv -f -- "$tmp" "$f.new"
                # (the player's file stays; remembered as kept against this build)
                st_sha["$path"]="${todo_local[$i]}"; st_size["$path"]="$(stat -c %s -- "$f")"
                st_time["$path"]="$(stat -c %Y -- "$f")"; st_kept["$path"]="${todo_sha[$i]}"
            else
                mv -f -- "$tmp" "$f"
                case "$f" in *.sh) chmod +x -- "$f" ;; esac
                st_sha["$path"]="${todo_sha[$i]}"; st_size["$path"]="$(stat -c %s -- "$f")"
                st_time["$path"]="$(stat -c %Y -- "$f")"; st_kept["$path"]='-'
            fi
        else
            rm -f -- "$tmp"
            echo "  FAILED $path"
            failed=$((failed + 1))
        fi
    done
    save_state
    if [ "$failed" -gt 0 ]; then
        echo "$failed file(s) failed. Check your connection, close the game, then run the update again."
        return 1
    fi
    echo "Updated to: $title"
    echo "What's new is at the top of Readme.txt."
}

# git's file hash: SHA-1 of "blob <size>\0" + the bytes
blob_sha() {
    { printf 'blob %s\0' "$(stat -c %s -- "$1")"; cat -- "$1"; } | sha1sum | cut -c1-40
}

urlencode() {
    local s="$1" out='' c i
    for (( i = 0; i < ${#s}; i++ )); do
        c="${s:i:1}"
        case "$c" in
            [A-Za-z0-9/._~-]) out+="$c" ;;
            *) out+="$(printf '%%%02X' "'$c")" ;;
        esac
    done
    printf '%s' "$out"
}

save_state() {
    local p
    for p in "${!st_sha[@]}"; do
        printf '%s\t%s\t%s\t%s\t%s\n' "${st_sha[$p]}" "${st_size[$p]}" "${st_time[$p]}" "${st_kept[$p]:--}" "$p"
    done | sort > "$state_file"
}

# (all of the script is read before it runs: an update that replaces this file can't trip the running copy)
main "$@"; exit $?
