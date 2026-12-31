"""Evidence boundaries for the algebraic-topology inventory. No Lake build required."""

from __future__ import annotations

import csv
import importlib.util
from pathlib import Path
import sys
from types import SimpleNamespace

import pytest

spec = importlib.util.spec_from_file_location(
    "algebraic_topology", Path(__file__).parents[1] / "tools/algebraic_topology.py")
survey = importlib.util.module_from_spec(spec)
sys.modules["algebraic_topology"] = survey
spec.loader.exec_module(survey)


@pytest.mark.parametrize(("text", "topic"), [
    ("TopologyByExample.LocalHomotopy.SemiSimple", "fundamental"),
    ("TopologyByExample.AdmitsHSpaceStructure", "homotopy"),
    ("a strong deformation retract", "homotopy"),
    ("relative homotopy", "homotopy"),
    ("π₁-injectivity", "fundamental"),
    (r"\pi_{1}(X,x)", "fundamental"),
    ("πₙ(X)", "homotopy"),
    ("π₂(X, x)", "homotopy"),
    (r"\pi_{3}(Y)", "homotopy"),
    ("Seifert–van Kampen", "fundamental"),
    ("IsCoveringMap", "covering"),
    ("evenly covered", "covering"),
    ("singular chains", "homology"),
    ("a chain map", "homology"),
    ("shape theory", "homotopy"),
    ("Künneth", "homology"),
    ("H₁(X)", "homology"),
    ("H₁ (X)", "homology"),
    (r"H^{2}(X)", "cohomology"),
    ("CWHopf.cap", "cohomology"),
    ("cup product", "cohomology"),
    ("CW-complexes", "cells"),
    ("Lefschetz", "lefschetz"),
    ("locally path connected", "paths"),
    ("HFPP", "fixed"),
    ("IsAnrMetric", "retracts"),
    ("one-manifold", "manifolds"),
    ("geometric realisation", "polyhedra"),
])
def test_concepts_and_stem_shortcuts(text, topic):
    assert topic in survey.topics(text)


@pytest.mark.parametrize("text", [
    "compact-covering map", "sequence covering map", "IsSequenceCoveringMap",
    "CWNormal", "the Hurewicz property", "Hurewicz game", "Hurewicz theorem",
    "connected and locally compact", "countable open coverings", "cw.properties",
    "π₁ ((⇑π₁)^[j] x)",
    "π₁, π₂ ∈ S_ℕ",
    "(π₁ : L → Y₁) (π₂ : L → Y₂)",
    "IsClosedMap π₂ (S := V)",
    "exists_antichain_map",
    "the shape of a node",
    "hself H₁ (ucl_one_mem hB hH₁) x",
    "max H₁ (b ∧ γ)",
])
def test_ambiguous_vocabulary(text):
    assert not survey.topics(text)


def test_interface_and_module_name_signals():
    assert survey.band(survey.topics("closed retracts, path connected CW manifolds")) == "core"
    assert survey.band(survey.topics("locally path connected ANR")) == "interface"
    assert survey.band(survey.topics("simplicial complex")) == "interface"
    assert not survey.identifier_topics("_private.TopologyByExample.CircleHomotopy.0.Arithmetic.plus")
    name = "TopologyByExample.LocalHomotopy.OpenPathComponents"
    assert survey.identifier_topics(name) == {"paths"}
    assert survey.topics("cohomology") == {"cohomology"}
    assert len(survey.BY_PROPERTY) == sum(map(len, survey.PROPERTIES.values()))


def test_paths():
    p = Path("lean/TopologyByExample/OpenProblems/Resolved/Local.lean")
    assert survey.layer(p) == "solutions"
    assert survey.module(p) == "TopologyByExample.OpenProblems.Resolved.Local"
    assert survey.layer(Path("lean/TopologyByExample/OpenProblems.lean")) == "questions"
    assert survey.layer(Path("lean/TopologyByExample/Wip/CW.lean")) == "work in progress"
    assert survey.layer(Path("lean/TopologyByExample.lean")) == "library"
    assert survey.module(Path("lean/HilbertSmith/TauCeti/X.lean")) == "TauCeti.X"
    assert survey.module(Path("lean/Moise/DifferentialGeometry/Topology/X.lean")) == (
        "DifferentialGeometry.Topology.X"
    )
    assert survey.module(Path("lean/ComplexDynamics/MLC/X.lean")) == "MLC.X"
    assert survey.module(Path("lean/OAI/A.lean")) == "OAI.A"
    assert survey.module(Path("lean/Textbooks/Engelking/X.lean")) == "Engelking.X"


def test_cyclic_chain_of_definitions_does_not_change_direct_hits():
    tags = {"a": {"homology"}, "c": {"fundamental"}}
    edges = {"a": {"b"}, "b": {"c"}, "c": {"b"}, "d": {"a", "extra"}}
    answer = survey.propagate_questions(tags, edges)
    assert answer["b"] == answer["c"] == {"fundamental"}
    assert answer["d"] == answer["a"] == {"homology", "fundamental"}
    assert tags == {"a": {"homology"}, "c": {"fundamental"}}


def test_proof_and_statement_are_independent(tmp_path):
    question = "TopologyByExample.OpenProblems.Q"
    helper = "TopologyByExample.Condition"
    proof = "TopologyByExample.InTheLibrary"
    auxiliary = "_private.TopologyByExample.Library.0.helper"
    evidence = survey.CatalogueEvidence({question}, {proof})
    evidence.compiled_module([
        ("A", question, "def", ["Prop"], [helper]),
        ("A", helper, "def", [], ["SimplyConnectedSpace"]),
    ])
    evidence.compiled_module([
        ("B", proof, "theorem", [question, "ContractibleSpace"], [question, auxiliary]),
        ("B", auxiliary, "theorem", ["FixedPointProperty"], ["SingularHomology"]),
        ("B", "unused", "theorem", [], ["CupProduct"]),
    ])
    assert evidence.statements()[question] == {"fundamental"}
    assert evidence.proofs[proof] == {"homology"}
    problem = SimpleNamespace(
        id="q", state="solved", survivor="", rating=40, title="Question",
        statement_prose="", standing_assumptions=[], lean_name=question,
        lean_file="Q.lean", lean_line=12, awards=[
            SimpleNamespace(lean_declaration=proof, forcing_declaration="also.checked"),
        ],
    )
    survey.scan_questions(tmp_path, [problem], evidence)
    [row] = csv.DictReader((tmp_path / "questions.csv").read_text().splitlines())
    assert row["formal_topics"] == "fundamental"
    assert row["solution_topics"] == "homology"
    assert row["unindexed_solutions"] == "also.checked"
    assert row["scope"] == "core"
    evidence.direct[question] = set()
    evidence.dependencies.clear()
    assert next(survey.question_rows([problem], evidence))[4] == ""


def test_source_separates_type_body_comments_and_names(monkeypatch):
    decl = SimpleNamespace(
        context_variables=["[PathConnectedSpace X]"], name="CW.example",
        kind="theorem", line=1, end_line=3, hypotheses_text="",
        conclusion_text="ContractibleSpace X",
    )
    monkeypatch.setattr(survey, "parse_lean_file", lambda _: SimpleNamespace(decls=[decl]))
    code = ("theorem example : ContractibleSpace X := by\n"
            "  -- unrelated cohomology\n"
            "  exact viaHomology")
    [(_, _, _, own, sig, body)] = survey.source_declarations(Path("X.lean"), code)
    assert own == {"cells"}
    assert sig == {"homotopy", "paths"}
    assert body == {"homology"}


def test_compiled_scan_records_individual_references(monkeypatch, tmp_path):
    mod = "TopologyByExample.Spaces.Example"
    source = Path("lean/TopologyByExample/Spaces/Example.lean")
    (tmp_path / source).parent.mkdir(parents=True)
    (tmp_path / source).write_text("-- no lexical matches\n")
    monkeypatch.setattr(survey, "REPO_ROOT", tmp_path)
    monkeypatch.setattr(survey, "built_modules", lambda: {mod})
    monkeypatch.setattr(survey, "compiled_declarations", lambda _: [
        (mod, "name", "theorem", ["unknown", "ContractibleSpace"], ["vanKampen", "Nat"]),
        (mod, "empty", "def", [], []),
    ])
    survey.scan_lean([source], tmp_path, [], compiled=True)
    [row] = csv.DictReader((tmp_path / "modules.csv").read_text().splitlines())
    assert row["topics"] == "fundamental homotopy"
    assert row["declarations"] == "2"
    records = list(csv.DictReader((tmp_path / "uses.csv").read_text().splitlines()))
    assert [(r["part"], r["references"]) for r in records] == [
        ("type", '["ContractibleSpace"]'), ("body", '["vanKampen"]')]
    assert survey.table_info(tmp_path / "declarations.csv")["rows"] == 1
    with pytest.raises(ValueError, match="Missing tracked sources"):
        survey.scan_lean([], tmp_path, [], compiled=True)


def test_pathlib_is_not_path_connectedness(tmp_path, monkeypatch):
    monkeypatch.setattr(survey, "REPO_ROOT", tmp_path)
    (tmp_path / "a.py").write_text("from pathlib import Path\n# directed acyclic graph")
    (tmp_path / "b.py").write_text("from pathlib import Path\n# van Kampen")
    assert list(survey.tool_rows([Path("a.py"), Path("b.py")])) == [
        ("b.py", "root", "core", "fundamental")]


def test_space_profiles_distinguish_direct_derived_conditional_and_unproved(tmp_path, monkeypatch):
    prop = "contractible"
    monkeypatch.setattr(survey, "BY_PROPERTY", {prop: "homotopy"})
    cells = {
        "explicit": (True, "lean"),
        "derived": (True, "lean"),
        "negative": (False, "lean"),
        "unverified": (True, "draft"),
        "undecided": None,
        "conditional": (False, "lean"),
    }
    explicit = SimpleNamespace(bool_value=True, status="lean")
    c = SimpleNamespace(properties={prop: SimpleNamespace(lean="ContractibleSpace X")}, spaces={
        key: SimpleNamespace(name=key, family=None, operator=None,
                             values={prop: explicit} if key == "explicit" else {})
        for key in cells
    })
    monkeypatch.setattr(survey, "space_requirements",
                        lambda _, key: ("hypothesis",) if key == "conditional" else ())
    monkeypatch.setattr(survey, "prefetch_space_rows", lambda *args: None)
    monkeypatch.setattr(survey, "space_row", lambda _, key: SimpleNamespace(
        contradictions=[], known_each=lambda props: [cells[key]]))
    survey.scan_profiles(c, tmp_path)
    rows = csv.DictReader((tmp_path / "profiles.csv").read_text().splitlines())
    assert {r["space"]: r[prop] for r in rows} == {
        "explicit": "+", "derived": "+", "negative": "-", "unverified": "?",
        "undecided": "?", "conditional": "-",
    }
    [total] = csv.DictReader((tmp_path / "properties.csv").read_text().splitlines())
    assert (total["yes"], total["no"], total["unknown"], total["direct"]) == ("2", "1", "2", "1")
    assert total["conditional_no"] == "1"


def test_role_qualified_property_references():
    rule = SimpleNamespace(hypotheses=[("connected", False)], conclusion=("aspherical", True),
                           rule_property="contractible", concerns={"properties": ["simply-connected"]},
                           clauses=[[("summand", "acyclic", False)]])
    assert survey.theorem_properties(rule) == {
        "connected", "aspherical", "contractible", "simply-connected", "acyclic"}
