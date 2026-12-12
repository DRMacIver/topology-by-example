"""Tests for exact-profile reduction."""
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
from mine_study_profiles import ProfileIndex


def test_distinguishing_literals_are_irredundant_over_entire_cover():
    index = ProfileIndex(["a", "b", "c"], ["001", "011", "101", "110"])
    for i, pattern in enumerate(index.patterns):
        query = index.distinguish(pattern)
        assert index.matching(query) == 1 << i
        for literal in query:
            assert index.matching(x for x in query if x != literal).bit_count() > 1
    assert index.distinguish("110") == [("c", False)]
    assert index.matching([("a", True), ("a", False)]) == 0


def test_single_profile_needs_no_extra_literal():
    index = ProfileIndex(["a"], ["1"])
    assert index.distinguish("1") == []
    with pytest.raises(ValueError):
        index.distinguish("0")


@pytest.mark.parametrize("pattern", ["10", "", "?"])
def test_invalid_pattern(pattern):
    with pytest.raises(ValueError):
        ProfileIndex(["a"], [pattern])
