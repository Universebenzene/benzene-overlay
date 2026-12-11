# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYPI_VERIFY_REPO=https://github.com/spacetelescope/gwcs
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Generalized World Coordinate System"
HOMEPAGE="https://gwcs.readthedocs.io"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND=">=dev-python/asdf-4.0.0[${PYTHON_USEDEP}]
	>=dev-python/asdf-wcs-schemas-0.5.0[${PYTHON_USEDEP}]
	>=dev-python/asdf-astropy-0.8.0[${PYTHON_USEDEP}]
	>=dev-python/astropy-7.0[${PYTHON_USEDEP}]
	>=dev-python/scipy-1.14.1[${PYTHON_USEDEP}]
"
BDEPEND=">=dev-python/setuptools-scm-3.4[${PYTHON_USEDEP}]
	doc? ( media-gfx/graphviz )
"

EPYTEST_PLUGINS=( pytest-doctestplus )
distutils_enable_tests pytest
distutils_enable_sphinx docs dev-python/sphinx-autodoc-typehints \
	dev-python/sphinx-copybutton \
	dev-python/sphinx-inline-tabs \
	dev-python/pytest-doctestplus \
	dev-python/furo

python_install() {
	distutils-r1_python_install
	rm -r "${ED%/}"/$(python_get_sitedir)/docs || die
}
