"""Check the invariant subsets and the row formula independently of Lean."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_torsion_wedges as gen  # noqa: E402
from finite_poset_search import PROPERTIES, bits, decoration_values, upper_sets  # noqa: E402


def test_torsion_wedges():
    for path, text in gen.generate().items():
        assert path.read_text() == text
    sources = gen.previous_sources()
    a = gen.source_code(sources[gen.LEFT])
    for w, i in gen.SITES.items():
        b = gen.source_code(sources[w])
        down, left, right = gen.wedges.glue(a, b, (44, i))
        up = upper_sets(down)
        d, t, n = gen.wedges.marks(down, left)
        sep = {j for j, r in enumerate(down) if r.bit_count() == t}
        assert sep == set(left) & set(right) == {len(down) - 1}
        seen = {j for j, r in enumerate(down) if r.bit_count() == d}
        for _ in range(n):
            seen = {y for x in seen for y in bits(up[x] | down[x])} - sep
        assert seen == set(left) - sep
        assert gen.target(w) in gen.doubles.allowed()
        for key, value in decoration_values(down).items():
            assert value == bool(gen.target(w) & (1 << PROPERTIES.index(key)))
