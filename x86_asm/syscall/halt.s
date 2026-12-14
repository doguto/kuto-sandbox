section .text
    global _start

_start:
    hlt

    mov rax, 60 ; exit system call
    mov rdi, 0 ; exit code
    syscall

; ╰─ ./halt
; [1]    24568 segmentation fault (core dumped)  ./halt
