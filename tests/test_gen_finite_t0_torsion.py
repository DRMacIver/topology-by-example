"""Check infinite fundamental groups with torsion in reduced finite spaces."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_torsion as gen  # noqa: E402


def test_torsion_components():
    cores, labels = gen.partition()
    targets = [gen.target(c) for c in cores]
    assert len(targets) == 15
    assert set(labels) == set(gen.ROWS)
    assert Counter(targets[i].lean for i in labels.values()) == {
        "z2FreeRank1": 28, "z2FreeRank2": 26, "zTimesZ2": 9,
    }
    assert all(t.values[2:] == (False, False) for t in targets)
    assert all(not (w >> 23 & 1) for w in labels)


def test_torsion_current():
    for path, content in gen.generate().items():
        assert path.read_text() == content, path
