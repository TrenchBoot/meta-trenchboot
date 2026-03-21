FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# test_vpci is built with a bare -g and no prefix maps, so its debug info
# fails the buildpaths QA check. The patch is the one meta-virtualization
# master applies to xen-tools 4.22.
SRC_URI:append = " file://0001-tests-vpci-drop-explicit-g-use-4.22.patch"

XEN_REL = "4.23"
XEN_BRANCH = "staging"
# nooelint: oelint.append.protvars
SRCREV = "a3a1e61ce9a00c5a0c8003bad8f1285360399cf4"

FILES:${PN}-test += "${libdir}/xen/tests/test-mem-claim"
