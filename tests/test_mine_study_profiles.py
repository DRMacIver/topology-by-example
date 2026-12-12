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


def test_finite_sum_uses_only_known_literals():
    from study_sum_search import sum_recipes

    recipes = {"10??": "a", "1?0?": "b", "1??0": "c", "0111": "d"}
    hits = sum_recipes(recipes, ["1000", "0000", "1100", "1111"])
    assert hits == {"1000": "sum(a, sum(b, c))", "0000": "sum(a, sum(b, sum(c, d)))"}
    assert sum_recipes({"11": "full"}, ["11"]) == {"11": "full"}
    assert not sum_recipes({}, ["11"])
    with pytest.raises(ValueError):
        sum_recipes({"1": "short"}, ["11"])


def test_sum_reachability_matches_all_subfamilies():
    from itertools import combinations
    from study_sum_search import sum_recipes

    patterns = ["11100", "01111", "11010", "11101", "01011"]
    expected = set()
    for n in range(1, len(patterns) + 1):
        for group in combinations(patterns, n):
            expected.add("".join(min(column) for column in zip(*group)))
    all_goals = [f"{i:05b}" for i in range(32)]
    assert set(sum_recipes({p: p for p in patterns}, all_goals)) == expected


def test_inventory_search_checks_ambient_and_requires_complete_lean_profiles():
    from dataclasses import replace
    from types import SimpleNamespace

    from mine_study_profiles import inventory_search
    from topology_by_example.content import load_content

    c = load_content(Path(__file__).parent / "fixtures" / "content")
    del c.spaces["pair"]
    c.slices = {}
    for sid, ambient in [("all", []), ("positive", ["alpha"])]:
        manifest = dict(properties=["alpha", "beta", "gamma"], ambient=ambient,
                        candidate_patterns=["000", "001", "110", "111"], witnesses=[{"pattern": "110"}])
        c.slices[sid] = SimpleNamespace(sparse=SimpleNamespace(manifest=manifest))
    assert inventory_search(c)["recipes"] == {"all": {}, "positive": {}}
    fresh = load_content(Path(__file__).parent / "fixtures" / "content")
    del fresh.spaces["pair"]
    fresh.slices = c.slices
    c = fresh
    for space in c.spaces.values():
        for key, value in space.values.items():
            if value.status == "proved":
                space.values[key] = replace(value, status="lean")
    for key, theorem in c.theorems.items():
        if theorem.status == "proved":
            c.theorems[key] = replace(theorem, status="lean")
    result = inventory_search(c)
    assert result["searched"] == 6
    assert result["recipes"]["all"]["000"] == "sum(s001, s110)"
    assert "000" not in result["recipes"]["positive"]
    assert "110" not in result["recipes"]["all"]
