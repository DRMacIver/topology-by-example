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


@pytest.mark.parametrize("prefix", ["CompactProfile", "HomeomorphismProfile", "DomainProfile", "PolishProfile"])
def test_profile_index(tmp_path, prefix):
    from topology_by_example.expand_open_problems import ExistingOpenProblemsIndex

    c = fixture()
    module = f"TopologyByExample.OpenProblems.{prefix}s"
    entry = dict(lean_module=module, lean_name=module + f".{prefix}01", id="p", locator="")
    (tmp_path / f"{prefix}s.lean").write_text(f"""def {prefix}01 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), ¬(ToyAlpha X) ∧ ToyBeta X

end {module}
""")
    expected = [("alpha", False), ("beta", True)]
    assert miner.catalogue_targets(c, [entry], tmp_path) == ({"p": expected}, {}, [])
    index = ExistingOpenProblemsIndex(c, tmp_path / "catalogue.json", tmp_path / "FrontierMined" / "Admissions.lean")
    assert index.query_already_covered(expected) == f"{prefix}01"


def test_compact_open_cell_index(tmp_path):
    from topology_by_example.expand_open_problems import ExistingOpenProblemsIndex

    c = fixture()
    module = "TopologyByExample.OpenProblems.CompactOpenQuestions"
    entry = dict(lean_module=module, lean_name=module + ".Toy", id="p",
                 locator="Partial-match space cell (s001 / alpha)")
    (tmp_path / "CompactOpenQuestions.lean").write_text("""def Toy : Prop :=
  ToyAlpha ToySpace

end TopologyByExample.OpenProblems.CompactOpenQuestions
""")
    assert miner.catalogue_targets(c, [entry], tmp_path) == ({}, {"p": ("s001", "alpha")}, [])
    index = ExistingOpenProblemsIndex(c, tmp_path / "catalogue.json", tmp_path / "FrontierMined" / "Admissions.lean")
    assert ("s001", "alpha") in index.existing_space_props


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


def test_all_pairs_covers_named_operands_and_respects_reservations():
    c = fixture()
    del c.spaces["pair"]
    lits = [("alpha", False), ("beta", False), ("gamma", False)]
    r = miner.run(c, {"goal": lits, "reserved": lits}, {}, {}, [], 0, 1,
                  all_pairs=True, excluded={"reserved"}, deeper=3)
    assert r["candidates"] == {"goal": {"recipe": "sum(s001, s110)", "value": True}}
    assert r["evaluations"]["depth_1_sum"] == r["distinct_base_profiles"] ** 2


def test_gap_report_ignores_contradicted_goals():
    c = fixture()
    del c.spaces["s001"].values["beta"]
    r = miner.profile_search(c, {"candidate": [("beta", False), ("gamma", True)],
                                 "impossible": [("alpha", True), ("alpha", False)]},
                             operators=[], deeper=0)
    assert any(x["recipe"] == "s001" and x["missing"] == ["~beta"]
               and x["targets"] == ["candidate"] for x in r["near_misses"])


def test_auxiliary_does_not_guess_a_namespace_from_a_suffix(tmp_path):
    c = fixture()
    c.spaces["s001"].lean = {"type": "First.carrier"}
    path = tmp_path / "Aux.lean"
    path.write_text("""namespace Second
theorem wrong : ToyAlpha carrier := h
theorem explicit : ToyAlpha First.carrier := h
end Second
""")
    assert list(miner.auxiliary(c, parse_lean_file(path).decls)) == [
        ("s001", "alpha", True, "Second.explicit")]


def test_independence_leads_require_opposite_verified_branches():
    from dataclasses import replace
    from topology_by_example.content import Case

    c = fixture()
    s = c.spaces["s001"]
    for pos, neg, status, expected in [(False, True, "lean", True),
                                       (False, False, "lean", False),
                                       (True, False, "claimed", False)]:
        s.values["beta"] = replace(s.values["beta"], value="independent", cases=(
            Case(("ch",), pos, "lean", "underCH"), Case(("~ch",), neg, status, "withoutCH")))
        leads = miner.complementary_cells(c, {"p": ("s001", "beta")}, set())
        assert bool(leads) == expected
        if expected:
            assert leads["p"]["value_under_axiom"] is False
            assert not miner.complementary_cells(c, {"p": ("s001", "beta")}, {"p"})


def test_probe_uses_only_exact_lean_success_lines_and_leaves_source_unchanged(monkeypatch):
    import profile_conditions
    from types import SimpleNamespace

    c = fixture()
    from topology_by_example.content import Condition
    c.conditions["nonempty"] = Condition("nonempty", None, "Nonempty X", (), None)
    seen = []

    def fake_run(cmd, **kw):
        source = Path(cmd[-1]).read_text()
        seen.append(source)
        return SimpleNamespace(returncode=0, stdout="PROFILE_INSTANCE_0\nnot PROFILE_INSTANCE_1\n")

    monkeypatch.setattr(profile_conditions.subprocess, "run", fake_run)
    overlay, hits = profile_conditions.probe_conditions(c, ".")
    assert "Nonempty (ToySpace)" in seen[0]
    assert hits["s001"] == {"nonempty": "Nonempty (ToySpace)"}
    assert "nonempty" not in c.spaces["s001"].conditions
    assert "nonempty" in overlay.spaces["s001"].conditions


def test_checked_signatures_elaborates_short_names_at_the_full_type(tmp_path, monkeypatch):
    import problem_implications

    c = fixture()
    c.spaces["s001"].lean = {"type": "First.carrier"}
    path = tmp_path / "lean" / "Aux.lean"
    path.parent.mkdir()
    path.write_text("namespace Other\ntheorem no : ¬ ToyAlpha carrier := h\nend Other\n")
    monkeypatch.setattr(miner, "ROOT", tmp_path)

    def reject(root, imports, examples):
        assert imports == {"Aux"}
        (statement,) = examples.values()
        assert "First.carrier" in statement and statement.endswith(":= Other.no")
        return set()

    monkeypatch.setattr(problem_implications, "check_batch", reject)
    facts, counts = miner.checked_auxiliary(c, [path])
    assert facts == [] and counts == {"accepted": 0, "tried": 1}


def test_exact_search_shares_projections_without_conflating_signs_or_targets():
    c = fixture()
    del c.spaces["pair"]
    goal = [("alpha", False), ("beta", False), ("gamma", False)]
    queries = {("one", "000"): goal, ("two", "000"): goal,
               "partial": [("alpha", True)], "opposite": [("beta", True)]}
    ranked = miner.profile_search(c, queries, operators=["sum"], deeper=0)
    exact = miner.profile_search(c, queries, operators=["sum"], deeper=0, near_limit=0)
    assert exact["candidates"] == ranked["candidates"]
    assert exact["candidates"]["one", "000"]["recipe"] == "sum(s001, s110)"
    assert exact["candidates"]["two", "000"] == exact["candidates"]["one", "000"]
    assert exact["near_misses"] == []
