.intel_syntax noprefix
.data
.globl array, result
array:  .long 1, 0xffffffff, 7, 0x80000000, 42
        .long 42, 0x80000000, 7, 0xffffffff, 1
result: .long 0
line:   .ascii "0\n"

.text
.globl _start, pair_step, ready
_start:
    lea r8, [rip + array]
    lea r9, [r8 + 36]           # 9 элементов по 4 байта
    mov ecx, 5
    xor edx, edx
pair_step:
    mov eax, [r8]
    cmp eax, [r9]
    jne store_result
    add r8, 4
    sub r9, 4
    dec ecx
    jnz pair_step
    mov edx, 1
store_result:
    mov [rip + result], edx
ready:
    add dl, '0'
    mov [rip + line], dl
    mov eax, 1                  # write(1, line, 2)
    mov edi, 1
    lea rsi, [rip + line]
    mov edx, 2
    syscall
    mov eax, 60                 # exit(0)
    xor edi, edi
    syscall
.section .note.GNU-stack,"",@progbits
