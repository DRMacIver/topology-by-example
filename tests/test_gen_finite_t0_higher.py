"""Check the larger finite and free fundamental group certificates."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_higher as gen  # noqa: E402


def test_refinement_respects_relabelling():
    p = gen.projected
    a = gen.ROWS[1195384832]
    b = p.restrict(a, list(reversed(range(len(a)))))
    iso = p.isomorphism(a, b)
    assert iso is not None
    assert p.restrict(b, iso) == a
    auto = p.isomorphism(a, a)
    assert auto is not None and p.restrict(a, auto) == a
