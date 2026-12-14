# Linux の System Call の一覧と ABI を出力する
# sudo apt install -y auditd

# Linux の System Call の一覧
ausyscall --dump

# write System Call のマニュアルを表示する
# 2 は man のセクション番号で、 System Call はセクション 2 に分類されている
man 2 write

# Linux の System Call のマニュアルを表示する
# ABI の基本的な規約を確認することができる
man 2 syscall

# Linux の標準出力のマニュアルを表示する
# write の fd 引数に渡すべき値 (標準出力の fd は 1) を確認することができる
man 3 stdout


# アセンブル

# 64bit Linux のアセンブルコードをアセンブルする
nasm -f elf64 hello_world.s -o hello_world.o

# 64bit Linux のアセンブルコードをリンクする
ld hello_world.o -o hello_world