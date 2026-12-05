# Embedded Linux Homework 01 — Cross-Compiled Application and Shared Library

## 1. Build environment

- Host OS: Ubuntu 24.04.4 LTS running under WSL2
- Host architecture: x86_64
- Target architecture: AArch64 (64-bit ARM)
- Cross-compiler: aarch64-linux-gnu-gcc
- GCC version: 13.3.0
- Build system: GNU Make

## 2. Project description

This project builds a C application named `hello` and a shared library named `libmessage.so`.

The application calls `print_message()`, which is implemented in the shared library. The library prints exactly:

`Hello from a shared library!`

The application does not implement the printing function itself.

## 3. Build process

The Makefile uses the AArch64 cross-compiler to:

1. Compile `main.c` into `main.o`.
2. Compile `message.c` into `message.o` using `-fPIC`.
3. Link `message.o` into the shared library `libmessage.so` using `-shared`.
4. Link `main.o` against `libmessage.so` to produce the executable `hello`.

### Compiler and linker options

- `-fPIC`: Generates position-independent code. This allows shared-library code to work when loaded at different memory addresses.
- `-shared`: Creates a shared library.
- `-L.`: Tells the linker to search the current directory for libraries.
- `-lmessage`: Links against `libmessage.so`.

### Build command

```bash
export CROSS_COMPILE=aarch64-linux-gnu-
make clean
make
```

## 4. Runtime library search

The executable contains the RUNPATH `$ORIGIN`.

`$ORIGIN` refers to the directory containing the executable. This allows the runtime dynamic loader to find `libmessage.so` when the executable and shared library are placed in the same directory.

This avoids embedding an absolute path from the development host.

## 5. Verification

The `file` command confirms that the executable, shared library, and object files are built for ARM AArch64.

Inspection of the executable's dynamic section confirms these dependencies:

- `libmessage.so`
- `libc.so.6`

The dynamic symbol table shows that:

- `hello` has an undefined reference to `print_message`.
- `libmessage.so` defines `print_message`.
- `libmessage.so` has an undefined reference to `puts`, which is provided by the C library.

The compiler optimized the original `printf()` call into `puts()` because the message is a constant string ending in a newline.

### Why can't the executable run on the development PC?

The development host uses an x86_64 CPU, whereas the generated executable contains AArch64 machine instructions. The host CPU cannot natively execute instructions for a different processor architecture.

The application therefore requires compatible AArch64 Linux hardware or an appropriate emulator.

## 6. Build result

A clean build using `make clean` followed by `make` completed successfully.

Build exit status: `0`

See `build.log` for the compiler version, build commands, and complete build output.

See `verification.txt` for the architecture, dependency, symbol, and runtime search path verification results.

## 7. Execution note

Running the application on physical ARM64 hardware was optional and was not performed. All required host-side cross-compilation and ELF verification steps were completed.