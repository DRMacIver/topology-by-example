"""Verify that both semiregular extensions use the same aspherical core."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_klein as klein  # noqa: E402
from finite_poset_search import decoration_values, PROPERTIES  # noqa: E402


def test_quotient_extensions():
    assert klein.generate() == klein.OUTPUT.read_text()
    rows = klein.rows()
    assert sorted(map(len, rows.values())) == [26, 28]
    for word, down in rows.items():
        (_, _, _, core), = klein.finite.reduced.components(down)
        assert klein.finite.projected.isomorphism(klein.KLEIN, core) is not None
        for key, value in decoration_values(down).items():
            assert value == bool(word & (1 << PROPERTIES.index(key)))
