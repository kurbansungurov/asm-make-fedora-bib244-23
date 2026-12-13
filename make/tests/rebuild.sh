#!/bin/sh
# Запуск из каталога make. Меняется только временная копия.
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -R src Makefile "$tmp"
cd "$tmp"
make
dir=bin/trace-0
stat -c '%n %s %y' "$dir"/*.o
make -q
cp -p "$dir/invert.o" saved.o
cp -p "$dir/main.o" main.before
sleep 1
printf '\nconst char rebuild_marker[] = "incremental build";\n' >> src/main.c
make
stat -c '%n %s %y' "$dir"/*.o
cmp saved.o "$dir/invert.o"
test "$(stat -c %y saved.o)" = "$(stat -c %y "$dir/invert.o")"
if cmp -s main.before "$dir/main.o"; then exit 1; fi
make -q
echo 'PASS: main.o changed, invert.o preserved'
