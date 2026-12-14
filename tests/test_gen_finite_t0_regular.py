"""Verify the finite nonabelian targets and the fixed-point decompositions."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_regular as gen  # noqa: E402


def test_positive_cores_split_as_wedges():
    cores, labels = gen.torsion.partition(gen.ROWS)
    positive = {i for w, i in labels.items() if w >> 19 & 1 and not w >> 28 & 1}
    assert positive
    for i in positive:
        c = cores[i]
        v, a, b = gen.split_wedge(c)
        assert set(a) & set(b) == {v}
        assert set(a) | set(b) == set(range(len(c)))
        assert all(not ((c[x] >> y | c[y] >> x) & 1)
                   for x in a if x != v for y in b if y != v)


