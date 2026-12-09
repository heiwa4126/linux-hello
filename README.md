# linux-hello

x86_64 Linux 向けの、NASM で書いた最小の "Hello, World!" プログラムです。
libc を使わず、システムコール（`write` と `exit`）を直接呼び出します。

## 必要なもの

- x86_64 Linux（WSL2 でも可）
- [NASM](https://www.nasm.us/)
- GNU ld（binutils）
- make

Debian / Ubuntu の場合:

```sh
sudo apt install nasm binutils make
```

## ビルドと実行

```sh
make        # hello をビルド
make run    # ビルドして実行
make clean  # 生成物（hello, hello.o）を削除
```

Makefile を使わずに手動でビルドする場合:

```sh
nasm -f elf64 hello.asm -o hello.o
ld hello.o -o hello
./hello
```

実行すると次のように表示されます。

```
Hello, World!
```

## ファイル構成

| ファイル    | 説明                      |
| ----------- | ------------------------- |
| `hello.asm` | ソースコード（NASM 構文） |
| `Makefile`  | ビルド用の Makefile       |

## プログラムの概要

1. `write(1, msg, msglen)`（syscall 番号 1）で標準出力に文字列を出力します。
2. `exit(0)`（syscall 番号 60）で正常終了します。

文字列の長さは `msglen equ $ - msg` でアセンブル時に自動計算されます。
