"""Check commutativity and the reuse of previously certified component data."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_reuse as gen  # noqa: E402


def test_forced_products():
    p = gen.support.projected
    order = gen.ROWS[2182096000]
    poset = p.cert.Poset(order)
    assert not p.forced_squares(poset, allow_empty=True)
    assert p.forced_products(poset)
    # A discrete triple admits noncommuting permutations.
    assert not p.forced_products(p.cert.Poset((1, 2, 4)))


def test_reuse_current():
    assert len(gen.ROWS) == 32
    assert max(map(len, gen.ROWS.values())) == 150
    for path, content in gen.generate().items():
        assert path.read_text() == content, path
