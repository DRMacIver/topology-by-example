"""Exercise the solution miner on synthetic statements and space profiles."""
import importlib.util
from pathlib import Path

import pytest

from topology_by_example.content import evaluate, load_content
from topology_by_example.lean_index import parse_lean_file
from topology_by_example.recipe_validation import ConditionalRecipe

spec = importlib.util.spec_from_file_location(
    "solution_witness_search", Path(__file__).parents[1] / "tools/solution_witness_search.py")
miner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(miner)


def fixture():
    content = load_content(Path(__file__).parent / "fixtures" / "content")
    content.spaces["s001"].lean = {"type": "ToySpace"}
    return content


def test_whole_statements_and_internal_conjunctions():
    content = fixture()
    content.properties["gamma"].lean = "∀ x : X, A x ∧ B x"
    source = """def RowMUA1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), ToyAlpha X ∧ (∀ x : X, A x ∧ B x)

def RowMUA2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), ToyAlpha X ∧ Unsupported X

def PartialMatch : Prop := ToyAlpha ToySpace
"""
    problems = [{"lean_name": name, "id": name, "locator": locator} for name, locator in
                [("RowMUA1", ""), ("RowMUA2", ""),
                 ("PartialMatch", "Partial-match space cell (s001 / alpha)")]]
    rows, cells, skipped = miner.targets(content, problems, source)
    assert rows == {"RowMUA1": [("alpha", True), ("gamma", True)]}
    assert cells == {"PartialMatch": ("s001", "alpha")}
    assert skipped == ["RowMUA2"]


def test_auxiliary_excludes_hypotheses_private_and_ambiguous_types(tmp_path):
    content = fixture()
    path = tmp_path / "Aux.lean"
    path.write_text("""theorem direct : ¬ ToyAlpha ToySpace := h
private theorem hidden : ToyAlpha ToySpace := h
theorem conditional (h : P) : ToyAlpha ToySpace := h'
theorem implication : P → ToyAlpha ToySpace := h'
""")
    ds = parse_lean_file(path).decls
    assert list(miner.auxiliary(content, ds)) == [("s001", "alpha", False, "direct")]
    content.spaces["s011"].lean = {"type": "ToySpace"}
    assert not list(miner.auxiliary(content, ds))


def test_search_uses_solved_cell_without_mutating_source():
    c = fixture()
    del c.spaces["s001"].values["beta"]
    assert evaluate(c, "s001").get("beta") is None
    rows = {"goal": [("alpha", False), ("beta", False), ("gamma", False)]}
    solved = {"old": {"resolution": "disproved", "lean_declaration": "Prior.noBeta"}}
    result = miner.run(c, rows, {"old": ("s001", "beta")}, solved, [], 1, 20, ["s110"])
    assert result["unverified"]
    assert result["candidates"] == {"goal": {"recipe": "sum(s001, s110)", "value": True}}
    assert "beta" not in c.spaces["s001"].values
    assert evaluate(c, "s001").get("beta") is None


def test_contradictions_and_conditional_inputs():
    c = fixture()
    with pytest.raises(ValueError, match="conflicting signature"):
        miner.enrich(c, [("s001", "beta", True, "Wrong")])
    c.spaces["s001"].requires = ("ch",)
    _, evidence = miner.enrich(c, [("s001", "beta", False, "OnlyCH")])
    assert not evidence
    with pytest.raises(ConditionalRecipe):
        miner.run(c, {}, {}, {}, [], 0, 20, ["s001"])


def test_explicit_witnesses_skip_comments_and_only_supply_seeds():
    c = fixture()
    c.spaces["s011"].lean = {"type": "Ignored"}
    hits = miner.witness_seeds(c, [("A.lean", """-- ⟨Ignored, inferInstance, h⟩
    refine ⟨ToySpace, inferInstance, ?_⟩""")])
    assert hits == {"s001": ["A.lean"]}
    assert "alpha" not in c.spaces["s001"].values
