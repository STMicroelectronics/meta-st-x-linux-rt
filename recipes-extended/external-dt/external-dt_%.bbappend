FILESEXTRAPATHS:prepend := "${THISDIR}:${THISDIR}/${PN}:"

# v7-stm32mp-r1 + rt devicetree
SRC_URI:stm32mprtcommon = "git://github.com/STMicroelectronics/dt-stm32mp.git;protocol=https;branch=v7-stm32mp"
SRCREV:stm32mprtcommon = "0f70ca20e85dd52a2e3c8a03f0ef8f297495cf9b"

EXT_DT_RELEASE:stm32mprtcommon = "stm32mp-rt-r1"
