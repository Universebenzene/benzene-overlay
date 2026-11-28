# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_VERIFY_REPO=https://github.com/mxmlnkn/mfusepy
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Ctypes bindings for the high-level API in libfuse 2 and 3"
HOMEPAGE="https://github.com/mxmlnkn/mfusepy"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64 ~x86"

DEPEND="|| ( sys-fs/fuse:3 sys-fs/fuse:0 )"
RDEPEND="${DEPEND}"
PROPERTIES="test_privileged"
RESTRICT="test"

EPYTEST_PLUGINS=( pytest-order )
distutils_enable_tests pytest

python_prepare_all() {
	has_version sys-fs/fuse:0 || { sed -i "s/fusermount/fusermount3/" tests/test_{examples,acl_enforcement}.py || die ; }
	distutils-r1_python_prepare_all
}

python_test() {
	addwrite /dev/fuse
	has_version sys-fs/fuse:0 && local -x MFUSEPY_EXPECT_FUSE_MAJOR=2 || local -x MFUSEPY_EXPECT_FUSE_MAJOR=3
	epytest
}
