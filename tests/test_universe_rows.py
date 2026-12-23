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


def test_signed_implications(monkeypatch, capsys):
    import csv

    import universe_implications as audit

    monkeypatch.setattr("topology_by_example.forcing_discovery.FORCING_MODELS", ())
    monkeypatch.setattr(tool.properties, "lean_theorems", dict)
    extra = EXTRA | {
        "variants": [
            {"id": "one", "kind": "lean", "values": "P, ~Q"},
            {"id": "two", "kind": "lean", "values": "P, S"},
            {"id": "three", "kind": "paper", "checked": True, "values": "~P, S"},
        ],
        "recorded": [{"property": "S", "holds": ["one"], "kind": "lean"}],
    }
    lean = tool.Universe("lean", DATA, extra)
    pairs, _ = audit.audit(lean)
    assert len(pairs) == 12
    # Neither the unknown S of the first model nor the unknown Q of the second
    # may be filled in using a separate theorem, even one with a matching name.
    assert pairs[tuple(lean.literals("~Q, S"))].status == "undetermined"
    assert pairs[tuple(lean.literals("~P, ~Q"))].status == "implied"
    assert pairs[tuple(lean.literals("P, ~Q"))] == ("refuted", "lean", "one")
    paper, _ = audit.audit(tool.Universe("paper", DATA, extra))
    assert paper[tuple(lean.literals("~Q, S"))] == ("refuted", "ordinary", "one")
    assert paper[tuple(lean.literals("~P, S"))] == ("refuted", "checked", "three")
    assert paper[tuple(lean.literals("~P, ~S"))].level == "ordinary"
    audit.write_pairs(paper)
    result = list(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert len(result) == 24
    directions = {(r["premise"], r["conclusion"]): r["rules_or_model"] for r in result}
    assert directions["~P", "S"] == directions["~S", "P"] == "~P => Q | Q => S"


def test_minimal_triples(monkeypatch):
    import universe_implications as audit

    monkeypatch.setattr("topology_by_example.forcing_discovery.FORCING_MODELS", ())
    monkeypatch.setattr(tool.properties, "lean_theorems", dict)
    u = tool.Universe("lean", DATA, EXTRA | {"theorems": [
        {"rule": "P, Q => U"}, {"rule": "U => S"},
    ]})
    _, triples = audit.audit(u, triples=True)
    assert list(triples) == [tuple(u.literals("P, Q, ~S"))]


@pytest.mark.integration
def test_signed_universe_table():
    from collections import Counter

    import universe_implications as audit

    u = tool.Universe("paper")
    pairs, triples = audit.audit(u, triples=True)
    assert len(pairs) == 1404
    assert Counter((f.status, f.level) for f in pairs.values()) == {
        ("implied", "lean"): 84, ("refuted", "lean"): 1209,
        ("refuted", "checked"): 59,
        ("refuted", "paper"): 5, ("undetermined", ""): 47,
    }
    assert len(triples) == 81
    assert all(f.level == "lean" for f in triples.values())
    assert {tool.implication(audit.negate(p)) for p in triples
            if all(n not in u.exact for n, _ in p)} == {
                "A, F => B", "A, J => B", "Al, T => ~V", "Mp, T => ~V",
            }
    assert pairs[tuple(u.literals("~Co, K"))].level == "lean"
    assert pairs[tuple(u.literals("K, ~Tr"))].level == "lean"
    assert pairs[tuple(u.literals("~A, Tr"))].level == "lean"
    lean = tool.Universe("lean", u.data, u.extra)
    assert lean.count(names=lean.properties) == 55552
    model10, = [m for name, m in lean.realised.items() if "exists_ctm_model10_splitting_power" in name]
    assert all(model10[p] for p in ("S2", "P2", "C", "Co", "K"))
    assert model10["T"] is False
