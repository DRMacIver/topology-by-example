"""Full finite T₀ rows certified using higher homology and free fundamental groups."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_free_pi as gen  # noqa: E402


def test_free_components_and_rows():
    assert len(gen.ROWS) == 281
    assert gen.ROWS.keys().isdisjoint(gen.finite.ROWS)
    assert Counter(gen.pi.auto_target(c) for c in gen.new_cores()) == {
        "free1": 48, "free2": 31, "free3": 13,
    }


def test_free_pi_current():
    for path, source in gen.generate().items():
        assert path.read_text() == source, path
