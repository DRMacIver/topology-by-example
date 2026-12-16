"""Check closure and coverage of the compact plan."""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_compact as gen  # noqa: E402


def test_compact_plan():
    p = gen.plan()
    assert all(gen.doubles.double(x, connected_only=False) == w for w, x in p.copies.items())
    assert all(gen.twin(x) == w for w, x in p.twins.items())
    assert all(gen.rigid(x) == w for w, x in p.rigid.items())
    assert all(not (x & 4096) for w, x in p.rigid.items() if w & 1024)
    # every word reaches a direct or paired witness without a cycle
    edges = p.caps | p.unary()
    for w in p.words():
        path = set()
        while w not in p.direct and w not in p.pairs:
            assert w not in path
            path.add(w)
            w = edges[w]
    data = gen.unions.metrics(p.direct)
    for w, (x, y) in p.pairs.items():
        assert w in gen.unions.candidates({x: data[x], y: data[y]})
    for w, v in p.caps.items():
        assert v in p.words() and v not in p.caps
        assert gen.unions.caps({v}) == {w: v}
