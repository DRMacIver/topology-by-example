"""Check the top-cycle supports used to prove fixed points."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_top_cycle as gen  # noqa: E402


def test_support_masks():
    cores, labels = gen.torsion.partition(gen.ROWS)
    assert list(map(len, cores)) == [50, 50, 78]
    assert len(labels) == 7 and all(w >> 19 & 1 for w in labels)
    for c in cores[:2]:
        cert = gen.higher.hom.FastCertificate(c, 500).cert
        [i] = cert.free
        masks = gen.supporting_masks(c)
        assert len(masks) == len(c)
        for v, m in enumerate(masks):
            assert m >> v & 1
            simplex = tuple(x for x in reversed(range(len(c))) if m >> x & 1)
            assert cert.z[i][simplex]


def test_support_current():
    for path, content in gen.generate().items():
        assert path.read_text() == content, path
