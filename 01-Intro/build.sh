#!/usr/bin/env zsh

export PATH="$HOME/YoctoCrs/aarch64--glibc--stable-2024.05-1/bin:$PATH"
export CROSS_COMPILE=aarch64-linux-

{
    printf 'CROSS_COMPILE=%s\n' "$CROSS_COMPILE"
    "${CROSS_COMPILE}gcc" --version &&
    make clean &&
    make
} 2>&1 | tee build.log

build_status=$pipestatus[1]
printf 'Build exit status: %d\n' "$build_status" | tee -a build.log

if (( build_status != 0 )); then
    exit "$build_status"
fi

file hello libmessage.so | tee file.log

{
    echo '### readelf -d hello'
    "${CROSS_COMPILE}readelf" -d hello

    echo
    echo '### readelf -s hello'
    "${CROSS_COMPILE}readelf" -s hello | grep -E 'main|print_message|printf|puts'

    echo
    echo '### readelf -d libmessage.so'
    "${CROSS_COMPILE}readelf" -d libmessage.so

    echo
    echo '### readelf -s libmessage.so'
    "${CROSS_COMPILE}readelf" -s libmessage.so | grep -E 'print_message|printf|puts'
} 2>&1 | tee readelf.log