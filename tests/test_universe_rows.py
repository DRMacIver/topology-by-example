"""Tests for the combinations of properties of ZFC universes (``topology_by_example.universes``)."""

import csv
import itertools
import random
import re
from collections import Counter
from dataclasses import replace
from io import StringIO

import pytest
from pysat.card import CardEnc
from pysat.solvers import Solver

from topology_by_example import REPO_ROOT
from topology_by_example import universes as tool
from topology_by_example.lean_index import parse_lean_file
from topology_by_example.universe_basis import basis
from topology_by_example.universe_matrix import Matrix, ModelEvidence
from topology_by_example.universe_pairs import PairTable
from topology_by_example.universes import Equation, Search, Tables, Universe, negate

LEAN = REPO_ROOT / "lean" / "TopologyByExample"

TABLES = Tables(
    classes=[
        {"code": "P", "tier": "exact"},
        {"code": "Q", "tier": "exact"},
        {"code": "S", "tier": "further"},
        {"tier": "uncoded"},
    ],
    principles=[{"code": "U"}, {"code": "W"}],
    aliases={"hypothesis": "~P"},
    bundles={"both": "U, W"},
    theorems=[{"rule": "hypothesis => Q", "theorem": "first"}],
    rules=[
        {"rule": "~P => Q", "kind": "lean"},
        {"rule": "~S => ~Q", "kind": "ordinary"},
        {"rule": "both => ~S", "kind": "paper"},
    ],
)


def special(**profiles):
    """Models from one theorem each, given by their values of the exact properties."""
    return {"special": [{"lean": f"Name.{name}", "values": values} for name, values in profiles.items()]}


def joint(**models):
    """Models whose theorem gives an arbitrary conjunction of signed properties."""
    return [{"theorem": name, "also": tool.show(values.items())} for name, values in models.items()]


def holds(clause, point):
    return any(point[name] is value for name, value in clause)


def allowed(universe):
    """Every assignment obeying the clauses, by brute force."""
    points = (dict(zip(universe.names, values, strict=True))
              for values in itertools.product((False, True), repeat=len(universe.names)))
    return [point for point in points if all(holds(clause, point) for clause in universe.clauses)]


def restrictions(points, names):
    return {tuple(point[name] for name in names) for point in points}


@pytest.mark.parametrize("level, clauses", [("lean", 1), ("ordinary", 2), ("paper", 3)])
def test_counts_agree_with_enumeration(level, clauses):
    universe = Universe(level, TABLES)
    assert len(universe.clauses) == clauses
    points = allowed(universe)
    assert universe.count() == len(points)
    assert universe.count(names="PQS") == len(restrictions(points, "PQS"))
    assert universe.count(names="PQ") == 3


@pytest.mark.parametrize("seed", range(30))
def test_solver_agrees_with_enumeration(seed):
    """Random clauses in seven variables: each use of the solver and the counter against a full list."""
    rng = random.Random(seed)

    def pattern(size):
        return ", ".join(rng.choice(("", "~")) + name for name in rng.sample("PQRSTUV", size))

    universe = Universe("lean", Tables(
        classes=[{"code": c, "tier": "exact" if c in "PQR" else "further"} for c in "PQRST"],
        principles=[{"code": "U"}, {"code": "V"}],
        theorems=[{"rule": f"{pattern(rng.randint(1, 2))} => {pattern(1)}"} for _ in range(rng.randint(3, 9))],
    ))
    points = allowed(universe)
    names = universe.properties
    assert universe.count() == len(points)
    assert universe.count(names=names) == len(restrictions(points, names))
    # Include exclusions obtained by resolving through both hidden variables.
    projection = basis(universe, names)
    possible = {frozenset((n, p[n]) for n in names) for p in points}
    minimal = set()
    for k in range(len(names) + 1):
        for p in tool.patterns(names, k):
            forbidden = frozenset(p)
            if not any(forbidden <= q for q in possible) and not any(d <= forbidden for d in minimal):
                minimal.add(forbidden)
    assert {negate(c) for c in projection.primes} == minimal
    for name in "STUV":
        both = [{p[:3] for p in restrictions(points, ["P", "Q", "R", name]) if p[3] is value} for value in (True, False)]
        assert universe.undetermined(name) == len(both[0] & both[1])
    for size in (0, 1, 3):
        for found, number in tool.pattern_counts(universe, names, size).items():
            inside = [p for p in points if all(p[name] is value for name, value in found)]
            assert number == len(restrictions(inside, names))
    for known in ({}, {"P": True}, {"Q": False, "U": True}, {"R": True, "S": False}):
        inside = [p for p in points if p.items() >= known.items()]
        assert universe.allows(known.items()) is bool(inside)
        if inside:
            assert universe.close(known) == dict(set.intersection(*(set(p.items()) for p in inside)))
        else:
            with pytest.raises(ValueError, match="contradict"):
                universe.close(known)


def test_closure_and_names():
    universe = Universe("paper", TABLES)
    assert universe.close({"P": False, "U": True}) == {
        "P": False, "Q": True, "S": True, "U": True, "W": False,
    }
    with pytest.raises(ValueError, match="contradict"):
        universe.close({"P": False, "S": False})
    with pytest.raises(ValueError, match="unknown property"):
        universe.literals("nothing")
    assert tool.implication(frozenset({("P", False), ("Q", True)})) == "P => Q"
    assert universe.assignment({"P": False}) == {"P": False, "Q": True}
    with pytest.raises(ValueError, match="leaves Q open"):
        universe.assignment({"P": True})


def test_undecided():
    """The four numbers for each variable, against the same question asked of each combination."""
    models = joint(one={"P": True, "Q": True, "S": True}, two={"P": True, "Q": True, "S": False},
                   three={"P": True, "Q": False, "U": True}, four={"Q": True, "U": False})
    universe = Universe("lean", replace(TABLES, joint=models))
    points = allowed(universe)
    for name, numbers in tool.undecided(universe).items():
        expected = [0, 0, 0, 0]
        for row in restrictions(points, "PQ"):
            values = {p[name] for p in points if (p["P"], p["Q"]) == row}
            seen = {m[name] for m in universe.realised.values() if name in m and (m.get("P"), m.get("Q")) == row}
            expected[0 if len(values) == 1 else 3 - len(seen)] += 1
        assert list(numbers) == expected


def test_labels():
    """A rule is labelled as proved in Lean exactly if it follows from the named theorems."""
    assert tool.mislabelled(TABLES) == []
    wrong = [{"rule": "~Q => P", "kind": "paper"}, {"rule": "Q => S", "kind": "lean"}]
    assert tool.mislabelled(replace(TABLES, rules=wrong)) == [
        "~Q => P is labelled paper, but the named theorems prove it",
        "Q => S is labelled lean, but the named theorems do not prove it",
    ]


def test_classification():
    classes = [{"id": "a", "equivalent": "0001 0002"}, {"id": "b", "related": "0003", "negation": "0001"}]
    tables = replace(TABLES, classes=classes, unclassified=[{"date": "2026-12-26", "entries": "0004 0002"}])
    errors, summary = tool.classification(tables, {f"TBE-OP-{n}" for n in ("0001", "0002", "0004", "0005")})
    assert errors == [
        "TBE-OP-0001 is in both a and b",
        "TBE-OP-0002 is in both a and the unclassified entries of 2026-12-26",
        "TBE-OP-0005 is missing",
        "TBE-OP-0003 is no longer covered (b)",
    ]
    assert summary == ["3 entries in 2 classes",
                       "2 entries of 2026-12-26 wait for a class: TBE-OP-0004 TBE-OP-0002"]


def remaining(capsys, questions, variants=()):
    tables = replace(TABLES, open=questions, variants=list(variants))
    assert tool.main(["remaining"], tables) == 0
    return int(capsys.readouterr().out.splitlines()[1].split()[0])


def test_open_questions(capsys):
    question = {"values": "P, S", "log": "notes", "stops": "a lemma"}
    total = Universe("paper", TABLES).count(names=["P", "Q", "S"])
    assert remaining(capsys, []) == total
    assert remaining(capsys, [question]) == total - 2
    variant = {"id": "v", "values": "~P, S", "kind": "paper"}
    assert remaining(capsys, [question], [variant]) == total - 3
    with pytest.raises(ValueError, match="not recorded in full"):
        remaining(capsys, [question | {"log": ""}])
    with pytest.raises(ValueError, match="is excluded"):
        remaining(capsys, [question | {"values": "~P, ~S"}])
    with pytest.raises(ValueError, match="realises"):
        remaining(capsys, [question], [variant | {"values": "P, Q, S"}])


def test_signed_implications(capsys):
    tables = replace(
        TABLES,
        joint=[{"theorem": "one", "also": "P, ~Q"}, {"theorem": "two", "also": "P, S"}],
        variants=[{"id": "three", "kind": "paper", "checked": True, "values": "~P, S"}],
        recorded=[{"property": "S", "holds": ["one"], "kind": "lean"}],
    )
    lean = Universe("lean", tables)
    pairs, _ = tool.audit(lean)
    assert len(pairs) == 12
    # Neither the unknown S of the first model nor the unknown Q of the second
    # may be filled in using a separate theorem, even one with a matching name.
    assert pairs[tuple(lean.literals("~Q, S"))].status == "undetermined"
    assert pairs[tuple(lean.literals("~P, ~Q"))].status == "implied"
    assert pairs[tuple(lean.literals("P, ~Q"))] == tool.Finding("refuted", "lean", "one")
    paper, _ = tool.audit(Universe("paper", tables))
    assert paper[tuple(lean.literals("~Q, S"))] == tool.Finding("refuted", "ordinary", "one")
    assert paper[tuple(lean.literals("~P, S"))] == tool.Finding("refuted", "checked", "three")
    assert paper[tuple(lean.literals("~P, ~S"))].level == "ordinary"
    tool.write_pairs(paper)
    result = list(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert len(result) == 24
    directions = {(r["premise"], r["conclusion"]): r["rules_or_model"] for r in result}
    assert directions["~P", "S"] == directions["~S", "P"] == "~P => Q | Q => S"


def test_supercompact_is_explicit_and_used_only_when_needed(capsys):
    u = Universe("lean", replace(TABLES, joint=[
        {"theorem": "strong", "also": "P, Q, S", "supercompact": True},
        {"theorem": "weak", "also": "P, Q"},
    ]))
    assert u.witness(u.literals("P, Q")) == "weak"
    pairs, _ = tool.audit(u)
    tool.write_pairs(pairs)
    rows = {(r["premise"], r["conclusion"]): r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert rows["P", "~Q"]["large_cardinal"] == ""
    assert rows["P", "~S"]["large_cardinal"] == "supercompact cardinal"
    assert rows["~P", "Q"]["large_cardinal"] == ""
    tool.write_triples(tool.triple_table(u))
    first = next(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert first["model"] == "strong"
    assert first["large_cardinal"] == "supercompact cardinal"
    assert first["ab_model"] == "weak"
    assert first["ab_large_cardinal"] == ""
    assert first["ac_large_cardinal"] == first["bc_large_cardinal"] == "supercompact cardinal"


def test_informal_witnesses_keep_their_own_assumptions():
    tables = replace(TABLES, library={"one": {"hypothesis": "T"}},
                     library_assumptions={"one": "supercompact cardinal"}, variants=[
                         {"id": "two", "values": "P, ~Q, S", "kind": "paper",
                          "large_cardinal": "inaccessible cardinal"},
                         {"id": "three", "values": "P, Q, S", "kind": "paper"},
                     ])
    u = Universe("paper", tables)
    pairs, _ = tool.audit(u)
    assert pairs[tuple(u.literals("~P, S"))] == tool.Finding("refuted", "ordinary", "one", "supercompact cardinal")
    assert pairs[tuple(u.literals("~Q, S"))] == tool.Finding("refuted", "paper", "two", "inaccessible cardinal")
    assert pairs[tuple(u.literals("P, S"))] == tool.Finding("refuted", "paper", "three")
    with pytest.raises(ValueError, match="invalid large cardinal"):
        _ = Universe("paper", replace(tables, variants=[tables.variants[0] | {"large_cardinal": True}])).realised


def test_minimal_triples():
    u = Universe("lean", replace(TABLES, theorems=[{"rule": "P, Q => U"}, {"rule": "U => S"}]))
    _, triples = tool.audit(u, triples=True)
    assert list(triples) == [tuple(u.literals("P, Q, ~S"))]


def test_triple_gaps(capsys):
    tables = replace(
        TABLES,
        joint=[{"theorem": "first", "also": "P, Q"},
               {"theorem": "second", "also": "P, S"},
               {"theorem": "third", "also": "Q, S"}],
        variants=[{"id": "full", "kind": "paper", "values": "P, Q, S"}],
    )
    u = Universe("lean", tables)
    table = tool.triple_table(u)
    assert len(table) == 8
    # U and W have no effect on these counts. In particular S is free at this level.
    assert sum(t.count for t in table) == 6
    assert all(t.count == int(dict(t.pattern)["P"] or dict(t.pattern)["Q"]) for t in table)
    tool.write_triples(table, gaps=True)
    rows = list(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert len(rows) == 6
    row = next(r for r in rows if (r["a"], r["b"], r["c"]) == ("P", "Q", "S"))
    assert [row[p] for p in ("ab_model", "ac_model", "bc_model")] == ["first", "second", "third"]
    assert row["status"] == "undetermined"
    assert tool.triple_table(u, further=True) == []
    # At ordinary level Q implies S, so the first record now witnesses the whole triple.
    later = tool.triple_table(Universe("paper", tables))
    full = next(t for t in later if t.pattern == tuple(u.literals("P, Q, S")))
    assert full.witness == tool.Finding("witnessed", "ordinary", "first")


def test_commands(capsys):
    assert tool.main(["count", "--level", "lean", "--assume", "~P"], TABLES) == 0
    result = capsys.readouterr().out
    assert "1 assignments to the 2 exact properties" in result
    assert "2 assignments to the 3 topological properties" in result
    with pytest.raises(SystemExit):
        tool.main(["targets", "--assume", "~P"], TABLES)
    assert tool.main(["unproved", "--level", "ordinary"], TABLES) == 0
    assert capsys.readouterr().out == "Q => S\n"


def test_functions_preserve_auxiliary_constraints():
    """The fifth record forces P = Q without fixing either one, so it refutes XOR."""
    rows = {
        "00": {"P": False, "Q": False, "S": False},
        "01": {"P": False, "Q": True, "S": True},
        "10": {"P": True, "Q": False, "S": True},
    }
    theorems = [{"rule": "U, P => Q"}, {"rule": "U, Q => P"}]

    def search():
        return Search(Universe("lean", replace(TABLES, theorems=theorems, joint=joint(**rows))))

    xor = Equation("S", ("P", "Q"), "0110")
    partial = search()
    assert xor not in partial.equations(2)
    assert xor in partial.equations(2, partial=True)
    assert list(partial.evidence(xor))[-1] == ("?", "", 1)
    rows["11"] = {"P": True, "Q": True, "S": False}
    assert xor in search().equations(2)
    rows["fifth"] = {"U": True, "S": True}
    assert xor not in search().equations(2, partial=True)
    assert not search().fits([xor], "fifth")
    assert tool.essential("01-0")
    assert not tool.essential("0--1")
    assert not tool.essential("0011")


def test_basis_certificate():
    u = Universe("lean", TABLES)
    result = basis(u, u.properties)
    assert len(result.clauses) == len(result.obstructions) == 1
    with pytest.raises(ValueError, match="more assignments"):
        replace(result, clauses=[]).verify(u, u.properties)
    with pytest.raises(ValueError, match="two obstructions"):
        replace(result, obstructions=result.obstructions * 2).verify(u, u.properties)


def test_directed_implications(capsys):
    tables = Tables(
        classes=[{"code": "P", "tier": "exact"},
                 *({"code": s, "tier": "further"} for s in "ABCD")],
        theorems=[{"rule": "A => P", "theorem": "first"}, {"rule": "P => B", "theorem": "second"}],
        joint=[{"theorem": "conditional", "also": "A, ~C, ~D", "supercompact": True},
               {"theorem": "ordinary", "also": "A, ~C"},
               {"theorem": "other", "also": "C"}],
        variants=[{"kind": "lean", "id": "summary", "values": "B, ~A"}],
    )
    with pytest.raises(ValueError, match="Lean evidence"):
        PairTable(Universe("ordinary", tables))
    assert tool.main(["pairs", "--csv"], tables) == 0
    rows = {(r["premise"], r["conclusion"]): r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert set(rows) == set(itertools.permutations("ABCD", 2))
    assert rows["A", "B"]["status"] == "implied"
    assert set(rows["A", "B"]["rules"].split(" | ")) == {"first", "second"}
    assert rows["B", "A"]["status"] == "undetermined"
    assert rows["C", "D"]["status"] == "undetermined"
    # The conditional record on its own would give a smaller cover, but would
    # introduce an unnecessary hypothesis for the implication from B to C.
    assert rows["B", "C"]["countermodel"] == "ordinary"
    assert not rows["B", "C"]["large_cardinal"]
    assert rows["A", "D"]["countermodel"] == "conditional"
    assert rows["A", "D"]["large_cardinal"] == "supercompact cardinal"
    assert tool.main(["pairs"], tables) == 0
    assert "`conditional` (supercompact cardinal)" in capsys.readouterr().out
    assert tool.main(["pairs", "--signed", "--csv"], tables) == 0
    signed = {r["pattern"]: r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert signed["A, ~D"]["large_cardinal"] == "supercompact cardinal"
    assert signed["A, ~C"]["model"] == "ordinary"
    assert not signed["A, ~C"]["large_cardinal"]
    assert signed["~A, B"]["status"] == "undetermined"
    assert not PairTable(Universe("lean", replace(tables, joint=[]))).models


def test_conditional_pairs(capsys):
    tables = Tables(
        classes=[{"code": "P", "tier": "exact"},
                 *({"code": s, "tier": "further"} for s in "ABCD")],
        principles=[{"code": "H"}, {"code": "U"}],
        aliases={"extra": "~P"},
        theorems=[{"rule": "H => ~P", "theorem": "extra"},
                  {"rule": "~P => D", "theorem": "fixed"},
                  {"rule": "~P, A => B", "theorem": "gain"}],
        joint=joint(before=dict(A=True, B=False),
                    after=dict(H=True, B=True, C=False),
                    alone=dict(P=False, A=True)),
    )
    # The first condition is a signed literal. Adding a second exact variable can
    # also give a minimal conjunction without deciding either endpoint.
    assert PairTable(Universe("lean", tables)).conditions() == {("A", "B"): [(("P", False),)]}
    more = replace(tables, classes=tables.classes + [{"code": "Q", "tier": "exact"}],
                   theorems=tables.theorems + [{"rule": "P, Q, C => B", "theorem": "other"}])
    assert PairTable(Universe("lean", more)).conditions()["C", "B"] == [(("P", True), ("Q", True))]
    assert tool.main(["pairs", "--assume", "extra", "--csv"], tables) == 0
    rows = {(r["premise"], r["conclusion"]): r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert set(rows) == set(itertools.permutations("ABC", 2))
    assert {r["assumed"] for r in rows.values()} == {"~P"}
    assert rows["A", "B"]["status"] == "implied"
    assert rows["A", "B"]["rules"] == "gain"
    assert rows["A", "B"]["unconditional"] == "refuted"
    # The countermodel must establish the hypothesis, even when it follows indirectly.
    assert rows["B", "C"]["countermodel"] == "after"
    assert rows["B", "C"]["rules"] == "extra"
    # The record with A and the record with ¬C have no common witness.
    assert rows["A", "C"]["status"] == "undetermined"
    assert tool.main(["pairs", "--assume", "U,H"], tables) == 0
    result = capsys.readouterr().out
    assert "rules fix D" in result and "No checked model" in result
    assert "A ⇒ B now follows and has a countermodel" in result
    assert tool.main(["pairs", "--assume", "~P,A"], tables) == 0
    assert "Fewer than two" in capsys.readouterr().out
    assert tool.main(["pairs", "--signed", "--assume", "extra", "--csv"], tables) == 0
    signed = {r["pattern"]: r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert len(signed) == 12
    assert signed["A, ~B"]["status"] == "excluded"
    assert signed["A, ~B"]["rules"] == "gain"
    assert signed["A, B"]["model"] == "alone"
    assert signed["A, ~C"]["status"] == signed["~A, ~B"]["status"] == "undetermined"
    assert signed["B, ~C"]["model"] == "after"
    assert tool.main(["pairs", "--signed", "--conditions"], tables) == 1
    assert "--signed" in capsys.readouterr().err
    for bad in ("P,extra", "P,H", "unknown"):
        assert tool.main(["pairs", "--assume", bad], tables) == 1
        assert capsys.readouterr().err


def test_matrix(capsys):
    tables = Tables(
        classes=[{"code": "P", "tier": "exact"},
                 *({"code": s, "tier": "further"} for s in "ABCDEF")],
        principles=[{"code": "U"}, {"code": "W"}],
        combinations=special(row={"P": True}),
        theorems=[{"rule": rule, "theorem": name} for name, rule in (
            ("forced", "P => A, ~B"), ("both", "U, W => F"), ("one", "U => C, D"))],
        joint=[
            {"theorem": "strong", "profile": "row", "also": "C, ~E", "supercompact": True},
            {"theorem": "positive", "profile": "row", "also": "U"},
            {"theorem": "negative", "profile": "row", "also": "W, ~C"},
            {"theorem": "partial", "also": "~D, F"},
        ],
        variants=[{"kind": "lean", "id": "summary", "values": "P, ~D, E, F"}],
    )
    # The two witnesses to U and W do not imply that F is realised, even though
    # an incomplete model and an unchecked summary both mention F.
    with pytest.raises(ValueError, match="Lean evidence"):
        Matrix(Universe("paper", tables))
    lean = Universe("lean", tables)
    assert "summary" not in lean.realised
    p = Matrix(lean).profiles["row"]
    assert [a.symbol for a in p.answers.values()] == ["Y", "N", "±", "+", "−†", "?"]
    assert not p.complete
    assert tool.main(["matrix", "--row", "row", "--csv"], tables) == 0
    rows = {r["property"]: r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert rows["A"]["deduction"] == "forced"
    assert rows["C"]["positive"] == "positive (row)"
    assert rows["C"]["positive_rules"] == "one"
    assert rows["C"]["negative"] == "negative (row)"
    assert rows["E"]["negative_supercompact"] == "true"
    assert rows["F"]["status"] == "unknown"
    assert tool.main(["matrix", "--summary", "--csv"], tables) == 0
    counts = {r.pop("property"): r for r in csv.DictReader(capsys.readouterr().out.splitlines())}
    assert all(sum(map(int, r.values())) == 1 for r in counts.values())
    expected = ["implied", "refuted", "independent", "positive_only", "negative_only_supercompact", "unknown"]
    assert all(counts[k][status] == "1" for k, status in zip("ABCDEF", expected, strict=True))
    assert tool.main(["matrix", "--row", "other"], tables) == 1
    assert "unknown exact profile other" in capsys.readouterr().err


def test_full_matrix(capsys):
    tables = Tables(
        classes=[{"code": "P", "tier": "exact"}, {"code": "Q", "tier": "further"},
                 {"code": "S", "tier": "further"}],
        combinations=special(one={"P": True}, two={"P": False}),
        theorems=[{"rule": "Q => S", "theorem": "step"}],
        joint=[
            {"theorem": "earlier", "profile": "one", "also": "Q, S", "supercompact": True},
            {"theorem": "plain", "profile": "one", "also": "Q"},
            {"theorem": "conditional", "profile": "one", "also": "~S", "supercompact": True},
            # Both signs below have witnesses, but the two claims cannot be combined.
            {"theorem": "left", "profile": "two", "also": "~Q"},
            {"theorem": "right", "profile": "two", "also": "S"},
        ],
    )
    assert tool.main(["matrix", "--full", "--csv"], tables) == 0
    rows = list(csv.DictReader(capsys.readouterr().out.splitlines()))
    assert len(rows) == 2
    assert [(r["profile"], r["exact"], r["further"], r["witness"], r["supercompact"], r["rules"])
            for r in rows] == [
        ("Name.one", "P", "~Q, ~S", "conditional (one)", "true", "step"),
        ("Name.one", "P", "Q, S", "plain (one)", "false", "step"),
    ]
    assert tool.main(["matrix", "--full", "--row", "two", "--csv"], tables) == 0
    assert len(capsys.readouterr().out.splitlines()) == 1
    assert tool.main(["matrix", "--full", "--row", "one"], tables) == 0
    display = capsys.readouterr().out
    assert "`conditional (one)`†" in display
    assert "`plain (one)` |" in display
    assert "earlier" not in display
    assert tool.main(["matrix", "--summary"], tables) == 0
    assert "| Total | 2 (2†) | 0 | 2 | 0 |" in capsys.readouterr().out
    assert tool.main(["matrix", "--summary", "--row", "two"], tables) == 0
    assert "| Total | 0 | 0 | 2 | 0 |" in capsys.readouterr().out
    with pytest.raises(SystemExit) as exc:
        tool.main(["matrix", "--full", "--summary"], tables)
    assert exc.value.code == 2


def test_exact_profiles_cannot_supply_unchecked_signs():
    for values, message in [({"P": True, "Q": True, "S": True}, "non-exact"), ({"P": "false"}, "non-Boolean")]:
        u = Universe("lean", replace(TABLES, combinations=special(row=values)))
        with pytest.raises(ValueError, match=message):
            Matrix(u)
        with pytest.raises(ValueError, match=message):
            _ = u.realised
    # A library record or a manuscript variant is not a checked exact profile.
    u = Universe("lean", replace(TABLES, variants=[{"id": "summary", "kind": "lean", "values": "P, Q"}],
                                 joint=[{"theorem": "joint", "profile": "summary", "also": "S"}]))
    with pytest.raises(ValueError, match="named exact profile"):
        _ = u.realised
    with pytest.raises(ValueError, match="non-Boolean Souslin"):
        TABLES.cell("c", "r", "false")
    with pytest.raises(ValueError, match="non-Boolean supercompact"):
        _ = Universe("lean", replace(TABLES, joint=[
            {"theorem": "conditional", "also": "S", "supercompact": "false"},
        ])).realised


def test_matrix_exact_theorem_alone():
    tables = replace(TABLES, combinations=special(known={"P": False}),
                     theorems=TABLES.theorems + [{"rule": "Q => S", "theorem": "second"}])
    m = Matrix(Universe("lean", tables))
    assert set(m.profiles["known"].complete) == {(True,)}
    assert m.profiles["known"].complete[(True,)].label == "Name.known"
    out = StringIO()
    m.write_table(out)
    assert "| `known` | `-+` | Y | 1 | 1 |" in out.getvalue()
    with pytest.raises(ValueError, match="duplicate exact profile"):
        Matrix(Universe("lean", replace(tables, combinations=special(x={"P": False}, y={"P": False}))))


# --- the recorded data --------------------------------------------------------------------------


@pytest.fixture(scope="module")
def tables():
    return tool.load_tables()


@pytest.mark.integration
def test_projected_basis(tables, capsys):
    """Both bounds use the signed theory alone. No model or draft enters this calculation."""
    u = Universe("lean", tables)
    for names, sizes, count in (
        (u.exact, {2: 46}, 18),
        (tool.studied(u, True), {2: 3, 3: 4}, 6),
        (u.properties, {2: 85, 3: 85, 4: 54, 5: 1}, 50),
    ):
        result = basis(u, names)
        assert Counter(map(len, result.primes)) == sizes
        assert len(result.clauses) == len(result.obstructions) == count
        for clause in result.primes:
            assert not u.allows(negate(clause))
            assert all(u.allows(negate(clause - {lit})) for lit in clause)
    assert tool.main(["basis", "--further"], tables) == 0
    assert set(capsys.readouterr().out.splitlines()[2:]) == {
        "A, J => B", "F => J", "Al => ~Mp", "Mp, T => ~V", "Al, T => ~V",
        "F => Hp",
    }
    assert tool.main(["basis", "--csv"], tables) == 0
    rows = list(csv.DictReader(StringIO(capsys.readouterr().out)))
    assert len(rows) == 225
    assert sum(row["in_basis"] == "true" for row in rows) == 50
    for c in result.clauses:
        if len(c) == 4:
            # Each of the three four-literal clauses is essential even among all 225 primes.
            rest = [list(map(u.number, other)) for other in result.primes if other != c]
            with Solver(bootstrap_with=rest) as solver:
                assert solver.solve(assumptions=list(map(u.number, negate(c))))
    sources = {name: tuple(map(u.number, c)) for c, name in u.theorem_names.items()}
    for row in rows:
        bad = u.literals(row["excluded"])
        assert len(bad) == int(row["arity"])
        assert tool.implication(negate(bad)) == row["implication"]
        with Solver(bootstrap_with=[sources[n] for n in row["rules"].split(" | ")]) as solver:
            assert not solver.solve(assumptions=list(map(u.number, bad)))


@pytest.mark.integration
def test_topological_extremes(tables):
    """Check both tables in the essay against the full rules and individual joint witnesses."""
    u = Universe("lean", tables)
    evidence = ModelEvidence(u)
    essay = (REPO_ROOT / "notes/forcing/topological-extremes.md").read_text().split("## Earlier comparisons")[0]
    original = set("W D C E R Z T K O M".split())
    names = [*u.exact, "T", "K"]
    assert set(names) | {"W"} == set(u.exact) | original

    def answers(facts):
        # Index every required sign. A missing sign must never count as a failure.
        return frozenset(n for n in names if facts[n]) | ({"W"} if not facts["D"] else set())

    # Project away auxiliary principles, blocking a whole projection at a time.
    allowed = set()
    with Solver(bootstrap_with=u.cnf) as solver:
        while solver.solve():
            assignment = set(solver.get_model())
            signs = {n: u.index[n] in assignment for n in names}
            allowed.add(answers(signs))
            solver.add_clause([-u.number(item) for item in signs.items()])

    models = {
        "Open colouring and Martin's axiom": "OCAZFC.exists_ctm_oca_ma_aleph1",
        "Mathias and Cohen": "FarRelationRows.exists_mathias_cohen_joint (realised_mathias_cohen_noTree_power)",
        "Mathias": "FarRelationRows.exists_mathias_joint_localization (realised_mathias_noTree_power)",
        "Hechler": "FarRelationRows.exists_hechler_joint_hitting (realised_hechler_noTree_power)",
        "Laver": "FarRelationRows.exists_laver_joint_hitting (realised_laver_noTree_power)",
        "CH and Souslin's hypothesis": "NoNewReals.realised_continuumHypothesis_souslinHypothesis",
        "Closed partition and large meagre uniformity": (
            "UniverseProfile.realised_partition_uniformity_noTree_power_continuum "
            "(realised_partition_uniformity_noTree_power)"
        ),
        "Uniformising tower and a Q-set": (
            "UniverseProfile.exists_qSet_uniformisingTower_compact (realised_qSet_noPartition)"
        ),
        "Large splitting number and a Q-set": "UniverseProfile.realised_qSet_unsplit_continuum (realised_qSet_unsplit)",
        "PFA from a supercompact cardinal": "exists_ctm_pfa_of_supercompact",
    }
    witnesses = {w.label.removeprefix("TopologyByExample.Forcing."): w for w in evidence.witnesses}
    rows = re.findall(r"^\| ([^|]+) \| ([A-Za-z ]+) \| (\d+) \| (\d+) \| (\d+) \|$", essay, re.M)
    assert len(rows) == 9
    listed = []
    for title, codes, ten, thirteen, sixteen in rows:
        witness = witnesses[models[title]]
        assert not witness.supercompact
        row = answers(evidence.known[witness.label])
        assert sorted(row) == sorted(codes.split())
        scores = len(row & original), len(row & set(u.exact)), len(row)
        assert scores == tuple(map(int, (ten, thirteen, sixteen)))
        listed.append(row)
    assert len(set(listed)) == 9
    assert set(listed[:7]) == {a for a in allowed if not any(a < b for b in allowed)}
    assert set(listed[7:]) == {a for a in allowed if not any(a > b for b in allowed)}

    # The supplementary 27-law comparison reports unknowns explicitly.
    rows = re.findall(r"^\| ([^|]+) \| (\d+) \| (\d+) \| ([A-Za-z ]+) \|$", essay, re.M)
    assert len({title for title, *_ in rows}) == len(rows) == 4
    for title, yes, no, unknown in rows:
        witness = witnesses[models[title]]
        assert witness.supercompact == ("supercompact" in title)
        facts = evidence.known[witness.label]
        assert set(u.properties) - facts.keys() == set(unknown.split())
        assert sum(facts.get(n) is True for n in u.properties) == int(yes)
        assert sum(facts.get(n) is False for n in u.properties) == int(no)

    # These are bounds from the rules only. A SAT assignment need not have a model of ZFC.
    lits = [u.index[n] for n in u.properties]
    assert not u.allows((n, False) for n in u.properties)
    assert u.allows((n, n == "D") for n in u.properties)
    for bound in (19, 20):
        clauses = CardEnc.atleast(lits, bound, top_id=len(u.names)).clauses
        with Solver(bootstrap_with=u.cnf + clauses) as solver:
            assert solver.solve() == (bound == 19)


@pytest.mark.integration
def test_matrix_proofs(tables):
    """Replay the exported answers using only the particular named rules cited on each line."""
    u = Universe("lean", tables)
    matrix = Matrix(u)
    assert len(matrix.profiles) == 101
    assert Counter(a.symbol for p in matrix.profiles.values() for a in p.answers.values()) == {
        "Y": 108, "N": 491, "±": 410, "±†": 1, "+": 62, "+†": 1, "−": 196, "?": 145,
    }
    for partition, power in itertools.product((False, True), repeat=2):
        family = "partition" if partition else "noPartition"
        stem = f"realised_{family}_uniformity_noTree"
        name = f"{stem}_power" if power else stem
        profile = matrix.profiles[name]
        assert dict(Pa=partition, X=power, E=True, M=True, O=True).items() <= profile.exact.items()
        label = f"TopologyByExample.Forcing.UniverseProfile.{stem}_compactLSpace ({name})"
        assert matrix.direct[label] == profile.exact | dict(C2=True, UL=True, CL=True)
        separability = profile.answers["L"]
        hereditary_paracompactness = profile.answers["Hp"]
        assert separability.symbol == "−"
        assert hereditary_paracompactness.symbol == "±"
        assert separability.negative == hereditary_paracompactness.negative
        assert separability.negative.label == label
    for name, prop, negative in (
        ("mathias_cohen_noTree_power", "B", "TraceForest.exists_large_refined"),
        ("noSouslin_cohen_power", "B", "TraceForest.exists_cohen_refined"),
        ("mathias_cohen_noTree_power", "L", "PnRows.exists_coveredNodes_large_power"),
        ("bigFamilies_cohen_noTree_power", "L", "PnRows.exists_coveredNodes_canjar_power"),
        ("hechler_noTree_power", "L", "PnRows.exists_coveredNodes_hechler_power"),
        ("narrow_noTree_power", "L", "PnRows.exists_coveredNodes_narrow_power"),
    ):
        answer = matrix.profiles[f"realised_{name}"].answers[prop]
        assert answer.symbol == "±"
        assert negative in answer.negative.label
    qset = matrix.profiles["realised_hechler_qset_noTree"].answers["L"]
    assert qset.symbol == "±"
    assert "FreeQSet.exists_hechler_qset" in qset.positive.label
    assert "exists_ctm_coveredNodes_splitting_qset" in qset.negative.label
    tower = matrix.profiles["realised_tower_qset_noTree"].answers["L"]
    assert tower.symbol == "±"
    assert "Orbit.exists_tower_qset" in tower.positive.label
    assert "exists_ctm_coveredNodes_tower_qset" in tower.negative.label
    for suffix in ("tree", "noTree"):
        name = f"realised_tower_qset_{suffix}"
        tightness = matrix.profiles[name].answers["J"]
        assert tightness.symbol == "±"
        assert f"{name}_inseparableSteps" in tightness.positive.label
        assert f"OrbitUT.exists_labelled_{suffix}" in tightness.negative.label
        remainder = matrix.profiles[name].answers["Tr"]
        assert remainder.symbol == "±"
        assert "exists_qSet_mathias_automorphismsInduced" in remainder.positive.label
        assert f"OrbitTower.exists_{suffix}" in remainder.negative.label
    for name, negative in (
        ("hechler_noTree", "exists_nontrivialAutomorphism_hechler_noTree"),
        ("mathias_cohen_noTree_power", "FreeTower.exists_large"),
        ("bigFamilies_cohen_noTree_power", "FreeTower.exists_canjar"),
        ("narrow_noTree_power", "FreeTower.exists_small"),
        ("hechler_noTree_power", "FreeTower.exists_orbit"),
        ("noSouslin_cohen_power", "TraceForest.exists_noTree"),
    ):
        remainder = matrix.profiles[f"realised_{name}"].answers["Tr"]
        assert remainder.symbol == "±"
        assert "TrivialInPowerRows." in remainder.positive.label
        assert negative in remainder.negative.label
    small = matrix.profiles["realised_qset_tree"].answers["Tr"]
    assert small.symbol == "±"
    assert "BranchingTower." in small.positive.label
    assert "DiagonalQ.exists_joint" in small.negative.label
    random_power = matrix.profiles["realised_random_bounding_power"]
    assert random_power.answers["Tr"].symbol == "+"
    witness, = random_power.complete.values()
    assert "exists_random_bounding_power_induced" in witness.label
    assert sum(len(p.complete) for p in matrix.profiles.values()) == 24
    report = StringIO()
    matrix.write_table(report)
    page = REPO_ROOT / "notes/forcing/topological-models/matrix.md"
    text = page.read_text()
    assert report.getvalue().strip() in text, "Refresh the table with the universes matrix command"
    full = StringIO()
    matrix.write_full_table(full)
    assert full.getvalue().strip() in text, "Refresh the assignments with universes matrix --full"
    summary = StringIO()
    matrix.write_summary(summary)
    key = REPO_ROOT / "notes/forcing/universe-properties.md"
    assert summary.getvalue().strip() in key.read_text(), "Refresh the totals with universes matrix --summary"
    rules = {}
    for item in tables.theorems:
        for clause in u.rule(item["rule"]):
            rules.setdefault(item["theorem"], []).append(list(map(u.number, clause)))

    def replay(facts, names, conclusions):
        cnf = [c for name in names.split(" | ") if name for c in rules[name]]
        with Solver(bootstrap_with=cnf) as solver:
            assumed = list(map(u.number, facts.items()))
            assert solver.solve(assumptions=assumed)
            for lit in conclusions.items():
                assert not solver.solve(assumptions=[*assumed, -u.number(lit)])

    out = StringIO()
    matrix.write_csv(out)
    out.seek(0)
    rows = list(csv.DictReader(out))
    assert len({(r["profile"], r["property"]) for r in rows}) == len(rows) == 1414
    claims = {tool.joint_label(item): item for item in tables.joint}
    conditional = {(r["profile"].split(".")[-1], r["property"]) for r in rows
                   if "true" in (r["positive_supercompact"], r["negative_supercompact"])}
    assert conditional == {("realised_largeTowerNumber_tree", p) for p in ("A", "B")}
    for r in rows:
        exact = dict(u.literals(r["exact"]))
        assert exact == matrix.direct[r["profile"]]
        name = r["property"]
        if r["status"] in ("implied", "refuted"):
            replay(exact, r["deduction"], {name: r["status"] == "implied"})
        for col, sign in (("positive", True), ("negative", False)):
            if label := r[col]:
                assert (r[col + "_supercompact"] == "true") == claims[label].get("supercompact", False)
                replay(matrix.direct[label], r[col + "_rules"], exact | {name: sign})

    out = StringIO()
    matrix.write_full_csv(out)
    out.seek(0)
    assignments = list(csv.DictReader(out))
    assert len({(r["exact"], r["further"]) for r in assignments}) == len(assignments) == 24
    for r in assignments:
        exact = dict(u.literals(r["exact"]))
        further = dict(u.literals(r["further"]))
        assert exact == matrix.direct[r["profile"]]
        assert set(further) == set(matrix.further)
        label = r["witness"]
        assert (r["supercompact"] == "true") == claims.get(label, {}).get("supercompact", False)
        replay(matrix.direct[label], r["rules"], exact | further)

    pair_table = PairTable(u)
    report = StringIO()
    pair_table.write_table(report)
    page = REPO_ROOT / "notes/forcing/topological-models/pairs.md"
    assert report.getvalue().strip() in page.read_text(), "Refresh the directed table with universes pairs"
    out = StringIO()
    pair_table.write_csv(out)
    out.seek(0)
    answers = list(csv.DictReader(out))
    assert len(answers) == 182
    assert [(r["premise"], r["conclusion"]) for r in answers] == list(itertools.permutations(matrix.further, 2))
    assert Counter(r["status"] for r in answers) == {"implied": 2, "refuted": 175, "undetermined": 5}
    assert len(pair_table.models) == 19
    assert not any(r["large_cardinal"] for r in answers)
    for r in answers:
        p, q = r["premise"], r["conclusion"]
        target = {p: True, q: False}
        if r["status"] == "refuted":
            label = r["countermodel"]
            assert label == pair_table.models[int(r["number"]) - 1].label
            assert not claims.get(label, {}).get("supercompact")
            replay(matrix.direct[label], r["rules"], target)
        elif r["status"] == "implied":
            assert (p, q) in {("F", "J"), ("F", "Hp")}
            assert not r["countermodel"]
            replay({p: True}, r["rules"], {q: True})
        else:
            assert not r["rules"] and not r["countermodel"]
            assert u.allows(target.items()) and not u.witnesses(target.items())

    conditional = page.with_name("conditional.md").read_text()
    out = StringIO()
    pair_table.write_conditions(out)
    assert out.getvalue().strip() in conditional
    out = StringIO()
    pair_table.write_conditions(out, as_csv=True)
    conditions = list(csv.DictReader(StringIO(out.getvalue())))
    assert len(conditions) == 20
    missing = set()
    for r in conditions:
        p, q = r["premise"], r["conclusion"]
        assumed = dict(u.literals(r["assumed"]))
        assert len(assumed) == 1 and assumed.keys() <= set(u.exact)
        assert pair_table.status[p, q] == r["unconditional"] != "implied"
        replay(assumed | {p: True}, r["rules"], {q: True})
        assert u.witnesses((assumed | {p: True}).items())
        negative = (assumed | {q: False}).items()
        if not u.witnesses(negative):
            assert u.allows(negative)
            missing.add((r["assumed"], p, q))
    assert missing == {("C", "A", "B"), ("Co", "A", "B")}

    for condition in ("CH", "GCH", "~Hu, ~O", "TC"):
        assumed = dict(u.literals(condition))
        sub = PairTable(u, assumed.items())
        assert not set(sub.names).intersection(u.close(assumed))
        out = StringIO()
        sub.write_csv(out)
        out.seek(0)
        for r in csv.DictReader(out):
            p, q = r["premise"], r["conclusion"]
            assert dict(u.literals(r["assumed"])) == assumed
            assert r["unconditional"] == pair_table.status[p, q]
            target = assumed | {p: True, q: False}
            if r["status"] == "refuted":
                replay(matrix.direct[r["countermodel"]], r["rules"], target)
            elif r["status"] == "implied":
                replay(assumed | {p: True}, r["rules"], {q: True})
            else:
                assert u.allows(target.items()) and not u.witnesses(target.items())
        if condition in ("CH", "GCH"):
            assert sub.names == ["N", "A", "B", "Hp", "F"]
            assert Counter(sub.status.values()) == {"implied": 2, "refuted": 18}
            assert sub.status["B", "A"] == "refuted"
            assert sub.status["Hp", "F"] == "refuted"
            assert {pq for pq, status in sub.status.items() if status == "implied"} == {("A", "B"), ("F", "Hp")}
            out = StringIO()
            sub.write_signed(out, as_csv=True)
            signed = list(csv.DictReader(StringIO(out.getvalue())))
            assert len(signed) == 40
            assert [r["pattern"] for r in signed] == [tool.show(p) for p in tool.patterns(sub.names, 2)]
            assert {r["pattern"] for r in signed if r["status"] == "excluded"} == {"A, ~B", "~Hp, F"}
            assert {r["pattern"] for r in signed if r["status"] == "undetermined"} == {"N, F", "A, F", "B, F"}
            for r in signed:
                assert dict(u.literals(r["assumed"])) == assumed
                (p, a), (q, b) = u.literals(r["pattern"])
                target = assumed | {p: a, q: b}
                if r["status"] == "witnessed":
                    assert not r["large_cardinal"]
                    replay(matrix.direct[r["model"]], r["rules"], target)
                elif r["status"] == "excluded":
                    replay(assumed | {p: a}, r["rules"], {q: not b})
                else:
                    assert u.allows(target.items()) and not u.witnesses(target.items())
            if condition == "GCH":
                out = StringIO()
                sub.write_signed(out)
                assert out.getvalue().strip() in conditional
                out = StringIO()
                sub.write_table(out)
                assert out.getvalue().strip() in conditional
        else:
            strict = {pq for pq, status in sub.status.items()
                      if status == "implied" and pair_table.status[pq] == "refuted"}
            if condition == "TC":
                assert strict == {("L", "N"), ("K", "N"), ("Tr", "N"), ("F", "I")}
            else:
                assert strict == {("T", "J"), ("Hp", "J")}
            for p, q in strict:
                assert u.witnesses((assumed | {p: True}).items())
                if (p, q) != ("F", "I"):
                    assert u.witnesses((assumed | {q: False}).items())


@pytest.mark.integration
def test_library_table_and_informal_evidence(tables, capsys):
    assert tool.main(["table", "--level", "ordinary"], tables) == 0
    report = capsys.readouterr().out.strip()
    assert "| 12 (supercompact cardinal" in report
    assert report in (REPO_ROOT / "notes/forcing/universe-properties.md").read_text()
    reviewed = Universe("checked", tables)
    assert reviewed.large_cardinals["axioms-oca-fails-tr-fails"] == "supercompact cardinal"
    # The additional localisation argument in this construction has only one reader.
    key = "mathias-tower-labels-Q-tree-B"
    assert reviewed.large_cardinals[key] == "Mahlo cardinal"
    assert reviewed.realised[key]["B"]
    assert {"LB", "Tr"}.isdisjoint(reviewed.realised[key])
    draft = Universe("paper", tables)
    assert draft.realised[key]["LB"] and not draft.realised[key]["Tr"]


@pytest.mark.integration
def test_recorded_labels(tables):
    assert tool.mislabelled(tables) == []


@pytest.mark.integration
def test_exact_combinations(tables):
    """The 101 allowed combinations of the exact properties are realised, each by one named theorem.

    This follows the tables; ``topology_by_example.catalogue universe-profiles`` compares each
    combination with the statement of its theorem in the compiled library."""
    assert tool.coverage(tables)[:2] == [
        "101 of 101 allowed assignments are listed as realised",
        "101 are proved in Lean, 0 rest on informal arguments only",
    ]
    listed = tables.combinations["realised"]
    for change, message in (
        ({"realised": [*listed, listed[0]]}, "listed twice"),
        ({"realised": [listed[0] | {"by": []}, *listed[1:]]}, "without an assignment"),
        ({"special": tables.combinations["special"][1:]}, "do not list every allowed"),
    ):
        with pytest.raises(ValueError, match=message):
            tool.coverage(replace(tables, combinations=tables.combinations | change))


@pytest.mark.integration
def test_profile_theorems(tables):
    """The named profile theorems are declared under their full names, as statements ``….Realised``."""
    claims = {claim["proof"]: claim["target"] for claim in tool.profile_claims()}
    assert len(claims) == len(set(claims.values())) == 101
    structure = (LEAN / "Forcing/Universe/Properties.lean").read_text()
    fields = re.findall(r"^  (\w+) : Bool$", structure, re.MULTILINE)
    assert [item["field"] for item in tables.classes if item.get("tier") == "exact"] == fields
    assert claims["TopologyByExample.Forcing.UniverseProfile.realised_martinAxiom"] == (
        "TopologyByExample.Forcing.UniverseProfile.Realised { ch := false, largePower := false, "
        "smallSplitting := false, largeTower := true, largeBounding := true, largeDominating := true, "
        "largeCovering := true, largeUniformity := true, noQSet := false, borel := false, martin := true, "
        "souslinHypothesis := true, closedPartition := false }")
    found = {
        decl.name: decl.signature
        for path in (LEAN / "Forcing").rglob("*.lean") if "realised_" in path.read_text()
        for decl in parse_lean_file(path).decls
    }
    assert [name for name in claims if ".Realised" not in found.get(name, "")] == []


@pytest.mark.integration
def test_named_theorems_exist(tables):
    """Only count solutions reachable from the catalogue's actual imports."""
    from topology_by_example import catalogue, lean_dependencies

    names = {item["theorem"] for item in tables.theorems + tables.joint}
    sources = [path.read_text() for folder in ("Axioms", "Theorems", "Forcing")
               for path in (LEAN / folder).rglob("*.lean")]
    pending = set(catalogue.universe_rule_modules()) | set(catalogue.universe_joint_modules())
    seen = set()
    while pending:
        mod = pending.pop()
        seen.add(mod)
        text = LEAN.parent.joinpath(*mod.split(".")).with_suffix(".lean").read_text()
        sources.append(text)
        pending.update(dep for dep in lean_dependencies.imports(text)
                       if dep.startswith("TopologyByExample.OpenProblems.") and dep not in seen)
    source = "\n".join(sources)
    declared = set(re.findall(r"theorem (?:[\w.]+\.)?(\w+)", source))
    assert {name for name in names if name.split(".")[-1] not in declared} == set()


@pytest.mark.integration
def test_interpretation_claim_coverage(tables):
    lean = Universe("lean", tables)
    checks = {c["label"]: c for c in tool.interpretation_claims()}
    properties = set(tool.studied(lean, further=True))
    assert properties == set("L N K T A B J V I Hp F Mp Al Tr".split())
    direct = {f"{kind} {code}" for code in properties for kind in ("internal", "sentence")}
    assert checks.keys() == {"profile", *tables.interpretations, *direct}
    root = "TopologyByExample.Forcing"
    for code in properties:
        predicate = f"{root}.Internal.{code}"
        assert checks[f"sentence {code}"]["target"] == f"{root}.HasSentenceZF.{{u}} {predicate}"
        assert checks[f"sentence {code}"]["proof"] == f"{predicate}.exists_sentence_zf"
        assert checks[f"internal {code}"]["target"] == (
            f"{root}.Interpretation {predicate} TopologyByExample.UniverseProperty.{code}"
        )
        assert checks[f"internal {code}"]["proof"] == f"{predicate}.interpretation"
    codes = {tool.literal(k)[0] for k in tables.interpretations}
    assert len(codes) == len(tables.interpretations)
    assert set(lean.exact) <= codes <= lean.index.keys()
    assert {code for j in tables.joint for code, _ in lean.literals(j["also"])} <= codes
    assert checks["profile"]["target"][0] == "iff"
    assert checks["~UC"]["target"] == [
        "iff", "TopologyByExample.Forcing.CoherentNormality.UnpredictabilityPrincipleIn "
        "(Set.univ : Set ZFSet.{0})", ["not", "TopologyByExample.UniversePrinciple.UC"],
    ]
    assert {k for k, check in checks.items() if check["target"][0] == "implies"} == {
        "~B", "CL", "CV", "DW", "FB", "~F", "FG", "GF", "K", "~L", "~N", "SL", "SO",
    }
    assert checks["~N"]["target"] == [
        "implies", "TopologyByExample.Forcing.Tracked.NoncompactIn (Set.univ : Set ZFSet.{0})",
        ["not", "TopologyByExample.UniverseProperty.N"],
    ]
    with pytest.raises(ValueError, match="one-way interpretation of ~N cannot witness N"):
        tables.predicate(("N", True))


def test_model_cannot_use_converse_of_sufficient_condition():
    tables = replace(TABLES, interpretations={"~U": {"predicate": "CounterexampleIn", "forward": True}},
                     joint=[{"theorem": "bad", "also": "U"}])
    u = Universe("lean", tables)
    assert tool.in_model(u, ("U", False), "M") == "TopologyByExample.Forcing.CounterexampleIn M"
    with pytest.raises(ValueError, match="one-way interpretation of ~U cannot witness U"):
        _ = u.profiles


@pytest.mark.integration
def test_rule_claim_coverage(tables):
    """One implication per clause, with the same signs, names and order as the SAT input."""
    lean = Universe("lean", tables)
    checks = list(tool.rule_claims())
    assert len(checks) == len(lean.clauses) == len(tables.theorems)
    assert set(tables.statements) <= {k for c in lean.clauses for k, _ in c} - set(lean.properties)
    for item, check in zip(tables.theorems, checks, strict=True):
        assert check["label"] == item["rule"]
        assert check["proof"] == item["theorem"]
        assert not check["vars"] and not check["args"]
        left, right = item["rule"].split("=>")
        goal = check["target"]
        for lit in lean.literals(left):
            op, arg, goal = goal
            assert op == "implies" and arg == tool.statement(lean, lit)
        conclusion, = lean.literals(right)
        assert goal == tool.statement(lean, conclusion)
    examples = {c["label"]: c["target"] for c in checks}
    p = "TopologyByExample.UniverseProperty."
    assert examples["D, ~BN => ~I"] == [
        "implies", p + "D", ["implies", ["not", p + "BN"], ["not", p + "I"]],
    ]
    assert examples["SE => F"] == [
        "implies", "TopologyByExample.CoherentNormality.SeparationPrinciple", p + "F",
    ]


@pytest.mark.integration
def test_joint_claim_coverage(tables):
    """Include partial results and retain hypotheses on conditional constructions."""
    checks = {c["label"]: c for c in tool.joint_claims()}
    assert len(checks) == len(tables.joint)
    partial = set()
    for item in tables.joint:
        label = tool.joint_label(item)
        check = checks[label]
        if "profile" not in item:
            partial.add(label)
        assert ("UniverseProfile.Holds" in check["target"]) == ("profile" in item)
        assert check["target"].startswith("∃ N : TopologyByExample.Forcing.CTM.")
        assert check["proof"].lstrip("(").startswith(item["theorem"])
        assert bool(check["vars"]) == item.get("supercompact", False)
    assert "TopologyByExample.Forcing.SplittingColumns.exists_ctm_cohen_alephOmega_splittingColumns" in partial
    conditional = checks["TopologyByExample.Forcing.exists_ctm_properTreeAxiom (realised_largeTowerNumber_tree)"]
    assert "IsSupercompactIn M.carrier κ" in " ".join(conditional["vars"])
    assert "PW" in Universe("lean", tables).profiles[conditional["label"]]


def test_joint_cannot_rewrite_its_exact_profile():
    tables = replace(TABLES, combinations=special(known={"Q": True}),
                     joint=[{"theorem": "joint", "profile": "known", "also": "~Q"}])
    with pytest.raises(ValueError, match=r"joint \(known\) reverses Q"):
        Universe("lean", tables).profiles


@pytest.mark.integration
def test_joint_families(tables):
    """The kernel gets the exact values and all extra principles in one existential claim."""
    lean = Universe("lean", tables)
    checks = {c["label"]: c for c in tool.joint_claims()}
    for sh, tree in ((False, "tree"), (True, "noTree")):
        key = ("TopologyByExample.Forcing.LongMixedTower.realised_hechler_qset_refined"
               f" (realised_hechler_qset_{tree})")
        assert dict(O=sh, C2=True, TF=True, NS=True, WO=True, RS=True, Hu=True,
                    J=False, B=False, F=False, Al=False, HS=False).items() <= lean.realised[key].items()
        assert checks[key]["target"].count("∃") == 1
        key = ("TopologyByExample.Forcing.exists_nontrivialAutomorphism_hechler_qset"
               f" (realised_hechler_qset_{tree})")
        orbit = lean.realised[key]
        assert dict(O=sh, NA=True, C2=True, Tr=False).items() <= orbit.items()
        unknown = {"N", "A", "B", "J", "V", "Al"}
        assert set(lean.properties) - orbit.keys() == (unknown | {"L", "Hp", "K"} if sh else unknown)
        assert checks[key]["target"].count("∃") == 1
    prefix = "TopologyByExample.Forcing.UniverseProfile."
    key = prefix + "exists_all_large_free (realised_all_large)"
    assert dict(O=False, B=True, A=False, N=False, J=True, F=True).items() <= lean.realised[key].items()
    assert checks[key]["target"].count("∃") == 1
    ch = " (realised_continuumHypothesis_souslinHypothesis)"
    pp = prefix + "exists_gch_pointFamiliesFreeIn" + ch
    sq = prefix + "exists_gch_splittingFarHasFreeSequenceIn_seqCompactPointsFullIn" + ch
    assert dict(GCH=True, I=True, PP=True, N=True).items() <= lean.realised[pp].items()
    assert dict(GCH=True, I=True, FP=True, SQ=True, B=True, A=True).items() <= lean.realised[sq].items()
    assert "A" not in lean.realised[pp] and "N" not in lean.realised[sq]
    tracked = prefix + "exists_gch_points_noncompact"
    assert dict(GCH=True, BN=True, FP=True, SQ=True, O=True, A=True, N=False, B=True, J=True).items() <= (
        lean.realised[tracked].items())
    assert checks[tracked]["target"].count("∃") == 1
    higher = "TopologyByExample.Forcing.Tracked.exists_higher_noncompact"
    assert dict(FP=True, SQ=True, TI=True, Hu=True, US=True, K=True, A=True, N=False,
                J=True, B=True, C2=True, TC=False).items() <= lean.realised[higher].items()
    ladders = prefix + "exists_gch_ladder_points"
    assert dict(GCH=True, UL=True, PP=True, FP=True, SQ=True, N=True, A=True, B=True,
                Hp=False, F=False).items() <= lean.realised[ladders].items()
    assert set(lean.properties) <= lean.realised[ladders].keys()
    assert checks[ladders]["target"].count("∃") == checks[higher]["target"].count("∃") == 1
    flips = "TopologyByExample.Forcing.FlipPoints.exists_gch_points_unpredictable"
    assert dict(GCH=True, PP=True, FP=True, SQ=True, UC=False, N=True, A=True,
                B=True, Hp=True).items() <= lean.realised[flips].items()
    assert "F" not in lean.realised[flips]
    assert checks[flips]["target"].count("∃") == 1
    dense = prefix + "exists_gch_normal_dense"
    assert dict(GCH=True, BN=True, CD=True, ST=True, J=True, A=False, N=False, B=True).items() <= (
        lean.realised[dense].items())
    assert checks[dense]["target"].count("∃") == 1
    cuts = "TopologyByExample.Forcing.VariableLadders.exists_gch_unpredictable"
    assert dict(GCH=True, UC=False, Hp=True, F=False, L=False, C=False, E=True).items() <= (
        lean.realised[cuts].items())
    assert dict(Dia=True, N=False, A=False, B=False, O=False).items() <= lean.realised[cuts].items()
    assert set(lean.properties) <= lean.realised[cuts].keys()
    assert checks[cuts]["target"].count("∃") == 1
    capturing = prefix + "exists_gch_pointFamiliesFreeIn_capturingIn"
    assert dict(GCH=True, PP=True, N=True, J=True, B=False, A=False).items() <= (
        lean.realised[capturing].items())
    labels = "TopologyByExample.Forcing.LabelCovers.exists_freeBlocksIn_labelsIn"
    assert dict(K=True, L=False).items() <= lean.realised[labels].items()
    assert checks[capturing]["target"].count("∃") == checks[labels]["target"].count("∃") == 1
    for theorem, suffix in (("realised_all_large_borelGuessesMissed", ""),
                            ("exists_all_large_noTree_free", "_noTree")):
        key = f"TopologyByExample.Forcing.UniverseProfile.{theorem} (realised_all_large{suffix})"
        assert dict(DC=True, TF=True, V=False, T=True, SE=True, UC=False, WB=True,
                    O=bool(suffix)).items() <= lean.realised[key].items()
        assert checks[key]["target"].count("∃") == 1
    for theorem, profile in (("exists_martin_tower", "martinAxiom"),
                             ("exists_tree", "largeTowerNumber_tree"),
                             ("exists_filling", "largeTowerNumber_noTree")):
        key = f"TopologyByExample.Forcing.DowCompacta.{theorem} (realised_{profile})"
        model = lean.realised[key]
        assert dict(C2=True, NS=True, DW=True, C=True, A=False, J=False,
                    Co=profile == "martinAxiom", O=theorem != "exists_tree").items() <= model.items()
        if theorem == "exists_filling":
            assert dict(FM=True, K=True, L=True, Hp=True).items() <= model.items()
        assert checks[key]["target"].count("∃") == 1
    for theorem, c2 in (("Tall.exists_filling_columns", False),
                        ("UniverseProfile.exists_largeTowerNumber_noTree_filling", True)):
        key = f"TopologyByExample.Forcing.{theorem} (realised_largeTowerNumber_noTree)"
        assert dict(C2=c2, FM=True, GK=True, Hp=True).items() <= lean.realised[key].items()
        assert checks[key]["target"].count("∃") == 1
    for power in ("", "_power"):
        key = ("TopologyByExample.Forcing.FanIteration.exists_noPartition_guided"
               f" (realised_noPartition{power})")
        model = lean.realised[key]
        assert dict(SP=True, CD=True, BL=True, SC=not power, DP=True, GF=True, EG=True,
                    SE=True, UC=False, A=False, B=False, J=True, O=False, Pa=False,
                    F=True, Hp=True).items() <= model.items()
        assert set(lean.properties) <= model.keys()
        assert checks[key]["target"].count("∃") == 1
        for order, profile, other in (
            ("promise", "noPartition", "FanIteration.exists_noPartition_guided"),
            ("sacks", "sacks", "Capturing.exists_sacks_tree_fanGuessing"),
        ):
            suffix = f" (realised_{profile}{power})"
            prefix = "TopologyByExample.Forcing."
            key = f"{prefix}FanIteration.exists_{order}_ladder_guided{suffix}"
            alternative = lean.realised[prefix + other + suffix]
            ladder = lean.realised[key]
            assert dict(UL=True, CD=True, GF=True, EG=True, SP=True, SC=not power,
                        Pa=order == "sacks", A=False, B=False, F=False, Hp=False).items() <= ladder.items()
            assert {k for k in lean.properties if ladder[k] != alternative[k]} == {"Hp", "F"}
            assert checks[key]["target"].count("∃") == 1
    for sh, tree in ((False, "tree"), (True, "noTree")):
        key = ("TopologyByExample.Forcing.CompactPoints.exists_largeTowerNumber_induced"
               f" (realised_largeTowerNumber_{tree})")
        assert dict(C=True, O=sh, Co=False, C2=True, US=True, AI=True,
                    J=True, Tr=True).items() <= lean.realised[key].items()
        if sh:
            assert dict(TI=True, FP=True, SQ=True, A=True, B=True).items() <= lean.realised[key].items()
        assert not checks[key]["vars"]
        assert checks[key]["target"].count("∃") == 1
    assert dict(K=True, FB=True, L=True).items() <= lean.close({"C": True, "TI": True}).items()
    for cell, small in (("all_large", False), ("hechler", True)):
        key = ("TopologyByExample.Forcing.EfimovSpace.exists_ctm_refinedSplitting_noTree_of_splitting"
               f" (realised_{cell}_noTree)")
        assert dict(D=small, O=True, E=True, C2=True, RS=True, B=False).items() <= lean.realised[key].items()
        assert checks[key]["target"].count("∃") == 1
    for suffix in ("", "_power"):
        key = ("TopologyByExample.Forcing.UniverseProfile.exists_cohen_separation_filtration"
               f" (realised_cohen{suffix})")
        model = lean.realised[key]
        assert dict(FT=True, LS=True, SE=True, UC=False).items() <= model.items()
        assert suffix or model["SC"]
        assert model.keys() >= set(lean.properties)
    for suffix in ("", "_noSouslin"):
        ending = "points" if suffix else "tree"
        key = (f"TopologyByExample.Forcing.FarQSetRows.exists_qSet_borel_{ending}_steps"
               f" (realised_qSet_borel{suffix})")
        model = lean.realised[key]
        assert dict(D=False, Z=True, US=True, J=True, LB=True, Tr=False).items() <= model.items()
        if suffix:
            assert all(model[k] for k in ("TI", "FP", "SQ", "A", "B", "K"))
        for cell in ("measured", "splitting", "unsplit", "borel"):
            variant = "measured" if cell == "splitting" else cell
            key = (f"TopologyByExample.Forcing.BranchingTower.exists_qSet_{variant}_automorphismsInduced"
                   f" (realised_qSet_{cell}{suffix})")
            model = lean.realised[key]
            assert dict(AI=True, US=True, J=True, Tr=True, MR=False, HS=False).items() <= model.items()
            if suffix:
                assert all(model[k] for k in ("TI", "FP", "SQ", "A", "B"))
                assert model["K"] == (cell in ("measured", "borel"))
        for cell in ("measured", "borel"):
            key = ("TopologyByExample.Forcing.SubOstaszewski.Weighted."
                   f"exists_qSet_borel_compactDenseSystem (realised_qSet_{cell}{suffix})")
            model = lean.realised[key]
            assert dict(C2=True, US=True, HS=False, CD=True, J=True, N=False, A=False,
                        K=False, O=bool(suffix), D=cell == "measured").items() <= model.items()
        for cell in ("splitting", "unsplit"):
            key = ("TopologyByExample.Forcing.UniverseProfile.exists_qSet_pointedFilledIn"
                   f" (realised_qSet_{cell}{suffix})")
            model = lean.realised[key]
            assert dict(LB=True, PD=True, US=True, J=True, MR=False).items() <= model.items()
            if suffix:
                assert all(model[k] for k in ("FP", "SQ", "A", "B"))
    # The four simultaneous principles cover both power choices in fourteen profiles.
    # Additional compact point models also carry other information, such as uniformisation.
    free = {
        key: c for key, c in checks.items()
        if (".FarRelationRows." in key and "_joint" in key)
        or (".CompactPoints." in key and lean.realised[key]["E"] and "FP" in lean.realised[key])
    }
    # On the same six Q-set profiles one iteration joins the positive principles
    # while a different one keeps a full neighbourhood system.
    for cell, kind in (("_largeSplitting", "largeCover"), ("_narrow", "largeCover"),
                       ("", "smallUniformity")):
        for tree in ("tree", "noTree"):
            row = f"realised_qset{cell}_{tree}"
            joint = lean.realised[f"TopologyByExample.Forcing.BranchingTower."
                                  f"exists_qSet_{kind}_automorphismsInduced ({row})"]
            dense = lean.realised[f"TopologyByExample.Forcing.FarQSetRows."
                                  f"exists_qSet_{kind}_compactDenseSystem ({row})"]
            assert dict(Tr=True, N=True, US=True).items() <= joint.items()
            assert dict(A=False, N=False, CD=True, US=True).items() <= dense.items()
            if tree == "noTree":
                assert joint["A"] and joint["B"]
    simultaneous = {k: c for k, c in free.items() if ".FarRelationRows." in k}
    assert len(simultaneous) == 28
    assert len({tuple(lean.assignment(lean.realised[k]).values()) for k in simultaneous}) == 28
    for key, check in simultaneous.items():
        model = lean.realised[key]
        assert all(model[p] for p in ("E", "O", "C2", "FP", "SQ", "TI", "PP", "A", "B", "N", "J"))
        assert model["K"] == model["Hu"]
        assert "hasJointIterands_points" in check["proof"]
        assert "ThinSetPrincipleIn N.carrier" in check["target"]
    assert len(free) == 43
    assert len({tuple(lean.assignment(lean.realised[k]).values()) for k in free}) == 28
    assert all(lean.realised[k]["FP"] and lean.realised[k]["O"] for k in free)
    assert sum("PointFamiliesFreeIn N.carrier" in c["target"] for c in free.values()) == 40
    for key, check in free.items():
        assert "SeqCompactPointsFullIn N.carrier" in check["target"]
        assert "SplittingFarHasFreeSequenceIn N.carrier" in check["target"]
        assert check["target"].count("∃") == 1
    ladders = [lean.realised[key] for key, c in checks.items() if "LadderUniformisationIn N.carrier" in c["target"]]
    assert len({tuple(lean.assignment(m).values()) for m in ladders}) == 58
    assert all(m["UL"] and not m["F"] for m in ladders)
    assert Counter((m.get("CD"), m.get("PP")) for m in ladders) == {
        (True, False): 62, (False, True): 6, (None, None): 4,
    }
    assert all(m["CL"] and not m["Hp"] for m in ladders if "CD" not in m and "PP" not in m)
    assert sum(not m["O"] and not m["Hp"] for m in ladders) == 33
    assert {m["O"] for m in ladders if m["BN"] and not m["Hp"]} == {False, True}
    for check in checks.values():
        if "UnpredictabilityPrincipleIn" in check["target"]:
            assert "¬ TopologyByExample.Forcing.CoherentNormality.UnpredictabilityPrincipleIn" not in check["target"]
            assert not lean.realised[check["label"]]["UC"]


@pytest.mark.integration
def test_continuum_two_covers_every_non_ch_row(tables):
    lean = Universe("lean", tables)
    for _, values in tables.realised():
        row = lean.assignment(values)
        assert bool(lean.witnesses([*row.items(), ("C2", True)])) == (not row["BN"])
    # Two cardinal choices for the same random profile, without Souslin trees.
    row = lean.assignment(lean.realised["realised_random_martin_power"])
    assert all(lean.witness([*row.items(), ("C2", sign)]) for sign in (False, True))


@pytest.mark.integration
def test_recorded_levels(tables):
    """The rules without a Lean proof exclude no further combination of the exact properties."""
    counts = [Universe(level, tables).count(names=None) for level in tool.LEVELS]
    assert counts == sorted(counts, reverse=True)
    for level in tool.LEVELS:
        universe = Universe(level, tables)
        assert universe.count(names=universe.exact) == 101
        # Every model satisfies the rules.
        assert universe.realised


@pytest.mark.integration
def test_classification_has_no_overlaps(tables):
    """The comparison with the ledger is a command, not a test: a new award may not fail the suite."""
    errors, _ = tool.classification(tables, set())
    assert [error for error in errors if "is in both" in error] == []


@pytest.mark.integration
def test_signed_universe_table(tables):
    u = Universe("paper", tables)
    pairs, triples = tool.audit(u, triples=True)
    assert len(pairs) == 1404
    assert Counter((f.status, f.level) for f in pairs.values()) == {
        ("implied", "lean"): 85, ("refuted", "lean"): 1276,
        ("refuted", "checked"): 2,
        ("refuted", "paper"): 4, ("undetermined", ""): 37,
    }
    assert len(triples) == 85
    assert all(f.level == "lean" for f in triples.values())
    assert {tool.implication(negate(p)) for p in triples
            if all(n not in u.exact for n, _ in p)} == {
                "A, F => B", "A, J => B", "Al, T => ~V", "Mp, T => ~V",
            }
    for pattern in ("~Co, K", "X, K", "X, A", "E, K", "C, A", "C, B", "Co, A", "~O, B",
                    "~N, B", "~N, A", "~N, K", "N, ~B", "~L, K", "~A, B",
                    "K, ~A", "N, ~A", "A, ~J", "~J, Tr", "N, I", "A, I", "B, I"):
        witness = pairs[tuple(u.literals(pattern))]
        assert witness.level == "lean" and not witness.large_cardinal
    assert {tool.show(p) for p, f in pairs.items() if f.level == "lean" and f.large_cardinal} == {
        "~O, A",
    }
    point_towers = [m for k, m in u.realised.items() if "exists_qSet_uniformisingTower_points" in k]
    assert len(point_towers) == 4
    for m in point_towers:
        assert dict(A=True, N=True, J=False, UT=True, O=True).items() <= m.items()
    dow = "TopologyByExample.Forcing.DowCompacta.exists_martin (realised_martinAxiom)"
    assert dict(Co=True, C=True, K=True, N=True, A=False, DW=True).items() <= u.realised[dow].items()
    induced = "TopologyByExample.RandomAutomorphisms.exists_random_bounding_induced"
    model = u.realised[f"{induced} (realised_random_bounding)"]
    assert dict(Tr=True, B=False, F=True, AI=True, C2=False, P2=True).items() <= model.items()
    crossing = "TopologyByExample.Forcing.UniverseProfile.realised_martinAxiom_labelledCrossing_tower"
    model = u.realised[f"{crossing} (realised_martinAxiom)"]
    assert dict(Co=True, MA=True, LCross=True, NM=True, B=True, Tr=True, J=False).items() <= model.items()
    hitting = "TopologyByExample.Forcing.UniverseProfile.realised_hechler_splitting_hitting"
    for power in ("", "_power"):
        model = u.realised[f"{hitting} (realised_hechler{power})"]
        assert dict(LS=True, SH=True, Hu=True, Al=True, B=False).items() <= model.items()
    tree = u.realised["TopologyByExample.Forcing.MarkedTree.exists_model"]
    assert dict(MT=True, TI=True, C=True, L=True, K=True, Hp=False).items() <= tree.items()
    long_model = "TopologyByExample.LongHitting.exists_hitting_tower (realised_hechler_qset_tree)"
    assert dict(C2=False, BE=True, HB=True, NS=True, WO=True, Al=True, J=False).items() <= (
        u.realised[long_model].items())
    assert pairs[tuple(u.literals("K, ~Tr"))].level == "lean"
    assert pairs[tuple(u.literals("~A, Tr"))].level == "lean"
    for name in ("N", "A", "B"):
        assert pairs[tuple(u.literals(f"{name}, Mp"))].level == "lean"
    # Pairs are the simultaneous signs of a countermodel to the corresponding clause.
    failure = pairs[tuple(u.literals("B, ~Tr"))]
    assert (failure.status, failure.level) == ("refuted", "lean")
    assert u.realised[failure.evidence]["B"] and not u.realised[failure.evidence]["Tr"]
    lean = Universe("lean", tables)
    assert lean.count(names=lean.properties) == 47360
    assert lean.count(lean.literals("S2"), lean.properties) == 37442
    assert lean.count(lean.literals("~P2"), lean.properties) == 43820
    assert lean.count(lean.literals("S2, C, V, T"), lean.properties) == 0
    assert lean.close({"M": False})["LP"]
    assert lean.close({"CL": True})["LC"]
    assert lean.close({"CV": True})["LC"]
    assert lean.close({"M": False, "Hp": True})["E"]
    assert lean.close({"C2": True, "MB": True})["J"]
    assert not lean.close({"F": True, "Hu": True})["UC"]
    assert lean.close({"F": True})["Hp"]
    assert lean.close({"K": True, "L": True})["SZ"]
    assert lean.close({"K": True, "L": True, "X": True})["B"]
    assert lean.close({"C": True, "SA": True})["B"]
    assert lean.close({"C": True, "A": True})["B"]
    assert lean.close({"LS": True, "Hu": True})["E"]
    assert lean.allows(lean.literals("C, A, ~J"))
    for model, small_s, small_b in (
        ("exists_joint", False, False),
        ("exists_filterMiller_joint", False, True),
        ("exists_narrow_joint", True, True),
    ):
        joint, = [m for name, m in lean.realised.items() if f"FreeBranches.{model} (" in name]
        assert all(joint[p] for p in ("X", "C2", "FB", "FP", "SQ", "TI", "PP", "L", "A", "B", "J", "N"))
        assert joint["D"] is small_s
        assert joint["Hu"] is not small_b
        assert joint["K"] is not small_b
    for model, gap, large_b in (
        ("FreeBook.exists_hechler_power", True, True),
        ("FreeBook.exists_narrow_power", True, False),
        ("exists_hechler_noTree_freeOrBounded_splitting", False, True),
        ("exists_smallBounding_noTree_freeOrBounded_splitting", False, False),
    ):
        joint, = [m for name, m in lean.realised.items() if f".{model} (" in name]
        assert joint["X"] is gap
        assert joint["Hu"] is large_b
        assert all(joint[p] for p in ("C2", "D", "R", "LS", "FB", "SE", "L", "J"))
        assert all(not joint[p] for p in ("UC", "A", "B", "N"))
        if gap or not large_b:
            assert not joint["K"]
    assert lean.witness(lean.literals("X, L, ~K, ~B"))
    assert lean.count(lean.literals("D, K, L, T, ~B"), lean.properties) == 0
    assert lean.count(lean.literals("F, ~Hp"), lean.properties) == 0
    model10, = [m for name, m in lean.realised.items() if "exists_ctm_martin_splitting_power" in name]
    assert all(model10[p] for p in ("S2", "P2", "C", "Co", "K"))
    assert model10["T"] is False
    table = tool.triple_table(u)
    assert Counter(t.witness.level or t.witness.status for t in table) == {
        "lean": 17419, "checked": 98, "paper": 82,
        "excluded": 3677, "undetermined": 2124,
    }
    gaps = [t for t in table if t.witness.status == "undetermined"]
    assert sum(all(p.level for p in t.pairs) for t in gaps) == 809
    assert sum(all(p.level == "lean" for p in t.pairs) for t in gaps) == 686
    by_pattern = {tool.show(t.pattern): t for t in table}
    assert by_pattern["X, K, ~Al"].witness.level == "lean"
    for pattern in ("N, I, Hp", "A, I, Hp", "B, I, Hp"):
        w = by_pattern[pattern].witness
        assert w.level == "lean" and "FlipPoints.exists_gch_points_unpredictable" in w.evidence
    small_tower = by_pattern["~C, L, ~J"].witness
    assert small_tower.level == "lean"
    assert "OrbitUT.exists_labelled_noTree" in small_tower.evidence
    remainder = by_pattern["~C, L, ~Tr"].witness
    assert remainder.level == "lean"
    assert "OrbitTower.exists_noTree" in remainder.evidence
    for pattern, variant in (("L, J, ~Tr", "large"), ("L, ~K, ~Tr", "canjar"), ("L, ~I, ~Tr", "small")):
        together = by_pattern[pattern].witness
        assert together.level == "lean"
        assert f"FreeTower.exists_{variant}" in together.evidence
    assert by_pattern["~B, ~J, ~F"].witness.level == "lean"
    assert by_pattern["~B, ~J, ~Al"].witness.level == "lean"
    for pattern in ("~M, ~E, Hp", "~M, ~J, Hp"):
        assert by_pattern[pattern].count == 0
        assert all(p.level == "lean" for p in by_pattern[pattern].pairs)
    for premise in ("M", "Hu", "~D", "C"):
        witness = by_pattern[f"{premise}, O, ~Hp"].witness
        assert witness.level == "lean"
        assert witness.evidence in {
            "TopologyByExample.Forcing.MarkedTree.exists_model",
            "TopologyByExample.Forcing.PnRows.exists_ctm_coveredNodes_largeTowerNumber",
        }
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
def test_former_draft_witnesses_hold_jointly(tables):
    """Require all the old signs from one theorem, even for models with the same profile."""
    lean = Universe("lean", tables)
    martin = "~BN, ~X, ~D, C, Hu, Me, R, M, ~E, ~Z, Co, O, ~Pa, ~C2, ~TC, L, N, K, V, ~T, SL, ~I, ~Mp"
    tree = "~D, Hu, R, WB, S2, P2, SL, ~Mp, V, SE, ~UC"
    for theorem, signs in {
        "exists_martin_columns": martin,
        "exists_filling_columns": "C, O, ~Co, ~C2, FM, L, K, SC, S2, SL, P2, RC, V, ~T, ~I",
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


@pytest.mark.integration
def test_ladder_points(tables):
    lean = Universe("lean", tables)
    prefix = "TopologyByExample.Forcing.CompactPoints.exists_"
    sacks = lean.realised[prefix + "sacks_ladder_points (realised_sacks_noTree)"]
    promise = lean.realised[prefix + "promise_ladder_points (realised_noPartition_noTree)"]
    miller = lean.realised[prefix + "miller_ladder_points (realised_miller_noTree)"]
    silver = lean.realised[prefix + "miller_silver_ladder_points (realised_miller_noTree)"]
    assert {k for k in lean.properties if sacks[k] != promise[k]} == {"Pa"}
    assert {k for k in lean.properties if miller[k] != silver[k]} == {"Mp"}
    assert sacks["Pa"] and not promise["Pa"]
    assert miller["Mp"] and not silver["Mp"]
    cohen = lean.realised[prefix + "cohen_ladder_points (realised_noSouslin_cohen)"]
    assert cohen["AI"] and cohen["Tr"]
    # The same inputs B, J, ¬F have both values of E.
    oca = lean.realised["TopologyByExample.Forcing.OCAZFC.exists_ctm_oca_ma_aleph1"]
    assert dict(B=True, J=True, F=False, E=False).items() <= oca.items()
    for model in (sacks, promise, miller, silver, cohen):
        assert all(model[k] for k in ("C2", "PP", "FP", "SQ", "SC", "UL", "O", "A", "B", "E", "J"))
        assert not model["Hp"] and not model["F"]


@pytest.mark.integration
def test_ch_without_souslin_trees_and_ranked_splitting(tables):
    lean = Universe("lean", tables)
    prefix = "TopologyByExample.Forcing."
    name = "RandomTrees.IdealChains.exists_gch_ranked (realised_continuumHypothesis_souslinHypothesis)"
    ranked = lean.realised[prefix + name]
    diamond = lean.realised["TopologyByExample.TrivialAutomorphisms.exists_ctm_diamond"]
    assert dict(BN=True, O=True, RK=True, B=False, N=False, F=True, Hp=True).items() <= ranked.items()
    assert {k for k in lean.properties if ranked[k] != diamond[k]} == {"O"}


@pytest.mark.integration
def test_martin_axiom_with_compact_points(tables):
    lean = Universe("lean", tables)
    label = "TopologyByExample.Forcing.MartinPoints.exists_martin_points (realised_martinAxiom)"
    signs = dict(C2=True, TI=True, FP=True, SQ=True, SA=True, A=True, K=True)
    assert signs.items() <= lean.realised[label].items()
    assert label not in lean.large_cardinals


@pytest.mark.integration
def test_ranked_splitting_with_aleph_one_random_reals(tables):
    lean = Universe("lean", tables)
    prefix = "TopologyByExample.Forcing.UniverseProfile.exists_randomAleph1_"
    for model in ("miller", "sacks", "noPartition"):
        case = "miller" if model == "miller" else "dominating"
        for power in ("", "_power"):
            profile = f"realised_{model}_noTree{power}"
            witness = lean.realised[f"{prefix}{case}_principles ({profile})"]
            assert dict(DP=True, WB=True, RK=True, SE=True, UC=False, C2=True).items() <= witness.items()
            assert dict(N=False, K=False, A=False, B=False, Hp=True, F=True).items() <= witness.items()


@pytest.mark.integration
def test_random_free_with_small_bounding_number(tables):
    lean = Universe("lean", tables)
    prefix = "TopologyByExample.Forcing."
    for power in ("", "_power"):
        suffix = f" (realised_random_keeping{power})"
        free = lean.realised[prefix + "RandomFree.exists_keeping_free" + suffix]
        compact = lean.realised[prefix + "UniverseProfile.realised_random_keeping_compactLSpace" + suffix]
        assert dict(FB=True, L=True, Hp=True, Hu=False, M=True, O=True, C2=not power).items() <= free.items()
        assert dict(CL=True, L=False, Hp=True).items() <= compact.items()
        assert {k for k in lean.properties if k in free and k in compact and free[k] != compact[k]} == {"L"}
    readings = lean.realised[prefix + "RandomFree.exists_keeping_readings_free (realised_random_keeping)"]
    assert dict(C2=False, P2=True, CR=True, FB=True, L=True, V=True, Hp=True).items() <= readings.items()


@pytest.mark.integration
def test_diamond_with_ladder_uniformisation(tables):
    lean = Universe("lean", tables)
    key = "TopologyByExample.Forcing.exists_gch_tree_ladder_diamond (realised_continuumHypothesis_tree)"
    ladder = lean.realised[key]
    stationary = lean.realised["TopologyByExample.TrivialAutomorphisms.exists_ctm_diamond"]
    assert ladder["GCH"] and stationary["GCH"]
    assert dict(Dia=True, UL=True, J=True, B=False, T=True, Hp=False, F=False).items() <= ladder.items()
    assert {k for k in lean.properties if ladder[k] != stationary[k]} == {"Hp", "F"}
    search = Search(lean)
    assert not search.fits([Equation("J", ("B", "F"), "0111")], key)
    assert not search.fits([Equation("B", ("T", "A", "F"), "00111011")], key)


@pytest.mark.integration
def test_universe_functions(tables):
    u = Universe("paper", tables)
    search = Search(u)
    partial = [eq for k in range(1, 4) for eq in search.equations(k, partial=True)]
    assert Counter(len(eq.inputs) for eq in partial) == {1: 2, 2: 20, 3: 203}
    full = [eq for k in range(1, 5) for eq in search.equations(k)]
    assert Counter(len(eq.inputs) for eq in full) == {1: 2, 3: 2}
    assert {eq for eq in full if len(eq.inputs) <= 3} == {
        eq for eq in partial if all(level != "?" for level, _, _ in search.evidence(eq))}
    former = Equation("T", ("X", "Hu", "B", "Al"), "0-0-00101-1-1111")
    assert former not in full
    law = Equation("L", ("M", "O", "Hp"), "00000001")
    # All eight predictions have witnesses, yet the random extensions
    # of the node model refute the last prediction for either power.
    assert law not in partial
    verified = Universe("lean", tables)
    assert not Search(verified).compatible([law])
    # The Mathias model with thin sets has no strong P-points
    # and has compact points. The law would force T on these inputs.
    key = ("TopologyByExample.Forcing.CompactPoints.exists_mathias_qSet_points"
           " (realised_tower_qset_noTree)")
    assert dict(X=False, Hu=True, B=True, Al=False, T=False).items() <= verified.realised[key].items()
    assert not Search(verified).fits([former], key)
    for suffix in ("", "_power"):
        key = ("TopologyByExample.Forcing.UniverseProfile.realised_random_keeping_compactLSpace"
               f" (realised_random_keeping{suffix})")
        assert dict(M=True, O=True, Hp=True, L=False).items() <= verified.realised[key].items()
    assert [level for level, _, _ in search.evidence(law)] == ["lean"] * 8
    assert [n for _, _, n in search.evidence(law)] == [0] * 6 + [8404, 11536]
    marked = "TopologyByExample.Forcing.MarkedTree.exists_model"
    for eq in (Equation("K", ("N", "Hp"), "0001"),
               Equation("K", ("Hu", "N", "Hp"), "00000001"),
               Equation("K", ("C", "A", "Hp"), "00010101"),
               Equation("K", ("E", "A", "Hp"), "01010001"),
               Equation("K", ("Co", "A", "Hp"), "00011111"),
               Equation("K", ("O", "B", "Hp"), "00000001")):
        assert eq not in partial
        assert not Search(verified).fits([eq], marked)
    other = Equation("K", ("Hu", "L", "N"), "00000001")
    higher = "TopologyByExample.Forcing.Tracked.exists_higher_noncompact"
    for eq in (other, Equation("K", ("L", "N"), "0001")):
        assert eq not in partial
        assert not Search(verified).fits([eq], higher)

    def together(*equations):
        return u.count(names=u.properties, also=[clause for eq in equations for clause in eq.clauses()])

    assert together(other) == 30554
    third = Equation("N", ("C", "A"), "0111")
    assert together(other, third) == 16615
    assert not search.compatible([other, third])
    candidates = [eq for eq in full if eq.output != "BN"]
    checked = Search(verified)
    # The same CH extension rules out six equations, including N = C ∨ A.
    tracked = "TopologyByExample.Forcing.UniverseProfile.exists_gch_points_noncompact"
    for eq in (third, Equation("B", ("X", "N", "T"), "0111-0-1"),
               Equation("N", ("E", "O", "B"), "01010001"),
               Equation("N", ("E", "T", "A"), "01110101"),
               Equation("N", ("O", "B", "Hp"), "00100011"),
               Equation("N", ("O", "B", "F"), "00100011")):
        assert eq not in partial
        assert not checked.fits([eq], tracked)
    dense = "TopologyByExample.Forcing.UniverseProfile.exists_gch_normal_dense"
    law_b = Equation("B", ("X", "T", "A"), "0111--01")
    assert law_b not in partial
    assert not checked.fits([law_b], dense)
    cuts = "TopologyByExample.Forcing.VariableLadders.exists_gch_unpredictable"
    for eq in (Equation("Hp", ("L", "F"), "0111"), Equation("F", ("C", "Hp"), "0100"),
               Equation("F", ("E", "Hp"), "0001"), Equation("F", ("K", "Hp"), "0100"),
               Equation("F", ("N", "Hp"), "0100")):
        assert not checked.fits([eq], cuts)
    assert [len(g) for g in checked.largest(candidates)] == [2, 2]
    # The self-projecting tree rules out K = B ∧ Hp while realising B with ¬O.
    key = "TopologyByExample.Forcing.UniverseProfile.exists_all_large_free (realised_all_large)"
    assert not checked.fits([Equation("K", ("B", "Hp"), "0001")], key)
    for name in ("BN", "X"):
        eq = Equation("J", (name, "B", "F"), "01111111")
        assert not checked.fits([eq], "TopologyByExample.Forcing.FanIteration."
                                "exists_promise_ladder_guided (realised_noPartition)")
    assert not checked.fits([Equation("Co", ("I", "Hp", "F"), "00100000")],
                            "TopologyByExample.Forcing.Tall.exists_filling_columns "
                            "(realised_largeTowerNumber_noTree)")
    groups = search.largest(candidates)
    assert [len(g) for g in groups] == [2, 2]
    alternatives = {Equation("T", ("X", "B", "V"), "00101-1-"),
                    Equation("Co", ("B", "Hp", "F"), "0-000-10")}
    assert {frozenset(g) & alternatives for g in groups} == {frozenset([eq]) for eq in alternatives}
    crossing = "TopologyByExample.Forcing.UniverseProfile.realised_martinAxiom_labelledCrossing_tower"
    assert not checked.fits([Equation("J", ("E", "B"), "0111")], f"{crossing} (realised_martinAxiom)")
    labels = "TopologyByExample.Forcing.LabelCovers.exists_freeBlocksIn_labelsIn"
    for eq in (Equation("K", ("L", "B"), "0001"), Equation("K", ("Co", "L", "A"), "0001--11")):
        assert eq not in partial
        assert not checked.fits([eq], labels)
    candidate = Equation("N", ("O", "B", "F"), "00100011")
    assert all(candidate not in g and law not in g for g in groups)
    assert together(candidate) == 47360 - 23149
    assert Counter(level for level, _, _ in search.evidence(candidate)) == {
        "lean": 7, "paper": 1,
    }

    # A certificate for arbitrary arity. Except for BN each bit can flip
    # alone. Determining BN needs I and at least one of D, Pa, Me and M.
    def can_flip(*names):
        clauses, other = u.paired(p for p in u.properties if p not in names)
        flips = [(sign * u.index[p], sign * other(p)) for p in names for sign in (1, -1)]
        with Solver(name="g4", bootstrap_with=clauses + flips) as solver:
            return solver.solve()

    assert all(can_flip(p) for p in u.properties if p != "BN")
    assert not can_flip("BN")
    assert can_flip("BN", "I")
    assert can_flip("BN", "D", "Pa", "Me", "M")
    assert {eq for eq in partial if not any(u.allows(negate(clause)) for clause in eq.clauses())} == {
        Equation("BN", (p, "I"), table)
        for p, table in [("D", "0001"), ("Pa", "0001"), ("Me", "0100"), ("M", "0100")]
    }
