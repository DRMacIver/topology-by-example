"""Cross-check the disjoint-sum certificates against the full clause cover."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_doubles as gen  # noqa: E402


def test_doubling_coverage():
    allowed = gen.allowed()
    assert len(allowed) == 2260
    base = gen.sources()
    assert len(base) == 1548
    assert base.keys() <= allowed
    extra = gen.additions(base)
    assert len(extra) == 14
    assert extra.keys() == {gen.double(w) for w in base} - base.keys() - {None}
    assert all(source.points > 1 for source in extra.values())
    assert gen.OUTPUT.read_text() == gen.generate()


def test_doubling_rule():
    assert gen.double(0) is None
    assert gen.double(1 << 13 | 1) is None
    # A rigid space gives a swap, whereas a moving map on one copy fails
    # to commute with the swap. The Euler-zero coordinate is unchanged.
    allowed = gen.allowed()
    for w in allowed:
        v = gen.double(w)
        if v is not None:
            assert v >> 7 & 1 == w >> 6 & 1
            assert v >> 31 == w >> 31
            assert v & ((1 << 6) | (1 << 13) | (1 << 19) | (1 << 20)) == 0
            assert v in allowed
