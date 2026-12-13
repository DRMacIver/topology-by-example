"""Tests for weak point certificates in the reduced finite T₀ study."""

from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_weak as gen  # noqa: E402


def test_trace_uses_original_labels():
    assert gen.trace((1, 2, 5, 10), 5) == (2, "[(0, 2)]")
    assert gen.trace((1, 2, 5, 10), 0) is None
    assert gen.trace((1, 2, 5, 10), 3) is None
    with pytest.raises(ValueError, match="no strict upper"):
        gen.proof((1, 2, 7, 11))


def test_weak_point_cores():
    cores = gen.weak_cores()
    assert [len(c) for c in cores] == [9, 10, 11, 12, 13]
    for c in cores:
        assert gen.projected.dismantle(c)[0] == []
        assert gen.proof(c).count("Code.contractible_mask_realization") == 2


def test_weak_certificates_current():
    assert len(gen.ROWS) == 71
    for path, text in gen.generate().items():
        assert path.read_text() == text, path
