"""Tests for weak point certificates in the reduced finite T₀ study."""

from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_weak as gen  # noqa: E402


def test_trace_uses_original_labels():
    assert gen.trace((1, 2, 5, 10), 5) == (2, [(0, 2)])
    assert gen.trace((1, 2, 5, 10), 0) is None
    assert gen.trace((1, 2, 5, 10), 3) is None
    with pytest.raises(ValueError, match="no strict upper"):
        gen.weak_point((1, 2, 7, 11))
