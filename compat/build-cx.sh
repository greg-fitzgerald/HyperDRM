#!/bin/sh
# Run from the root of the checkout with Zig 0.13.0.
set -eu
compile() {
    "${ZIG:-zig}" cc -target arm-linux-gnueabi.2.28 -mcpu=cortex_a9 \
        -Wall -Wextra -Werror -O2 -D_FILE_OFFSET_BITS=64 -fPIC -pie -UNDEBUG \
        -rdynamic -s "native/$1.c" compat/zig_arm_stat.c -ldl -lm -o "$2"
}
if [ "$#" -gt 0 ]; then
    for test in "$@"; do
        case "$test" in
            test_*) compile "$test" "$test.arm" ;;
            *) echo "Expected a test name such as test_handover" >&2; exit 1 ;;
        esac
    done
else
    python3 sync_version.py --check
    compile service service/histogram-service
    python3 build_package.py
    python3 build_manifest.py
fi
