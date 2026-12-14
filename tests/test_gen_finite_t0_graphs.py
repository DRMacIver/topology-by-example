"""Check shared graph certificates and the complete finite T₀ words that use them."""

from collections import Counter
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_graphs as gen  # noqa: E402


def test_graph_partition_relabels():
    # Two minimal and three maximal points, with an isolated point interleaved.
    core = (1, 2, 7, 11, 19)
    down = (1, 2, 4, 13, 21, 37)
    with pytest.raises(ValueError, match="missing graph core"):
        gen.pieces(down, [])
    assert "⟨61, [], 61, graph0Code, [0, 2, 3, 4, 5], graph0Data⟩" in gen.pieces(down, [core])


