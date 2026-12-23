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


def test_triple_gaps(monkeypatch, capsys):
    import csv

    import universe_implications as audit

    monkeypatch.setattr("topology_by_example.forcing_discovery.FORCING_MODELS", ())
    monkeypatch.setattr(tool.properties, "lean_theorems", dict)
    extra = EXTRA | {"variants": [
        {"id": "first", "kind": "lean", "values": "P, Q"},
        {"id": "second", "kind": "lean", "values": "P, S"},
        {"id": "third", "kind": "lean", "values": "Q, S"},
        {"id": "full", "kind": "paper", "values": "P, Q, S"},
    ]}
    u = tool.Universe("lean", DATA, extra)
    table = audit.triple_table(u)
    assert len(table) == 8
    # U and W have no effect on these counts. In particular S is free at this level.
    assert sum(t.count for t in table) == 6
    assert all(t.count == int(dict(t.pattern)["P"] or dict(t.pattern)["Q"]) for t in table)
    audit.write_triples(table, gaps=True)
    rows = list(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert len(rows) == 6
    row = next(r for r in rows if (r["a"], r["b"], r["c"]) == ("P", "Q", "S"))
    assert [row[p] for p in ("ab_model", "ac_model", "bc_model")] == ["first", "second", "third"]
    assert row["status"] == "undetermined"
    assert audit.triple_table(u, further=True) == []
    # At ordinary level Q implies S, so the first record now witnesses the whole triple.
    later = audit.triple_table(tool.Universe("paper", DATA, extra))
    full = next(t for t in later if t.pattern == tuple(u.literals("P, Q, S")))
    assert full.witness == ("witnessed", "ordinary", "first")


def test_conditional_count(monkeypatch, capsys):
    u = tool.Universe("lean", DATA, EXTRA)
    monkeypatch.setattr(tool, "Universe", lambda _: u)
    assert tool.main(["count", "--assume", "~P"]) == 0
    result = capsys.readouterr().out
    assert "1 assignments to the 2 exact properties" in result
    assert "2 assignments to the 3 topological properties" in result
    with pytest.raises(SystemExit):
        tool.main(["targets", "--assume", "~P"])


@pytest.mark.integration
def test_signed_universe_table():
    from collections import Counter

    import universe_implications as audit

    u = tool.Universe("paper")
    pairs, triples = audit.audit(u, triples=True)
    assert len(pairs) == 1404
    assert Counter((f.status, f.level) for f in pairs.values()) == {
        ("implied", "lean"): 84, ("refuted", "lean"): 1216,
        ("refuted", "checked"): 52,
        ("refuted", "paper"): 5, ("undetermined", ""): 47,
    }
    assert len(triples) == 83
    assert all(f.level == "lean" for f in triples.values())
    assert {tool.implication(audit.negate(p)) for p in triples
            if all(n not in u.exact for n, _ in p)} == {
                "A, F => B", "A, J => B", "Al, T => ~V", "Mp, T => ~V",
            }
    assert pairs[tuple(u.literals("~Co, K"))].level == "lean"
    assert pairs[tuple(u.literals("K, ~Tr"))].level == "lean"
    assert pairs[tuple(u.literals("~A, Tr"))].level == "lean"
    lean = tool.Universe("lean", u.data, u.extra)
    assert lean.count(names=lean.properties) == 55216
    assert lean.count(lean.literals("S2"), lean.properties) == 43688
    assert lean.count(lean.literals("~P2"), lean.properties) == 51190
    assert lean.count(lean.literals("S2, C, V, T"), lean.properties) == 0
    assert lean.close({"M": False})["LP"]
    assert lean.close({"CL": True})["LC"]
    assert lean.close({"CV": True})["LC"]
    assert lean.close({"M": False, "Hp": True})["E"]
    model10, = [m for name, m in lean.realised.items() if "exists_ctm_model10_splitting_power" in name]
    assert all(model10[p] for p in ("S2", "P2", "C", "Co", "K"))
    assert model10["T"] is False
    table = audit.triple_table(u)
    assert Counter(t.witness.level or t.witness.status for t in table) == {
        "lean": 15390, "ordinary": 12, "checked": 1546, "paper": 153,
        "excluded": 3629, "undetermined": 2670,
    }
    gaps = [t for t in table if t.witness.status == "undetermined"]
    assert sum(all(p.level for p in t.pairs) for t in gaps) == 939
    assert sum(all(p.level == "lean" for p in t.pairs) for t in gaps) == 416
    by_pattern = {tool.show(t.pattern): t for t in table}
    for pattern in ("~M, ~E, Hp", "~M, ~J, Hp"):
        assert by_pattern[pattern].count == 0
        assert all(p.level == "lean" for p in by_pattern[pattern].pairs)
    for premise in ("M", "Hu", "~D", "C"):
        witness = by_pattern[f"{premise}, O, ~Hp"].witness
        assert witness.level == "lean"
        assert "exists_ctm_coveredNodes_largeTowerNumber" in witness.evidence
    node_models = {k: m for k, m in lean.realised.items() if "PnRows.exists_ctm_coveredNodes_" in k}
    assert len(node_models) == 3
    assert {(m["C"], m["D"]) for m in node_models.values()} == {
        (True, False), (False, False), (False, True),
    }
    for m in node_models.values():
        assert all(m[p] for p in ("M", "Hu", "O", "LC", "CV", "C2"))
        assert all(m[p] is False for p in ("L", "Hp", "E"))
    for pattern in ("J, V, ~F", "C, ~O, ~T", "O, V, ~Hp", "O, ~Hp, Tr", "~T, ~V, ~Tr"):
        assert by_pattern[pattern].witness.level == "lean"
    mixed = by_pattern["~D, ~T, ~V"].witness
    assert mixed.level == "lean"
    assert "exists_ctm_martin_towerFamily_dominating" in mixed.evidence
    for pattern in ("~D, ~C, V", "C, V, ~Mp", "L, V, F"):
        assert by_pattern[pattern].witness.level == "lean"


@pytest.mark.integration
def test_former_draft_witnesses_hold_jointly():
    """Require all the old signs from one theorem, even for models with the same profile."""
    lean = tool.Universe("lean")
    martin = "~BN, ~X, ~D, C, Hu, Me, R, M, ~E, ~Z, Co, O, ~Pa, ~C2, ~TC, L, N, K, V, ~T, SL, ~I, ~Mp"
    tree = "~D, Hu, R, WB, S2, P2, SL, ~Mp, V, SE, ~UC"
    for theorem, signs in {
        "exists_martin_columns": martin,
        "exists_martin_columns_nsv": martin + ", NT, NS, NM, ~J",
        "exists_sigma_columns_nsv": "C, ~O, NS, S2, P2, SL, ~Mp, V, ~J",
        "exists_tree_columns": tree + ", ~O",
        "exists_ctm_coherent_splittingColumns": tree + ", L, F, Hp",
        "exists_ctm_martin_towerFamily_dominating": "Co, S2, P2, SL, ~Mp, TF",
        "realised_sacks_towerFamily_ultrafilterTower": "C2, ~X, ~Me, ~M, ~O, PT, TF, ~T, ~V, ~Tr",
        "exists_ctm_coveredNodes_qset_largeSplitting":
            "~BN, ~X, ~D, ~C, ~Hu, Me, R, M, ~E, ~Z, O, ~Pa, ~Co, ~L, LC",
    }.items():
        row, = [m for name, m in lean.realised.items() if f".{theorem} (" in name]
        assert all(row[p] is value for p, value in lean.literals(signs)), theorem


def test_functions_preserve_auxiliary_constraints(monkeypatch):
    """The fifth record forces P = Q without fixing either one, so it refutes XOR."""
    from universe_functions import Equation, Search, essential

    monkeypatch.setattr("topology_by_example.forcing_discovery.FORCING_MODELS", ())
    rows = {
        "00": {"P": False, "Q": False, "S": False},
        "01": {"P": False, "Q": True, "S": True},
        "10": {"P": True, "Q": False, "S": True},
    }
    monkeypatch.setattr(tool.properties, "lean_theorems", lambda: rows)
    rules = [{"rule": rule, "kind": "lean"} for rule in ("U, P => Q", "U, Q => P")]

    def search():
        return Search(tool.Universe("lean", DATA | {"rules": []}, EXTRA | {"rules": rules}))

    xor = Equation("S", ("P", "Q"), "0110")
    partial = search()
    assert xor not in partial.equations(2)
    assert xor in partial.equations(2, partial=True)
    assert list(partial.evidence(xor))[-1] == ("?", "", 1)
    rows["11"] = {"P": True, "Q": True, "S": False}
    assert xor in search().equations(2)
    rows["fifth"] = {"U": True, "S": True}
    assert xor not in search().equations(2, partial=True)
    assert essential("01-0")
    assert not essential("0--1")
    assert not essential("0011")


@pytest.mark.integration
def test_universe_functions():
    from collections import Counter

    from universe_functions import Equation, Search

    search = Search(tool.Universe("paper"))
    partial = [eq for k in range(1, 4) for eq in search.equations(k, partial=True)]
    assert Counter(len(eq.inputs) for eq in partial) == {1: 2, 2: 27, 3: 960}
    full = [eq for k in range(1, 5) for eq in search.equations(k)]
    assert Counter(len(eq.inputs) for eq in full) == {1: 2, 2: 6, 3: 7}
    assert set(full) == {eq for eq in partial if all(level != "?" for level, _, _ in search.evidence(eq))}
    law = Equation("L", ("M", "O", "Hp"), "00000001")
    assert law in full
    assert [level for level, _, _ in search.evidence(law)] == ["lean"] * 8
    assert [n for _, _, n in search.evidence(law)] == [0] * 6 + [11592, 11592]
    rival = Equation("K", ("N", "Hp"), "0001")
    assert rival in full
    both = law.mask(search.masks) & rival.mask(search.masks)
    assert not both & search.completions["gently-qset-narrow-notree"]
    guarded = Equation("K", ("Hu", "N", "Hp"), "00000001")
    other = Equation("K", ("Hu", "L", "N"), "00000001")
    assert guarded in partial and other in full
    assert list(search.evidence(guarded))[3] == ("?", "", 0)
    together = law.mask(search.masks) & guarded.mask(search.masks)
    assert together == law.mask(search.masks) & other.mask(search.masks)
    assert together.bit_count() == 22232
    together &= Equation("N", ("C", "A"), "0111").mask(search.masks)
    assert together.bit_count() == 12512
    assert all(together & c for c in search.completions.values())
    groups = search.largest([eq for eq in full if eq.output != "BN"])
    assert [len(g) for g in groups] == [8] * 3
    assert all(rival in g and law not in g for g in groups)

    # A certificate for arbitrary arity. Except for BN each bit can flip
    # alone. Determining BN needs I and at least one of D, Pa, Me and M.
    masks = search.masks
    size = (masks["BN", True] | masks["BN", False]).bit_count()
    columns = [masks[p, True].to_bytes((size + 7) // 8, "little") for p in search.properties]
    points = {
        sum(((col[i // 8] >> (i % 8)) & 1) << j for j, col in enumerate(columns))
        for i in range(size)
    }

    def can_flip(*names):
        delta = sum(1 << search.properties.index(p) for p in names)
        return any(point ^ delta in points for point in points)

    assert all(can_flip(p) for p in search.properties if p != "BN")
    assert can_flip("BN", "I")
    assert can_flip("BN", "D", "Pa", "Me", "M")
    assert {eq for eq in partial if eq.mask(masks).bit_count() == size} == {
        Equation("BN", (p, "I"), table)
        for p, table in [("D", "0001"), ("Pa", "0001"), ("Me", "0100"), ("M", "0100")]
    }
