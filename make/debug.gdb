set pagination off
break invert_ascii
run 32 < tests/example.txt
set $buf = $rdi
info registers rdi rsi
x/10cb $buf
finish
x/10cb $buf
continue
