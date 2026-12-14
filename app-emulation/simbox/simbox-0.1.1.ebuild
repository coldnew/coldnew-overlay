# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_12 python3_13 python3_14 )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1

DESCRIPTION="Open-source Linux-native Apple Simulator and macOS KVM orchestration CLI"
HOMEPAGE="https://github.com/anshpay/simbox"
SRC_URI="https://github.com/anshpay/simbox/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# Runtime dependencies are intentionally minimal (upstream has no runtime deps).
# Note: simbox orchestrates external tools/engines (x86sim, reims-ctl, QEMU/KVM,
# Vulkan stack, etc.) which are managed/downloaded or expected from the system
# depending on features used.

distutils_enable_tests pytest