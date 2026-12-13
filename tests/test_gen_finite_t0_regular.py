"""Verify the finite nonabelian targets and the fixed-point decompositions."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_regular as gen  # noqa: E402


def test_regular_components():
    cores, labels = gen.torsion.partition(gen.ROWS)
    names = [gen.target(c).lean for c in cores]
    assert len(names) == 22
    assert set(labels) == set(gen.ROWS)
    assert Counter(names[i] for i in labels.values()) == {
        "finiteAlt0": 21, "finiteAlt1": 7, "finiteAlt2": 55, "finiteAlt3": 21, "finiteAlt4": 9,
    }
    positive = {i for w, i in labels.items() if w >> 19 & 1 and not w >> 28 & 1}
    assert len(positive) == 5
    for i in positive:
        c = cores[i]
        v, a, b = gen.split_wedge(c)
        assert set(a) & set(b) == {v}
        assert set(a) | set(b) == set(range(len(c)))
        assert all(not ((c[x] >> y | c[y] >> x) & 1)
                   for x in a if x != v for y in b if y != v)


def test_regular_current():
    for path, content in gen.generate().items():
        assert path.read_text() == content, path


def test_large_core_isomorphism_and_reverse_domains():
    p = gen.fixed.projected
    d = gen.ROWS[2182094976]
    b = p.restrict(d, list(reversed(range(len(d)))))
    iso = p.isomorphism(d, b)
    assert iso is not None
    assert p.restrict(b, iso) == d
    poset = p.cert.Poset(d)
    assert not p.forced_squares(poset)
    assert p.forced_squares(poset, allow_empty=True)
