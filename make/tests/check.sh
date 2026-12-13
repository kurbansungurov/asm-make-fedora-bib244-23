#!/bin/sh
set -eu
app=$1

check() {
    output=$(printf '%s\n' "$2" | "$app" "$1")
    expected=$(printf 'Input: %s\nOutput: %s' "$2" "$3")
    if [ "$output" != "$expected" ]; then
        printf 'FAIL: input <%s>, output <%s>\n' "$2" "$output"
        exit 1
    fi
}

check 0 '' ''
check 1 'a' 'A'
check 10 'Hello, Az!' 'hELLO, aZ!'
check 32 'ABC 123 xyz!' 'abc 123 XYZ!'
check 32 '@AZ[\]^_`az{~' '@az[\]^_`AZ{~'
check 10 '0123456789' '0123456789'
for size in -1 1 4x 18446744073709551616; do
    if printf 'abc\n' | "$app" "$size" >/dev/null 2>&1; then exit 1; fi
done
if printf '\303\251\n' | "$app" 8 >/dev/null 2>&1; then exit 1; fi
echo 'PASS: empty input, letters, digits, punctuation, invalid arguments'
