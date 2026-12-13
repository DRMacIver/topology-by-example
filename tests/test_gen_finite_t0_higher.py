"""Check the larger finite and free fundamental group certificates."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_higher as gen  # noqa: E402


def test_higher_components():
    cores = gen.new_cores()
    assert Counter(gen.pi.auto_target(c) for c in cores) == {
        "trivialPres": 16, "cyclic2": 2, "free1": 10, "free3": 1,
    }
    assert len(gen.ROWS) == 74
    assert all(not (w >> 19 & 1) and not (w >> 23 & 1) for w in gen.ROWS)


def test_free_automorphism_supplies_free_map(monkeypatch):
    def unexpected_search(*args, **kwargs):
        raise AssertionError("unnecessary search for a monotone map")

    p = gen.projected
    monkeypatch.setattr(p.cert, "fixed_point_free_map", unexpected_search)
    word = 1195384832
    witness = p.Witness(word % (1 << 22), "free automorphism", gen.ROWS[word])
    item = p.Generator([]).emit(0, witness, direct_maps=True, reuse_free_aut=True)
    assert "Code.not_orderFixedPointProperty_of_lists (g := w000FreeAut)" in item.text
    assert "def w000Free :" not in item.text


def test_refinement_respects_relabelling():
    p = gen.projected
    a = gen.ROWS[1195384832]
    b = p.restrict(a, list(reversed(range(len(a)))))
    iso = p.isomorphism(a, b)
    assert iso is not None
    assert p.restrict(b, iso) == a
    assert p.isomorphism(a, a) == list(range(len(a)))


def test_higher_current():
    for path, content in gen.generate().items():
        assert path.read_text() == content, path
