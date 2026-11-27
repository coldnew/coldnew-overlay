# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="Privacy-first activity tracking and AI summaries for desktop"
HOMEPAGE="https://github.com/Tomotsugu-dev/Hindsight"
SRC_URI="amd64? ( https://github.com/Tomotsugu-dev/Hindsight/releases/download/v${PV}/hindsight_${PV}_amd64.deb )"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-libs/glib
	dev-libs/libayatana-appindicator
	net-libs/webkit-gtk:4.1
	x11-libs/gtk+:3
"
DEPEND="${RDEPEND}"

RESTRICT="bindist mirror strip"

S="${WORKDIR}"

src_unpack() {
	unpack_deb ${A}
}

src_install() {
	if [[ -d usr ]]; then
		cp -a usr "${D}"/ || die
	fi
	rm -rf "${D}"/usr/share/doc "${D}"/usr/lib/hindsight/*.md 2>/dev/null
	fperms 0755 /usr/bin/hindsight
}
