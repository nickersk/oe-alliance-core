# Out-of-tree kernel modules are built with absolute paths from WORKDIR,
# map them so the binaries do not reference the build directory.
export KCFLAGS += " -ffile-prefix-map=${WORKDIR}=${TARGET_DBGSRC_DIR} -ffile-prefix-map=${STAGING_KERNEL_DIR}=${TARGET_DBGSRC_DIR}"
