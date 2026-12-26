"""Small classifications exercising the disjoint-sum tables."""

from itertools import product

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


def test_many_maximal_examples_share_the_same_sums():
    # Losing K requires at least one failure in each pair. The 42 examples
    # would have over four trillion subsets, but just 1,267 distinct unions.
    pairs = ("AB", "CD", "EF", "GH", "IJ")
    failures = {x: {x} for x in "ABCDEFGHIJ"}
    for i, choice in enumerate(product(*pairs)):
        failures[f"K{i}"] = set(choice) | {"K"}
    sums = shortest_sums("ABCDEFGHIJK", dict.fromkeys(pairs, "K"), failures)
    assert len(sums) == 2**10 + 3**5
    assert sums["0" * 11] == ("K0", "K31")
    assert sums["0" * 10 + "1"] == tuple("ABCDEFGHIJ")
    assert "1" * 10 + "0" not in sums
