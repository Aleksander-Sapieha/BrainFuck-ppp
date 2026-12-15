#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -f "$tmp/program.bfppp" "$tmp/io.bfppp" "$tmp/build/bfppp" "$tmp/src/stdlib/test-module.bfpp" "$tmp/stage/bin/bfppp" "$tmp/stage/lib/brainfuck-ppp/io.bfppp" "$tmp/stage/lib/brainfuck-ppp/terminal.bfppp" "$tmp/stage/lib/brainfuck-ppp/test-module.bfppp"; rmdir "$tmp/build" "$tmp/src/stdlib" "$tmp/src" "$tmp/stage/bin" "$tmp/stage/lib/brainfuck-ppp" "$tmp/stage/lib" "$tmp/stage" "$tmp" 2>/dev/null || true' EXIT
mkdir -p "$tmp/build" "$tmp/src/stdlib"

check() {
    expected=$1
    binary=$2
    actual=$(cd "$tmp" && "$binary" "$tmp/program.bfppp")
    if [ "$actual" != "$expected" ]; then
        printf 'Expected "%s", got "%s"\n' "$expected" "$actual" >&2
        exit 1
    fi
}

for module in io io.bfppp stdlib/io stdlib/io.bfppp; do
    printf '!%s\n?printStr{bundled}\n' "$module" > "$tmp/program.bfppp"
    check bundled "$root/build/bfppp"
done

printf '%%printStr{text}("local")\n' > "$tmp/io.bfppp"
printf '!io.bfppp\n?printStr{ignored}\n' > "$tmp/program.bfppp"
check local "$root/build/bfppp"
rm "$tmp/io.bfppp"

install -m 755 "$root/build/bfppp" "$tmp/build/bfppp"
printf '%%test{}("build-tree")\n' > "$tmp/src/stdlib/test-module.bfpp"
printf '!stdlib/test-module\n?test{}\n' > "$tmp/program.bfppp"
check build-tree "$tmp/build/bfppp"

make -s -C "$root" install DESTDIR="$tmp" PREFIX=/stage
printf '%%test{}("installed")\n' > "$tmp/stage/lib/brainfuck-ppp/test-module.bfppp"
for module in test-module stdlib/test-module.bfppp; do
    printf '!%s\n?test{}\n' "$module" > "$tmp/program.bfppp"
    check installed "$tmp/stage/bin/bfppp"
done
