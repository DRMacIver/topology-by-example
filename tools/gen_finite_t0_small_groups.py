"""Reuse three small finite-group cores for the concrete catalogue."""


import gen_finite_t0_compact as compact
import gen_finite_t0_cosets as cosets
import gen_finite_t0_finite_pi as finite


def eight_rows():
    return {w: cosets.ROWS[w] for w in (2181046400, 2181047424, 2181046272, 2181047296)}


def rows():
    return {w: module.ROWS[w] for module, words in [
        (cosets.regular, [2182094976, 2182095040]),
        (cosets.reuse, [2182096000, 2182096064, 2182095872]),
        (cosets.regular, [2182094848]),
    ] for w in words}
