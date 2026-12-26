"""Small classifications exercising the disjoint-sum tables."""

import pytest

from topology_by_example.monograph_atlas import shortest_sums


def test_two_maximal_ways_to_omit_one_letter():
    # AB implies C. An example losing C must give up A or B as well.
    failures = {"A": {"A"}, "B": {"B"}, "C1": {"A", "C"}, "C2": {"B", "C"}}
    sums = shortest_sums("ABC", {"AB": "C"}, failures)
    assert sums == {
        "111": (), "011": ("A",), "101": ("B",),
        "010": ("C1",), "100": ("C2",),
        "001": ("A", "B"), "000": ("A", "C2"),
    }
    with pytest.raises(ValueError, match="omitting C"):
        shortest_sums("ABC", {"AB": "C"}, {k: v for k, v in failures.items() if k != "C2"})


def test_one_example_can_serve_multiple_letters():
    assert shortest_sums("AB", {"A": "B", "B": "A"}, {"A": {"A", "B"}}) == {
        "00": ("A",), "11": (),
    }
    with pytest.raises(ValueError, match="Duplicate"):
        shortest_sums("AB", {"A": "B", "B": "A"}, {"A": {"A", "B"}, "B": {"A", "B"}})


def test_factors_must_be_independent():
    with pytest.raises(ValueError, match="between factors"):
        shortest_sums("B", {"A": "B"}, {"B": {"B"}})
    with pytest.raises(ValueError, match="omitting B"):
        shortest_sums("B", {}, {"B": {"A", "B"}})
