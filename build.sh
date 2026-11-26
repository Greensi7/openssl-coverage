#!/bin/bash

set -Eeuo pipefail

CORES=10
index=1

setup(){
    CC=clang ./config enable-fuzz-libfuzzer \
        --with-fuzzer-lib=$CLANG_FUZZ \
        -DPEDANTIC \
        no-shared \
        -DFUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION \
        --coverage \
        -fsanitize=fuzzer-no-link \
        enable-ec_nistp_64_gcc_128 -fno-sanitize=alignment \
        enable-weak-ssl-ciphers enable-rc5 enable-md2 \
        enable-nextprotoneg \
        --debug #enable-asan enable-ubsan
}

clean(){
    find . -type f -name '*.gcno' -delete
    find . -type f -name '*.gcda' -delete
    setup
    make clean
}

build(){
    clean
    LDCMD=clang++ make -j "$CORES"
}

build_fuzzer(){
    LDCMD=clang++ make -j "$CORES" fuzz/$index
}

build
