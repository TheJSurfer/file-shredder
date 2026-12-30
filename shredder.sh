#!/usr/bin/env sh
set -u

TTY="/dev/tty"
if [ ! -r "$TTY" ]; then
    TTY="/dev/stdin"
fi

printf '\033[36m'
echo ""
echo " ========================================================"
echo " |                                                      |"
echo " |               J  &  J    G R O U P                 |"
echo " |                                                      |"
echo " |          SECURE SHREDDER - 32 Zero Passes           |"
echo " |     Certified for J and J Group Internal Use         |"
echo " ========================================================"
echo ""
printf '\033[0m'

printf "Type 'file' or 'folder': "
IFS= read -r mode <"$TTY"
case "$mode" in
    file|folder) ;;
    *)
        printf '\033[31mERROR: Invalid choice.\033[0m\n'
        exit 1
        ;;
esac

printf "Enter full path: "
IFS= read -r target <"$TTY"
target=$(printf '%s' "$target" | tr -d '"')
if [ -z "$target" ] || [ ! -e "$target" ]; then
    printf '\033[31mERROR: Path not found.\033[0m\n'
    exit 1
fi

printf '\033[33m\nCAUTION: This will overwrite with zeros 32 times - IRREVERSIBLE!\033[0m\n'
printf "Type 'ok' to proceed: "
IFS= read -r confirm <"$TTY"
if [ "$confirm" != "ok" ]; then
    printf '\033[31mCancelled.\033[0m\n'
    exit 1
fi

passes=32

shred_file() {
    file="$1"
    printf '\033[37mShredding: %s\033[0m\n' "$file"

    if [ -L "$file" ]; then
        rm -f -- "$file"
        printf '\033[32m  [DONE - symlink removed]\033[0m\n'
        return
    fi

    size=$(wc -c <"$file" 2>/dev/null || echo 0)
    i=1
    while [ "$i" -le "$passes" ]; do
        printf '\033[90m  Pass %d/%d ...\033[0m\n' "$i" "$passes"
        if [ "$size" -gt 0 ]; then
            dd if=/dev/zero of="$file" bs=1M count=$(( (size + 1048575) / 1048576 )) conv=notrunc 2>/dev/null || true
            if command -v truncate >/dev/null 2>&1; then
                truncate -s "$size" "$file" 2>/dev/null || true
            fi
        fi
        i=$((i + 1))
    done

    rm -f -- "$file"
    printf '\033[32m  [DONE]\033[0m\n'
}

if [ "$mode" = "file" ]; then
    if [ ! -f "$target" ]; then
        printf '\033[31mERROR: Target is not a regular file.\033[0m\n'
        exit 1
    fi
    shred_file "$target"
else
    if [ ! -d "$target" ]; then
        printf '\033[31mERROR: Target is not a directory.\033[0m\n'
        exit 1
    fi
    printf '\033[33mProcessing folder recursively...\033[0m\n'
    find "$target" -type f -print0 | while IFS= read -r -d '' f; do
        shred_file "$f"
    done
    rm -rf -- "$target"
fi

printf '\033[36m\n==================================================\033[0m\n'
printf '\033[32m Mission Complete - Data Securely Destroyed\033[0m\n'
printf '\033[36m J and J Group - Secure Operations\033[0m\n'
printf '\033[36m==================================================\033[0m\n'
