"""Full finite T₀ row certificates with nonacyclic finite π₁ components."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_finite_pi as gen  # noqa: E402


def test_components_and_rows():
    assert len(gen.ROWS) == 331
    assert Counter(gen.pi.auto_target(c) for c in gen.new_cores()) == {
        "trivialPres": 23, "cyclic2": 7,
    }
    earlier = gen.reduced.generate()[1].keys() | gen.reduced.CIRCLE_ROWS.keys()
    assert gen.ROWS.keys().isdisjoint(earlier | gen.graphs.GRAPH_ROWS.keys())


def test_finite_pi_current():
    for path, source in gen.generate().items():
        assert path.read_text() == source, path
