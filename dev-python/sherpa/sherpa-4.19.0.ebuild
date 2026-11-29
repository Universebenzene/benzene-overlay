# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=meson-python
PYTHON_COMPAT=( python3_{12..14} )

TEST_PV="4.17.1"

inherit distutils-r1 optfeature pypi virtualx

DESCRIPTION="Modeling and fitting package for scientific data analysis"
HOMEPAGE="https://sherpa.readthedocs.io"
SRC_URI+=" doc? ( https://github.com/sherpa/sherpa-test-data/archive/refs/tags/${TEST_PV}.tar.gz -> ${P}-testdata.tar.gz )
	test? ( https://github.com/sherpa/sherpa-test-data/archive/refs/tags/${TEST_PV}.tar.gz -> ${P}-testdata.tar.gz )
"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="doc intersphinx examples"
PROPERTIES="test_network"
RESTRICT="test
	intersphinx? ( network-sandbox )"
REQUIRED_USE="intersphinx? ( doc )"

DEPEND=">=dev-python/numpy-1.21:=[${PYTHON_USEDEP}]
	sci-libs/fftw:3.0=
"
RDEPEND="${DEPEND}"
BDEPEND="doc? (
		${RDEPEND}
		dev-python/sphinx-astropy[${PYTHON_USEDEP}]
		dev-python/sphinx-rtd-theme[${PYTHON_USEDEP}]
		dev-python/nbsphinx[${PYTHON_USEDEP}]
		>dev-python/arviz-1.0.0[${PYTHON_USEDEP}]
		dev-python/astropy[${PYTHON_USEDEP}]
		>=dev-python/bokeh-3[${PYTHON_USEDEP}]
		dev-python/optimagic[${PYTHON_USEDEP}]
		media-gfx/graphviz
		virtual/pandoc
	)
	test? (
		>dev-python/arviz-1.0.0[${PYTHON_USEDEP}]
		dev-python/astropy[${PYTHON_USEDEP}]
		>=dev-python/bokeh-3[${PYTHON_USEDEP}]
		dev-python/matplotlib[${PYTHON_USEDEP}]
		dev-python/pandas[${PYTHON_USEDEP}]
		>=sci-astronomy/ds9-8.7
		x11-libs/xpa
	)
"

EPYTEST_PLUGINS=()
EPYTEST_XDIST=1
distutils_enable_tests pytest
#distutils_enable_sphinx docs dev-python/sphinx-astropy dev-python/sphinx-rtd-theme dev-python/nbsphinx

python_compile_all() {
	if use doc; then
		VARTEXFONTS="${T}"/fonts MPLCONFIGDIR="${T}" \
			PYTHONPATH="${BUILD_DIR}/install/$(python_get_sitedir):${WORKDIR}/sherpa-test-data-${TEST_PV}" \
			emake "SPHINXOPTS=$(usex intersphinx '' '-D disable_intersphinx=1')" -C docs html
		HTML_DOCS=( docs/_build/html/. )
	fi
}

python_install_all() {
	if use examples; then
		docompress -x "/usr/share/doc/${PF}/notebooks"
		docinto notebooks
		dodoc -r notebooks/.
	fi

	distutils-r1_python_install_all
}

python_test() {
	PYTHONPATH="${WORKDIR}/sherpa-test-data-${TEST_PV}" virtx epytest --pyargs \
		"${BUILD_DIR}/install/$(python_get_sitedir)/${PN}" --runslow --runzenodo --runcores --runsession --dist=loadgroup
}

pkg_postinst() {
	optfeature "visualisation and analysis of sherpa.sim.MCMC results" dev-python/arviz
	optfeature "reading and writing files in FITS format" dev-python/astropy
	optfeature "visualisation of one-dimensional data or models, one- or two- dimensional error analysis, and the results of Monte-Carlo Markov Chain runs" dev-python/matplotlib
	optfeature "the sherpa.optmethods.optoptimagic module which provides an interface to optimagic.minimize" dev-python/optimagic
	optfeature "the sherpa.optmethods.optscipy module, which provides an interface to several optimizers from Scipy" dev-python/scipy
	optfeature "interactive display and manipulation of two-dimensional images" "sci-astronomy/ds9 x11-libs/xpa"
}
