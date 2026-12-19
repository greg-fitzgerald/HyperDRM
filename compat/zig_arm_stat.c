/* Zig 0.13's pre-glibc-2.33 compatibility shim uses the generic stat ABI
 * version (0) for 32-bit ARM. glibc 2.28 on webOS expects _STAT_VER_LINUX
 * (3) for __fxstatat64, otherwise atomic settings saves fail with EINVAL.
 * Link only in this Zig ARM EABI build. Keep all flags, including NOFOLLOW. */
#define _LARGEFILE64_SOURCE
#include <sys/stat.h>
#if !defined(__arm__) || !defined(__GLIBC__)
#error "This shim is only for glibc on ARM."
#endif
extern int __fxstatat64(int, int, const char *, struct stat64 *, int);
int fstatat64(int dirfd, const char *path, struct stat64 *buf, int flags) {
    return __fxstatat64(3, dirfd, path, buf, flags);
}
