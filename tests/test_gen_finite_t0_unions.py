"""Check generation and eligibility of mixed disjoint sums."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_unions as gen  # noqa: E402


def test_symmetry_and_euler():
    connected = 1 << 13
    abelian = 1 << 7
    fixed = 1 << 20
    x = connected | fixed | abelian
    assert not gen.candidates({x: (3, 1), abelian: (3, -1)})
    assert gen.candidates({abelian: (3, -1), x: (4, 1)}) == {
        (1 << 31) | fixed | abelian: (7, x, abelian)}
    assert not gen.candidates({abelian: (3, 1), connected | abelian: (3, 2)})
    assert gen.candidates({0: (4, 1), abelian: (3, 2)}) == {0: (7, 0, abelian)}


def test_caps():
    normal, semi, extremal = 1 << 8, 1 << 10, 1 << 11
    assert not gen.caps({0, normal | semi, semi | extremal})
    for target, source in gen.caps(gen.doubles.allowed()).items():
        assert target & semi == 0
        assert source == target | semi
        assert not source & (normal | extremal)
