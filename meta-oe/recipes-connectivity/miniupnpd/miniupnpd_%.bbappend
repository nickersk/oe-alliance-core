FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PR:append = ".1"

# The glibc in this layer is patched to drop arc4random(), which miniupnpd
# 2.3.12 uses for NAT-PMP port allocation. Replace the meta-openembedded
# fallback patch (non-glibc Linux only) with one that covers all of Linux.
SRC_URI:remove = "file://0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch"
SRC_URI:append = " file://0001-natpmp-Fall-back-to-random-on-Linux.patch"
