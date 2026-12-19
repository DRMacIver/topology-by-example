"""Regression tests for the forms actually used by the frontier."""
from dataclasses import replace
from pathlib import Path
from types import SimpleNamespace

import pytest

from topology_by_example.content import load_content
from topology_by_example.forcing_discovery import _new_side, _obstructions, parse_frontier_literals
from topology_by_example.frontier_queries import FrontierParser, FrontierQuery

EXISTS = "def P : Prop := ∃ (X : Type) (_ : TopologicalSpace X), "
CCC = ("∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → "
       "S.PairwiseDisjoint id → S.Countable")


def test_signed_literals_and_generated_abbreviations():
    source = ("/-- Ignore ∃ (X : Type) (_ : TopologicalSpace X), T2Space X. -/\n"
              + EXISTS + "TopologicalSpace.SeparableSpace X ∧\n"
              "¬(TopologyByExample.CountablyTightSpace X) ∧ "
              "(¬(Cardinal.mk X ≤ Cardinal.continuum)) ∧ SeparableSpace X")
    assert parse_frontier_literals(source) == (
        ("separable", True), ("countable-tightness", False), ("cardinality-at-most-c", False))
    assert parse_frontier_literals(EXISTS + "CardinalityAtMostContinuum X") == (
        ("cardinality-at-most-c", True),)


@pytest.mark.parametrize("prefix,sign", [("", True), ("¬", False), ("¬ ¬", True)])
def test_chain_condition_polarity(prefix, sign):
    source = EXISTS + f"CompactSpace X ∧ ({prefix}({CCC})) ∧ T2Space X"
    assert parse_frontier_literals(source) == (
        ("compact", True), ("countable-chain-condition", sign), ("t2", True))


@pytest.mark.parametrize("tail", [
    "CompactSpace X ∧ Unknown X", "CompactSpace X ∧ ¬ (CompactSpace X)",
    "CompactSpace X ∧", "((CompactSpace X])", "My.CompactSpace X", "T2SpaceX",
    "T2Space X ∨ CompactSpace X", "¬(CompactSpace X ∧ SeparableSpace X)",
    CCC.replace("IsOpen", "IsClosed"), f"(({CCC}) ∨ False)",
])
def test_reject_partial_or_ambiguous(tail):
    assert not parse_frontier_literals(EXISTS + tail)
    assert not parse_frontier_literals("¬ (" + EXISTS + "T2Space X)")


def test_registry_and_nonexistential_forms():
    parser = FrontierParser([("new", "A X"), ("other", "B X"), ("both", "C X ∧ D X")],
                            [("carrier", "TopologyByExample.Space")])
    assert parser.parse(EXISTS + "¬(C X ∧ D X)") == FrontierQuery("existential", (("both", False),))
    assert parser.parse("def P : Prop := A Space") == FrontierQuery("named", (("new", True),), "carrier")
    universal = "∀ (X : Type) [TopologicalSpace X], A X → ¬B X"
    assert parser.parse(universal) == FrontierQuery("universal", (("new", True), ("other", True)))
    assert not parse_frontier_literals(universal)
    assert not FrontierParser([("a", "A X"), ("b", "A X")]).parse(EXISTS + "A X")


def test_obstruction_uses_full_chain_and_separates_assumptions():
    c = load_content(Path(__file__).parent / "fixtures/content")
    rule = c.theorems["alpha-implies-beta"]
    c.theorems["extra"] = replace(rule, id="extra", hypotheses=(("beta", True),),
                                  conclusion=("gamma", True), axioms=("ch",))
    c.theorems["incomplete"] = replace(c.theorems["extra"], id="incomplete", axioms=(), status="draft")
    results = list(_obstructions(c, {
        "conditional": (("alpha", True), ("gamma", False)),
        "unconditional": (("alpha", True), ("beta", False)),
        "possible": (("alpha", True), ("gamma", True)),
    }))
    assert results == [
        ("unconditional", (), ("alpha-implies-beta",)),
        ("conditional", ("ch",), ("alpha-implies-beta", "extra")),
    ]


def test_half_awards_and_model_questions():
    half = SimpleNamespace(known_sides=("consistent_not",), model_question="")
    model = SimpleNamespace(known_sides=(), model_question="consistent")
    for entry in (half, model):
        assert _new_side(entry, "consistent")
        assert not _new_side(entry, "consistent_not")


@pytest.mark.integration
def test_catalogue_profile_shapes():
    """Cover the three profile modules outside the FrontierMined namespace too."""
    from topology_by_example import REPO_ROOT
    from topology_by_example.expand_open_problems import _parse_frontier_lean_defs

    root = REPO_ROOT / "lean/TopologyByExample/OpenProblems"
    for module, prefix in [
        ("PolishProfiles", "PolishProfile"),
        ("HomeomorphismProfiles", "HomeomorphismProfile"),
        ("CompactProfiles", "CompactProfile"),
        ("FrontierMined/Curated100Shard05", "Curated100Frontier"),
    ]:
        rows = [(name, body) for name, body in _parse_frontier_lean_defs(root / f"{module}.lean")
                if name.startswith(prefix)]
        assert rows
        for name, body in rows:
            assert parse_frontier_literals(body), name


def test_construction_profiles():
    from topology_by_example.forcing_discovery import _construction_witnesses

    c = load_content(Path(__file__).parent / "fixtures/content")
    c.spaces["s001"] = replace(c.spaces["s001"], requires=("ch",))
    # Toy values lack Lean status until explicitly promoted here.
    c.spaces["s110"].values["alpha"] = replace(c.spaces["s110"].values["alpha"], status="lean")
    c.theorems["sum-alpha"] = replace(c.theorems["sum-alpha"], status="lean")
    queries = {"hit": (("alpha", True),), "missing": (("alpha", True), ("gamma", False))}
    recipes = ["sum(X, sum(s110, X))", "sum(X,sum(s110,X))"]
    hits = list(_construction_witnesses(c, queries, recipes))
    assert ("hit", "sum(s110, sum(s110, s110))") in hits
    assert len(hits) == len(set(hits))
    assert all(pid == "hit" and "pair" not in expr and "s001" not in expr for pid, expr in hits)


@pytest.mark.parametrize("text", [
    "X", "sum(s110, s110)", "sum(X)", "sum(X, no-such-space)", "sum(X,X)!", "sum(X, pair)",
])
def test_reject_invalid_or_conditional_constructions(text):
    from topology_by_example.forcing_discovery import _construction_witnesses

    c = load_content(Path(__file__).parent / "fixtures/content")
    c.spaces["s001"] = replace(c.spaces["s001"], requires=("ch",))
    with pytest.raises(ValueError):
        list(_construction_witnesses(c, {"question": (("alpha", True),)}, [text]))
