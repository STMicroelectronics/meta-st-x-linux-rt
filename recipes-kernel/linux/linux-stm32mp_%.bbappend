# To share config fragments between layers
FILESEXTRAPATHS:prepend := "${THISDIR}:${THISDIR}/${PN}:"

SRC_URI:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rt', 'file://fragments/fragment-10-network-improvment.config', '', d)}"
SRC_URI:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rt', 'file://fragments/fragment-12-rt-optimization.config', '', d)}"

KERNEL_CONFIG_FRAGMENTS:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rt', '${S}/arch/${ARCH}/configs/fragment-07-rt.config', '', d)}"
KERNEL_CONFIG_FRAGMENTS:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rt', '${S}/arch/${ARCH}/configs/fragment-07-rt-sysvinit.config', '', d)}"

KERNEL_CONFIG_FRAGMENTS:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rt', '${UNPACKDIR}/fragments/fragment-10-network-improvment.config', '', d)}"
KERNEL_CONFIG_FRAGMENTS:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rtperf', '${UNPACKDIR}/fragments/fragment-12-rt-optimization.config', '', d)}"

KERNEL_CONFIG_FRAGMENTS:append:stm32mp1rt = " ${@bb.utils.contains('MACHINE_FEATURES', 'nosmp', '${UNPACKDIR}/features/optional-fragment-06-nosmp.config', '', d)}"

KERNEL_CONFIG_FRAGMENTS:append = " ${@bb.utils.contains('MACHINE_FEATURES', 'rtperf', '${S}/arch/${ARCH}/configs/fragment-10-rt-perf.config', '', d)}"

