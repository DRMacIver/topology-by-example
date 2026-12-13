"""Check the certificates for reduced finite spaces reusing previously certified cores."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_mixed as gen  # noqa: E402


def test_forced_squares():
    p = gen.projected
    assert p.forced_squares(p.cert.Poset((1, 2, 7, 11)))
    assert not p.forced_squares(p.cert.Poset((1, 2, 4)))
    # This witness has four possible images for some points after the initial
    # propagation. Pinning the forward assignment forces the reverse.
    witness = p.cert.Poset(gen.ROWS[2198865024])
    domains = p.cert.propagate(witness, p.cert.degree_domains(witness), True, p.cert.Stats())
    assert max(map(int.bit_count, domains)) == 4
    assert p.forced_squares(witness)


def test_mixed_witnesses_current():
    assert len(gen.ROWS) == 67
    assert len(gen.FIXED_ROWS) == 18
    assert gen.ROWS.keys().isdisjoint(gen.FIXED_ROWS)
    assert all(word >> 19 & 1 and word >> 28 & 1 for word in gen.FIXED_ROWS)
    for path, text in gen.generate().items():
        assert path.read_text() == text, path
