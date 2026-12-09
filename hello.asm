; hello.asm — x86_64 Linux, NASM syntax
; assemble:  nasm -f elf64 hello.asm -o hello.o
; link:      ld hello.o -o hello
; run:       ./hello

section .data
    msg     db  "Hello, World!", 10   ; 文字列 + LF
    msglen  equ $ - msg               ; 長さを自動計算

section .text
    global _start

_start:
    ; --- write(1, msg, msglen) ---
    mov     rax, 1          ; syscall番号: sys_write
    mov     rdi, 1          ; fd = stdout (1)
    mov     rsi, msg        ; バッファのアドレス
    mov     rdx, msglen     ; バイト数
    syscall

    ; --- exit(0) ---
    mov     rax, 60         ; syscall番号: sys_exit
    xor     rdi, rdi        ; exit code = 0
    syscall
