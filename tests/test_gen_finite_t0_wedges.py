"""Check the wedge generator against its original summands and the order oracle."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_wedges as gen  # noqa: E402
from finite_poset_search import PROPERTIES, decoration_values  # noqa: E402


def test_wedges():
    for path, text in gen.generate().items():
        assert path.read_text() == text
    a = gen.source_code(gen.doubles.sources("FastHigman")[gen.LEFT])
    sources = gen.doubles.sources()
    words = {w for group in gen.RIGHT for w in group}
    assert len({gen.target(w) for w in words}) == 9
    for w in words:
        b = gen.source_code(sources[w])
        down, i, j = gen.glue(a, b, gen.SITES.get(w))
        assert len(down) == len(a) + len(b) - 1
        assert set(i) & set(j) == {len(down) - 1}
        for part, emb in ((a, i), (b, j)):
            for x, row in enumerate(part):
                assert down[emb[x]] & gen.mask(emb) == gen.mask([emb[y] for y in gen.bits(row)])
        for key, value in decoration_values(down).items():
            assert value == bool(gen.target(w) & (1 << PROPERTIES.index(key)))
