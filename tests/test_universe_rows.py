"""Tests for the combinations of properties of ZFC universes."""

import importlib.util
import itertools
import re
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


def remaining(capsys, questions, variants=()):
    universe = tool.Universe("paper", DATA, EXTRA | {"open": questions, "variants": list(variants)})
    # Leave the library's models out: only the variants count here.
    universe.data = DATA
    with pytest.MonkeyPatch.context() as patch:
        patch.setattr("topology_by_example.forcing_discovery.FORCING_MODELS", ())
        patch.setattr(tool.properties, "lean_theorems", dict)
        assert tool.remaining(universe, None) == 0
    return int(capsys.readouterr().out.splitlines()[1].split()[0])


def test_open_questions(capsys):
    question = {"values": "P, S", "realise": 30, "exclude": 40, "log": "notes", "stops": "a lemma"}
    total = tool.Universe("paper", DATA, EXTRA).count(names=["P", "Q", "S"])
    assert remaining(capsys, []) == total
    assert remaining(capsys, [question]) == total - 2
    variant = {"id": "v", "values": "~P, S", "kind": "paper"}
    assert remaining(capsys, [question], [variant]) == total - 3
    with pytest.raises(ValueError, match="not recorded in full"):
        remaining(capsys, [question | {"exclude": 10}])
    with pytest.raises(ValueError, match="is excluded"):
        remaining(capsys, [question | {"values": "~P, ~S"}])
    with pytest.raises(ValueError, match="realises"):
        remaining(capsys, [question], [variant | {"values": "P, Q, S"}])


@pytest.mark.integration
def test_named_theorems_exist():
    """Each rule counted as proved in Lean names a declaration of the library."""
    import yaml

    table = yaml.safe_load(tool.THEOREMS.read_text())
    names = {item["theorem"] for item in table["rules"] + table["joint"] + table["translations"]}
    source = "\n".join(
        path.read_text()
        for folder in ("Axioms", "Theorems", "OpenProblems/Resolved", "Forcing")
        for path in (ROOT / "lean/TopologyByExample" / folder).rglob("*.lean")
    )
    declared = set(re.findall(r"theorem (?:[\w.]+\.)?(\w+)", source))
    assert {name for name in names if name.split(".")[-1] not in declared} == set()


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
