"""Check the fixed-point witnesses and the exceptional two-collapse certificate."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_fixed as gen  # noqa: E402


def test_fixed_components():
    cores, labels = gen.partition()
    assert len(gen.ROWS) == 91
    assert set(labels) == set(gen.ROWS)
    assert set(labels.values()) == set(range(len(cores))) == set(range(53))
    assert all(w >> 19 & 1 and not (w >> 23 & 1) for w in labels)
    assert len(cores[labels[1196961792]]) == 27


def test_fixed_current():
    files = gen.generate()
    assert sum(text.count("apply orderFixedPointProperty_of_two_collapses")
               for text in files.values()) == 1
    for path, content in files.items():
        assert path.read_text() == content, path
