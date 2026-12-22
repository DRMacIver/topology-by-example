"""Tests for the combinations of properties of ZFC universes."""

import importlib.util
import itertools
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
spec = importlib.util.spec_from_file_location("universe_rows", ROOT / "tools/universe_rows.py")
tool = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tool)

DATA = {
    "classes": [
        {"code": "P", "tier": "exact"},
        {"code": "Q", "tier": "exact"},
        {"code": "S", "tier": "further"},
        {"tier": "uncoded"},
    ],
    "rules": [
        {"rule": "hypothesis => Q", "kind": "lean"},
        {"rule": "~S => ~Q", "kind": "ordinary"},
    ],
    "recorded": [],
}
EXTRA = {
    "principles": [{"code": "U"}, {"code": "W"}],
    "aliases": {"hypothesis": "~P"},
    "bundles": {"both": "U, W"},
    "rules": [{"rule": "both => ~S", "kind": "paper"}],
}


def holds(clause, point):
    return any(point[name] is value for name, value in clause)


@pytest.mark.parametrize("level, clauses", [("lean", 1), ("ordinary", 2), ("paper", 3)])
def test_counts_agree_with_enumeration(level, clauses):
    universe = tool.Universe(level, DATA, EXTRA)
    assert len(universe.clauses) == clauses
    points = [
        point
        for values in itertools.product((False, True), repeat=5)
        for point in [dict(zip(universe.names, values, strict=True))]
        if all(holds(clause, point) for clause in universe.clauses)
    ]
    assert universe.count() == len(points)
    assert universe.count(names=["P", "Q", "S"]) == len({(p["P"], p["Q"], p["S"]) for p in points})
    assert universe.rows == [{"P": False, "Q": True}, {"P": True, "Q": False}, {"P": True, "Q": True}]


def test_closure_and_names():
    universe = tool.Universe("paper", DATA, EXTRA)
    assert universe.close({"P": False, "U": True}) == {
        "P": False, "Q": True, "S": True, "U": True, "W": False,
    }
    with pytest.raises(ValueError, match="contradict"):
        universe.close({"P": False, "S": False})
    with pytest.raises(ValueError, match="unknown property"):
        universe.literals("nothing")
    assert tool.implication(frozenset({("P", False), ("Q", True)})) == "P => Q"


@pytest.mark.integration
def test_recorded_data():
    ordinary, paper = tool.Universe("ordinary"), tool.Universe("paper")
    _, exact = tool.properties.allowed_assignments(ordinary.data)
    # The rules on the further properties exclude no assignment to the exact ones.
    for universe in (ordinary, paper):
        assert {tuple(row.values()) for row in universe.rows} == set(exact)
        # Every model satisfies the rules.
        assert universe.models
    assert paper.count(names=paper.properties) <= ordinary.count(names=paper.properties)
