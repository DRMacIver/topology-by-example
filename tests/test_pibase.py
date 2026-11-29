"""Unit tests for the pi-Base layer: formulas, loading, validation, deduction (synthetic data only)."""

import shutil
from pathlib import Path

import pytest

from topology_by_example.pibase import (
    And,
    Atom,
    FormulaError,
    Or,
    PiTheorem,
    deduce,
    evaluate,
    formula_properties,
    load_pibase,
    negate,
    parse_formula,
    refute,
    validate_pibase,
)

FIXTURE = Path(__file__).parent / "fixtures" / "pibase"


@pytest.fixture
def layer(tmp_path) -> Path:
    dest = tmp_path / "pi-base"
    shutil.copytree(FIXTURE, dest)
    return dest


def edit(path: Path, old: str, new: str) -> None:
    text = path.read_text()
    assert old in text, old
    path.write_text(text.replace(old, new, 1))


def thm(uid, when, then):
    return PiTheorem(uid, parse_formula(when), parse_formula(then), (), "")


# --- formulas ----------------------------------------------------------------


def test_parse_formula():
    assert parse_formula({"P1": True}) == Atom("P1", True)
    f = parse_formula({"and": [{"P1": True}, {"or": [{"P2": False}, {"P3": True}]}]})
    assert f == And((Atom("P1", True), Or((Atom("P2", False), Atom("P3", True)))))
    assert formula_properties(f) == ["P1", "P2", "P3"]
    assert str(f) == "(P1 & (~P2 | P3))"


@pytest.mark.parametrize(
    "raw",
    [{"P1": "true"}, {"P1": True, "P2": True}, {"and": []}, {"and": {"P1": True}}, ["P1"], {}],
)
def test_parse_formula_rejects(raw):
    with pytest.raises(FormulaError):
        parse_formula(raw)


def test_negate_and_evaluate():
    f = parse_formula({"and": [{"P1": True}, {"P2": False}]})
    assert negate(f) == Or((Atom("P1", False), Atom("P2", True)))
    assert evaluate(f, {"P1": True, "P2": False}) is True
    assert evaluate(f, {"P1": True}) is None
    assert evaluate(f, {"P2": True}) is False
    g = negate(f)
    assert evaluate(g, {"P2": True}) is True
    assert evaluate(g, {"P1": True}) is None
    assert evaluate(g, {"P1": True, "P2": False}) is False


# --- loading and validation ---------------------------------------------------


def test_load_fixture(layer):
    pb = load_pibase(layer)
    assert validate_pibase(pb) == []
    assert len(pb.properties) == 4 and len(pb.spaces) == 5 and len(pb.theorems) == 3 and len(pb.traits) == 6
    assert pb.properties["P000001"].refs[0].kind == "zb"
    assert pb.properties["P000001"].refs[0].id == "0000.00001"
    assert pb.properties["P000004"].extra == {"slug": "smooth"}
    s5 = pb.spaces["S000005"]
    assert s5.ambiguous_construction is True
    assert s5.front_matter_comments == ("# additional_axioms: CH",)
    assert pb.spaces["S000001"].counterexamples_id == 1
    assert pb.asserted("S000002") == {"P000001": False, "P000002": True}
    assert pb.traits[("S000001", "P000001")].upstream_path == "spaces/S000001/properties/P000001.md"
    assert pb.snapshot.commit.startswith("0123")


@pytest.mark.parametrize(
    "file,old,new,expected",
    [
        ("traits.yaml", "space: S000005", "space: S000099", "unknown space 'S000099'"),
        ("traits.yaml", "property: P000003", "property: P000077", "unknown property 'P000077'"),
        ("traits.yaml", "value: false\n  proof: Does not wobble.", "value: maybe\n  proof: x", "'value' should be a boolean"),
        ("theorems.yaml", "P000004: true\n  then", "P000009: true\n  then", "unknown property 'P000009' in 'if'"),
        ("theorems.yaml", "    P000003: true", "    P000003: yes please", "malformed formula"),
        ("properties.yaml", "uid: P000002", "uid: P2", "property uid 'P2' is not well-formed"),
        ("properties.yaml", "uid: P000002", "uid: P000001", "duplicate property uid P000001"),
        ("spaces.yaml", "counterexamples_id: 1", "counterexamples_id: one", "'counterexamples_id' should be an int"),
        ("spaces.yaml", "  description: One point.", "  colour: red\n  description: One point.", "unknown field(s) 'colour'"),
        ("snapshot.yaml", "traits: 6", "traits: 7", "counts.traits is 7 but traits.yaml has 6"),
        ("snapshot.yaml", "commit: 0123", "commit: zz23", "is not a 40-digit hex hash"),
        ("properties.yaml", "  - zb: '0000.00001'\n    name: A Toy Reference", "  - zb: x\n    doi: y", "exactly one identifier"),
    ],
)
def test_validation_problems(layer, file, old, new, expected):
    edit(layer / file, old, new)
    problems = validate_pibase(load_pibase(layer))
    assert any(expected in p for p in problems), problems


def test_missing_layer(tmp_path):
    problems = validate_pibase(load_pibase(tmp_path / "nope"))
    assert any("does not exist" in p for p in problems)


def test_missing_file(layer):
    (layer / "traits.yaml").unlink()
    assert any("traits.yaml: missing" in p for p in validate_pibase(load_pibase(layer)))


# --- deduction ------------------------------------------------------------------


def test_deduce_forward_and_proof(layer):
    pb = load_pibase(layer)
    d = pb.deduce("S000001")
    assert d.ok
    assert d.values == {"P000001": True, "P000003": True, "P000002": True, "P000004": True}
    assert d.derivations["P000001"].asserted
    assert d.derivations["P000002"].theorem == "T000001"
    assert d.derivations["P000002"].support == ("P000003",)
    assert d.derivations["P000004"].theorem == "T000002"
    proof = d.proof(["P000004"])
    assert proof.theorems == ("T000001", "T000002")
    assert proof.assumptions == ("P000001", "P000003")


def test_deduce_contrapositive(layer):
    pb = load_pibase(layer)
    d = pb.deduce("S000002")  # not wobbly, so not smooth (T3 backwards)
    assert d.values["P000004"] is False
    assert d.derivations["P000004"].theorem == "T000003"
    assert d.derivations["P000004"].support == ("P000001",)
    d3 = pb.deduce("S000003")  # not sticky, so not very sticky (T1 backwards)
    assert d3.values == {"P000002": False, "P000003": False}


def test_deduce_contrapositive_of_conjunction():
    theorems = [thm("T1", {"and": [{"A": True}, {"B": True}]}, {"C": True})]
    d = deduce(theorems, {"A": True, "C": False})
    assert d.values["B"] is False
    assert d.derivations["B"].theorem == "T1"
    assert set(d.derivations["B"].support) == {"C", "A"}
    # Two unknown alternatives: nothing is forced.
    assert "B" not in deduce(theorems, {"C": False}).values


def test_deduce_or_in_conclusion():
    theorems = [thm("T1", {"A": True}, {"or": [{"B": True}, {"C": True}]})]
    assert deduce(theorems, {"A": True, "B": False}).values["C"] is True
    assert "C" not in deduce(theorems, {"A": True}).values
    d = deduce(theorems, {"A": True, "B": False, "C": False})
    assert not d.ok and d.contradiction.theorem == "T1"


def test_deduce_contradiction_and_proof():
    theorems = [thm("T1", {"A": True}, {"B": True}), thm("T2", {"B": True}, {"C": True})]
    d = deduce(theorems, {"A": True, "C": False})
    assert not d.ok
    proof = d.contradiction_proof()
    assert set(proof.theorems) == {"T1", "T2"}
    assert proof.theorems[-1] == d.contradiction.theorem
    assert proof.assumptions == ("A", "C")


def test_refute(layer):
    pb = load_pibase(layer)
    # Very sticky but not sticky contradicts T1.
    proof = pb.refute({"P000003": True, "P000002": False})
    assert proof is not None and proof.theorems == ("T000001",)
    assert proof.assumptions == ("P000002", "P000003")
    # Wobbly, sticky and not smooth contradicts T2.
    assert pb.refute({"P000001": True, "P000002": True, "P000004": False}).theorems == ("T000002",)
    assert pb.refute({"P000001": True, "P000002": False}) is None
    assert refute([], {"X": True}) is None


def test_fixture_has_no_contradictions(layer):
    pb = load_pibase(layer)
    assert all(pb.deduce(s).ok for s in pb.spaces)
