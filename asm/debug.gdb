set pagination off
break pair_step
break ready
run
x/10xw &array
info registers r8 r9 ecx edx
continue
info registers r8 r9 ecx edx
disable 1
continue
x/1uw &result
continue
enable 1
run
set {unsigned int}&array = 99
disable 1
continue
x/1uw &result
continue
