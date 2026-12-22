"""A connected finite non-T₀ partner for an arbitrary infinite T₀ summand."""

from functools import cache

from marked_sums import masks, tables
from marked_balanced import check_balanced
from sums import STAB, ABELIAN, HFPP


def marked_partner(c, th, decisions):
    check_balanced(c)
    m = masks(c, th)
    a, combine = tables(th, m)
    assert not m["y"]

    def bit(p):
        return 1 << (th.var[p] - 1)

    t0, ab, con, hf, stab, art, finite = map(
        bit, ("t0", ABELIAN, "connected", HFPP, STAB, "artinian", "finite")
    )
    geom = (m["and"] | m["or"] | m["stab"]) & ~a
    left, right = {}, {}
    for k, (h, _) in decisions.items():
        if k & (art | ab | hf) != art | ab:
            continue
        if k & (finite | t0 | con) == finite | con:
            assert h == "zfc"
            right.setdefault(k & geom, {}).setdefault(k & a, k)
        elif k & (finite | t0) == t0:
            assert h not in ("continuum-at-least-aleph-omega", "singular_gap_c_power")
            left.setdefault(k & m["x"], {}).setdefault(k & geom, {}).setdefault(k & a, k)

    @cache
    def possibilities(x, xs):
        table = {}
        for y, ys in right.items():
            z = (x & y & m["and"]) | ((x | y) & m["or"]) | stab
            for b, (xv, yv, _) in combine(xs, frozenset(ys), False).items():
                table.setdefault(z | b, (xv, ys[yv]))
        return table

    out = {}
    for common, variants in left.items():
        for x, terms in variants.items():
            for z, (xv, k) in possibilities(x, frozenset(terms)).items():
                key = z | common | m["1"]
                if key not in out and key not in decisions:
                    h, wx = decisions[terms[xv]]
                    wy = decisions[k][1]
                    out[key] = h, f"sum-partner({wx},{wy})"
    return out
