FILESEXTRAPATHS:prepend := "${THISDIR}:${THISDIR}/${PN}:${THISDIR}/${PN}/${LINUX_VERSION}:"

SRC_URI:append:stm32mprtcommon = " \
    file://0010-Rebase-on-v6.18.37-rt6.patch \
    file://0011-v6.18-stm32mp-rt-r1.patch \
    "

LINUX_RELEASE:stm32mprtcommon = "rt-r1"
LINUX_RT_VERSION = ".rt6"
PV:stm32mprtcommon = "${LINUX_VERSION}${LINUX_SUBVERSION}${LINUX_RT_VERSION}-${LINUX_TARGET}-${LINUX_RELEASE}"
