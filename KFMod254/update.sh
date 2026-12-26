#!/usr/bin/env bash
# update.sh: installs or updates KFMod254 from GitHub (yoyobatty/KFMod254), on Linux.
# Only the files that differ are downloaded; nothing else is touched. Needs bash, curl, awk and coreutils (sha1sum, stat).
#
#   bash update.sh            update now
#   bash update.sh --check    only say what would change
#   bash update.sh --dev      the newest test build instead (a plain update puts you back on the normal one)
#
# Put it in your KFMod254 folder, or in your UT2004 folder (KFMod254 gets made there).
# How it works: the build's file list (KFMod254/kfupdate.list) gives every file's git hash. The script hashes the local
# files the same way (it remembers size + date + hash in System/KFUpdate.sh.state, so unchanged files are not read
# again), downloads each file whose hash differs, checks the download's hash and only then puts it in place.
# A .bat or .ini file you edited yourself is kept: the new one is saved beside it as <name>.new. On the first run in an
# older install (no state yet) the script can't tell an edited .bat or .ini from an older build's one: it puts the new
# one in place and keeps yours as <name>.old.
# Files that are not part of the build (your own maps, your settings, logs) are never deleted.
# Settings: the game makes KFMod254.ini and KFMod254User.ini from default.ini and defuser.ini only once, on the first
# start. So each run carries what the build's default.ini / defuser.ini need into them (in System, and in
# ~/.ut2004/KFMod254/System or ~/.ut2004/System if the game keeps them there): a missing "+" line (a package, a path)
# is added, a "-" line removed, a missing setting added, and a setting the build changed is changed too unless you had
# changed it yourself. Everything else in them stays as you have it (the file before is kept as <name>.old).

main() {
    local repo='yoyobatty/KFMod254' branch='main' api='https://api.github.com' raw='https://raw.githubusercontent.com' check=0
    while [ $# -gt 0 ]; do
        case "$1" in
            --check|-Check) check=1 ;;
            --dev|-Dev) branch=dev ;;
            --repo) repo="$2"; shift ;;
            --api) api="$2"; shift ;;
            --raw) raw="$2"; shift ;;
            *) echo "unknown option: $1 (use --check or --dev)"; return 2 ;;
        esac
        shift
    done
    for c in curl sha1sum stat awk; do
        command -v "$c" >/dev/null || { echo "update.sh needs $c: install it first."; return 1; }
    done
    local here root
    here="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
    root="$here"
    echo "KFMod254 updater ($repo)"
    # (in the UT2004 folder itself: KFMod254 goes beside its System folder)
    if [ "$(basename "$here")" != KFMod254 ] && is_ut "$here"; then
        root="$here/KFMod254"
        echo "KFMod254 folder: $root"
        [ "$check" = 1 ] || mkdir -p -- "$root" || { echo "Could not make $root."; return 1; }
    fi
    is_ut "$root/.." || echo "Note: no UT2004 System folder next to this one. This folder should sit in your UT2004 folder."
    local state_file="$root/System/KFUpdate.sh.state"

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
    if [ "$branch" = dev ]; then
        echo "Newest test build: $title (bash update.sh puts you back on the normal one)"
    else
        echo "Newest build: $title"
    fi

    # the hashes this script left last time: path -> sha size mtime kept
    declare -A st_sha st_size st_time st_kept
    if [ -f "$state_file" ]; then
        while IFS=$'\t' read -r s z t k p; do
            [ -n "$p" ] || continue
            st_sha["$p"]="$s"; st_size["$p"]="$z"; st_time["$p"]="$t"; st_kept["$p"]="$k"
        done < "$state_file"
    fi

    local todo=() todo_sha=() todo_edit=() todo_local=() total=0
    local sha size path f lsha z t ext edited hand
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
        # .bat and .ini files are the ones people change by hand; the updater's own files are always replaced
        hand=0
        ext="${path##*.}"; ext="${ext,,}"
        case "$path" in
            kfupdate.ps1|'Update KFMod254.bat'|'Update KFMod254 Dev.bat'|update.sh) ;;
            *) { [ "$ext" = bat ] || [ "$ext" = ini ]; } && hand=1 ;;
        esac
        # 1: hand-edited (it differs from what this updater put there last time): the new one goes to .new
        # 2: an older install's file this updater never saw (maybe edited): replaced, the player's kept as .old
        edited=0
        if [ "$hand" = 1 ] && [ -n "$lsha" ]; then
            if [ -z "${st_sha[$path]}" ]; then
                edited=2
            elif [ "${st_sha[$path]}" != "$lsha" ] || { [ -n "${st_kept[$path]}" ] && [ "${st_kept[$path]}" != '-' ]; }; then
                edited=1
            fi
        fi
        todo+=("$path"); todo_sha+=("$sha"); todo_edit+=("$edited"); todo_local+=("$lsha")
        total=$((total + size))
    done <<< "$list"

    if [ ${#todo[@]} -eq 0 ]; then
        echo "Files: all up to date."
    else
        echo "${#todo[@]} file(s) to download, $(( (total + 524288) / 1048576 )) MB:"
        local i how
        for i in "${!todo[@]}"; do
            if [ -z "${todo_local[$i]}" ]; then how='new'
            elif [ "${todo_edit[$i]}" = 1 ]; then how='you edited it: the new one goes to .new'
            elif [ "${todo_edit[$i]}" = 2 ]; then how='changed: yours is kept as .old'
            else how='changed'; fi
            echo "  ${todo[$i]}  ($how)"
        done
    fi
    [ "$check" = 1 ] && return 0

    # the settings templates as they were before this update (the player's inis were made from these or older ones)
    local tmpd
    tmpd="$(mktemp -d)" || return 1
    [ -f "$root/System/default.ini" ] && cp -- "$root/System/default.ini" "$tmpd/default.ini"
    [ -f "$root/System/defuser.ini" ] && cp -- "$root/System/defuser.ini" "$tmpd/defuser.ini"

    local failed=0 url tmp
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
                [ "${todo_edit[$i]}" = 2 ] && cp -f -- "$f" "$f.old"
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
    mkdir -p -- "$root/System"
    save_state

    # the settings the build's templates need, carried into the player's own inis
    local tpl name ini changes
    for tpl in default defuser; do
        [ -f "$root/System/$tpl.ini" ] || continue
        [ -n "${st_sha[System/$tpl.ini]}" ] || continue
        { [ -n "${st_kept[System/$tpl.ini]}" ] && [ "${st_kept[System/$tpl.ini]}" != '-' ]; } && continue
        if [ "$tpl" = default ]; then name=KFMod254.ini; else name=KFMod254User.ini; fi
        for ini in "$root/System/$name" "$HOME/.ut2004/KFMod254/System/$name" "$HOME/.ut2004/System/$name"; do
            [ -f "$ini" ] || continue
            if ! changes="$(merge_ini "$ini" "$root/System/$tpl.ini" "$tmpd/$tpl.ini")"; then
                echo "  Could not update $ini"
                failed=$((failed + 1))
                continue
            fi
            if [ -n "$changes" ]; then
                echo "Settings: $(printf '%s\n' "$changes" | wc -l) line(s) brought up to date in $ini (the file before is $name.old):"
                printf '%s\n' "$changes" | sed 's/^/  /'
            fi
        done
    done
    rm -rf -- "$tmpd"

    if [ "$failed" -gt 0 ]; then
        echo "$failed file(s) failed. Check your connection, close the game, then run the update again."
        return 1
    fi
    if [ ${#todo[@]} -gt 0 ]; then
        echo "Updated to: $title"
        echo "What's new is at the top of Readme.txt."
    else
        echo "Up to date."
    fi
    if [ "$root" != "$here" ]; then
        echo
        echo "KFMod254 is in $root. Next time, update with: bash \"$root/update.sh\" (this copy can go)."
    fi
}

# a UT2004 folder: one with the game's System folder in it
is_ut() {
    [ -e "$1/System/UT2004.ini" ] || [ -e "$1/System/UT2004.exe" ] || [ -e "$1/System/ut2004-bin" ] \
        || ls "$1/System/ut2004-bin"* >/dev/null 2>&1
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

# merge_ini PLAYER NEW_TEMPLATE OLD_TEMPLATE: carries the template's lines into the player's ini (see the top) and
# prints what changed; the same rules as kfupdate.ps1's Merge-Ini.
merge_ini() {
    local player="$1" new="$2" old="$3" out
    [ -f "$old" ] || old=''
    out="$(LC_ALL=C awk -v NEWF="$new" -v OLDF="$old" -v PLF="$player" -v OUTF="$player.merged" '
        function trim(s) { sub(/^[ \t\r]+/, "", s); sub(/[ \t\r]+$/, "", s); return s }
        function head(t) { return (t ~ /^\[.*\]$/) ? substr(t, 2, length(t) - 2) : "" }
        # the section: H = its header line, E = the line after its last entry (H = 0: not there)
        function find(sec,   i, t) {
            H = 0; E = 0
            for (i = 1; i <= n; i++) {
                t = trim(L[i])
                if (head(t) != "") { if (H) break; if (tolower(head(t)) == sec) { H = i; E = i + 1 } }
                else if (H && t != "") E = i + 1
            }
        }
        function ins(pos, line,   i) { for (i = n; i >= pos; i--) L[i + 1] = L[i]; L[pos] = line; n++ }
        function del(pos,   i) { for (i = pos; i < n; i++) L[i] = L[i + 1]; delete L[n]; n-- }
        function app(sec, line) { if (n && trim(L[n]) != "") L[++n] = ""; L[++n] = "[" SN[sec] "]"; L[++n] = line }
        BEGIN {
            n = 0; crlf = 0
            while ((getline l < PLF) > 0) { if (l ~ /\r$/) { crlf = 1; sub(/\r$/, "", l) } L[++n] = l }
            ns = 0; sec = ""
            while ((getline l < NEWF) > 0) {
                t = trim(l)
                if (head(t) != "") { sec = tolower(head(t)); if (!(sec in SN)) { SN[sec] = head(t); SO[++ns] = sec }; continue }
                if (sec == "" || t == "" || substr(t, 1, 1) == ";") continue
                op = ""; c = substr(t, 1, 1)
                if (c == "+" || c == "-") { op = c; t = substr(t, 2) }
                eq = index(t, "="); if (eq < 2) continue
                m = ++EC[sec]; EO[sec, m] = op; EK[sec, m] = trim(substr(t, 1, eq - 1)); EV[sec, m] = trim(substr(t, eq + 1))
            }
            sec = ""
            if (OLDF != "") while ((getline l < OLDF) > 0) {
                t = trim(l)
                if (head(t) != "") { sec = tolower(head(t)); continue }
                c = substr(t, 1, 1)
                if (sec == "" || t == "" || c == ";" || c == "+" || c == "-") continue
                eq = index(t, "="); if (eq < 2) continue
                k = tolower(trim(substr(t, 1, eq - 1)))
                if (!((sec, k) in OV)) OV[sec, k] = trim(substr(t, eq + 1))
            }
            did = 0
            for (s = 1; s <= ns; s++) {
                sec = SO[s]
                # the list lines ("+" / "-"): the last one for each value counts
                nn = 0; split("", NOP); split("", NORD); split("", NK); split("", NV)
                for (m = 1; m <= EC[sec]; m++) {
                    if (EO[sec, m] == "") continue
                    key = tolower(EK[sec, m] "=" EV[sec, m])
                    if (!(key in NOP)) { NORD[++nn] = key; NK[key] = EK[sec, m]; NV[key] = EV[sec, m] }
                    NOP[key] = EO[sec, m]
                }
                for (j = 1; j <= nn; j++) {
                    key = NORD[j]; find(sec); at = 0; last = 0
                    if (H) for (i = H + 1; i < E; i++) {
                        t = trim(L[i]); eq = index(t, "=")
                        if (eq < 2 || tolower(trim(substr(t, 1, eq - 1))) != tolower(NK[key])) continue
                        last = i
                        if (tolower(trim(substr(t, eq + 1))) == tolower(NV[key])) at = i
                    }
                    line = NK[key] "=" NV[key]
                    if (NOP[key] == "-" && at) { del(at); print "[" SN[sec] "] removed " line; did++ }
                    else if (NOP[key] == "+" && !at) {
                        if (!H) app(sec, line); else if (last) ins(last + 1, line); else ins(E, line)
                        print "[" SN[sec] "] added " line; did++
                    }
                }
                # the plain settings
                for (m = 1; m <= EC[sec]; m++) {
                    if (EO[sec, m] != "") continue
                    find(sec); at = 0
                    if (H) for (i = H + 1; i < E; i++) {
                        t = trim(L[i]); eq = index(t, "=")
                        if (eq >= 2 && tolower(trim(substr(t, 1, eq - 1))) == tolower(EK[sec, m])) { at = i; break }
                    }
                    line = EK[sec, m] "=" EV[sec, m]
                    if (!at) {
                        if (!H) app(sec, line); else ins(E, line)
                        print "[" SN[sec] "] added " line; did++
                        continue
                    }
                    # a setting the build changed: changed here too, unless the player had changed it from the old default
                    k = tolower(EK[sec, m])
                    if (!((sec, k) in OV) || tolower(OV[sec, k]) == tolower(EV[sec, m])) continue
                    t = trim(L[at]); cur = trim(substr(t, index(t, "=") + 1))
                    if (tolower(cur) == tolower(OV[sec, k])) { L[at] = line; print "[" SN[sec] "] " EK[sec, m] ": " cur " -> " EV[sec, m]; did++ }
                }
            }
            if (did) { for (i = 1; i <= n; i++) printf "%s%s", L[i], (crlf ? "\r\n" : "\n") > OUTF; close(OUTF) }
        }')" || { rm -f -- "$player.merged"; return 1; }
    if [ -n "$out" ]; then
        cp -f -- "$player" "$player.old" && mv -f -- "$player.merged" "$player" || return 1
        printf '%s\n' "$out"
    fi
    return 0
}

# (all of the script is read before it runs: an update that replaces this file can't trip the running copy)
main "$@"; exit $?
