; > man 2 write
;
; write(2)                    System Calls Manual                    write(2)
; 
; NAME
;        write - write to a file descriptor
; 
; LIBRARY
;        Standard C library (libc, -lc)
; 
; SYNOPSIS
;        #include <unistd.h>
; 
;        ssize_t write(int fd, const void buf[.count], size_t count);
;

; > man 3 stdout
;
; stdin(3)                  Library Functions Manual                 stdin(3)
; 
; NAME
;        stdin, stdout, stderr - standard I/O streams
; 
; LIBRARY
;        Standard C library (libc, -lc)
; 
; SYNOPSIS
;        #include <stdio.h>
; 
;        extern FILE *stdin;
;        extern FILE *stdout;
;        extern FILE *stderr;
; 
; DESCRIPTION
;        Under  normal  circumstances  every  UNIX  program has three streams
;        opened for it when it starts up, one for input, one for output,  and
;        one  for printing diagnostic or error messages.  These are typically
;        attached to the user's terminal (see tty(4)) but might instead refer
;        to files or other devices, depending  on  what  the  parent  process
;        chose to set up.  (See also the "Redirection" section of sh(1).)
; 
;        The  input  stream  is  referred  to as "standard input"; the output
;        stream is referred to as "standard output"; and the error stream  is
;        referred  to  as  "standard  error".  These terms are abbreviated to
;        form the symbols used to refer to these files, namely stdin, stdout,
;        and stderr.
; 
;        Each of these symbols is a stdio(3) macro of type pointer  to  FILE,
;        and can be used with functions like fprintf(3) or fread(3).
; 
;        Since  FILEs  are  a buffering wrapper around UNIX file descriptors,
;        the same underlying files may also be accessed using  the  raw  UNIX
;        file interface, that is, the functions like read(2) and lseek(2).
; 
;        On program startup, the integer file descriptors associated with the
;        streams  stdin,  stdout,  and  stderr are 0, 1, and 2, respectively.
; 
; 
; 以上より、
; write(1, "Hello, World!\n", 14);
; を送れば良い。
; 
; > man 2 syscall
;
;        Arch/ABI    Instruction           System  Ret  Ret  Error    Notes
;                                          call #  val  val2
;        ───────────────────────────────────────────────────────────────────
;        x86-64      syscall               rax     rax  rdx  -        5
; 
;        Arch/ABI      arg1  arg2  arg3  arg4  arg5  arg6  arg7  Notes
;        ──────────────────────────────────────────────────────────────
;        x86-64        rdi   rsi   rdx   r10   r8    r9    -
; 
; であるから、
; mov rax, 1
; mov rdi, 1
; mov rsi, msg
; mov rdx, 14

section .data
    msg db "Hello, World!", 10 ; 10: 改行コード
    len equ $ - msg ; メッセージの長さ

section .text
    global _start
_start:
    mov rax, 1          ; write システムコール番号
    mov rdi, 1          ; ファイルディスクリプタ (1: stdout)
    mov rsi, msg        ; 書き込むメッセージのアドレス
    mov rdx, len        ; 書き込むバイト数
    syscall             ; システムコールを呼び出す

    mov rax, 60         ; exit システムコール番号
    xor rdi, rdi        ; 戻り値 0
    syscall             ; システムコールを呼び出す
