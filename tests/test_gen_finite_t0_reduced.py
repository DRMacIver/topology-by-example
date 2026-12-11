"""Checks for the full finite T₀ certificates of sums of dismantlable components."""

import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_reduced as gen  # noqa: E402


def test_component_labels_and_circle():
    assert gen.pieces(()) == []
    assert gen.pieces((1, 2, 5, 10)) == [
        "⟨5, [(0, 2)], 4, pointCode, [2], pointData⟩",
        "⟨10, [(1, 3)], 8, pointCode, [3], pointData⟩",
    ]
    assert gen.pieces((1, 2, 7, 11)) is None


def test_full_word_includes_euler_and_distinguishes_one_component():
    assert gen.full_word(2147482576 % (1 << 22), 1) == 2147482576
    assert gen.full_word(1738546945 % (1 << 22), 3) == 1738546945
    assert gen.full_word(1 << 22, 0) >> 31 == 1


def test_snapshot_requires_order_isomorphism(tmp_path):
    path = tmp_path / "orders.json"
    word = 2147482576
    record = {"n": 2, "row": f"{word:032b}"[::-1], "encoding": [[1, 0]]}
    path.write_text(json.dumps({"witnesses": [record]}))
    gen.check_snapshot(path, {word: (2 | 1, 2)})
    with pytest.raises(ValueError, match="different witness"):
        gen.check_snapshot(path, {word: (1, 2)})


def test_full_certificates_current():
    text, orders = gen.generate()
    assert len(orders) == 106
    assert all(0 <= word < 2**32 for word in orders)
    assert gen.OUTPUT.read_text() == text


def test_circle_components_and_point_components_are_disjoint():
    assert gen.pieces((1,), circles=True) is None
    square_with_point = (1, 2, 4, 13, 21)
    assert gen.pieces(square_with_point) is None
    assert gen.pieces(square_with_point, circles=True) == [
        "⟨29, [], 29, circle4Code, [0, 2, 3, 4], circleData⟩",
        "⟨2, [], 2, pointCode, [1], pointData⟩",
    ]


def test_circle_certificates_current():
    _, points = gen.generate()
    assert len(gen.CIRCLE_ROWS) == 47
    assert gen.CIRCLE_ROWS.keys().isdisjoint(points)
    assert gen.CIRCLE_OUTPUT.read_text() == gen.generate_circles(len(points))
