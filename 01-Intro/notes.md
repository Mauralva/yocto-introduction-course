# Lecture 01 Homework Notes

## Toolchain used

The project was cross-compiled with the AArch64 Linux toolchain installed at:

```text
~/YoctoCrs/aarch64--glibc--stable-2024.05-1
```

The compiler prefix is:

```text
aarch64-linux-
```

`aarch64-linux-gcc --version` reports GCC 13.3.0.

## Build command

The build was run from the project directory with:

```bash
export PATH="$HOME/YoctoCrs/aarch64--glibc--stable-2024.05-1/bin:$PATH"
export CROSS_COMPILE=aarch64-linux-
make clean
make
```

## Problems solved and decisions

1. **zsh instead of Bash**

I normally use zsh. The build-log example from the assignment uses Bash syntax. I used a zsh-compatible script to capture the build status correctly.

2. **`print_message` return type**

The assignment shows an example signature such as `void print_message(void)`. I initially used that form and then changed the function to return `int`. 