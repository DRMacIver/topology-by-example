"""Check the rigid extensions and their certificates against the original orders."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_extensions as gen  # noqa: E402
from finite_poset_search import PROPERTIES, decoration_values, bits, upper_sets  # noqa: E402


def test_extensions():
    for path, text in gen.generate().items():
        assert path.read_text() == text
    sources = gen.doubles.sources()
    for w, path in gen.PATHS.items():
        a = gen.source_code(sources[w])
        down, steps, emb = gen.extend(a, path)
        up = upper_sets(down)
        live = (1 << len(down)) - 1
        for x, y in steps:
            assert live >> x & 1 and live >> y & 1
            live ^= 1 << x
            assert down[x] & live == down[y] & live or up[x] & live == up[y] & live
        assert live == gen.mask(emb)
        for i, row in enumerate(a):
            assert down[emb[i]] & live == gen.mask([emb[j] for j in bits(row)])
        for key, value in decoration_values(down).items():
            assert value == bool(gen.target(w) & (1 << PROPERTIES.index(key)))
