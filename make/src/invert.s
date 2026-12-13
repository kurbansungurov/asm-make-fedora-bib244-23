.intel_syntax noprefix
.text
.globl invert_ascii
.type invert_ascii, @function
# System V AMD64: RDI — адрес массива, RSI — число байтов.
invert_ascii:
    test rsi, rsi
    jz .Ldone
.Lnext:
    mov al, [rdi]
    or al, 0x20                 # Для проверки переводим копию в нижний регистр.
    cmp al, 'a'
    jb .Lskip
    cmp al, 'z'
    ja .Lskip
    xor BYTE PTR [rdi], 0x20    # Переключаем регистр буквы в самом массиве.
.Lskip:
    inc rdi
    dec rsi
    jnz .Lnext
.Ldone:
    ret
.size invert_ascii, .-invert_ascii
.section .note.GNU-stack,"",@progbits
