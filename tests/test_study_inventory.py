"""Projected enumeration must count rows, not extensions over hidden variables."""
import importlib.util
from pathlib import Path

import pytest
from pysat.solvers import Solver

spec = importlib.util.spec_from_file_location(
    "study_inventory", Path(__file__).parents[1] / "tools" / "study_inventory.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def test_projection_deduplicates_hidden_extensions_and_retires_blockers():
    with Solver(name="g4", bootstrap_with=[[1, 2], [3, -3]]) as solver:
        assert module.projected_models(solver, [1], 4) == [(False,), (True,)]
        assert module.projected_models(solver, [1, 2], 5) == [
            (False, True), (True, False), (True, True)]


def test_signed_coordinates_and_unconstrained_properties():
    with Solver(name="g4", bootstrap_with=[[1]]) as solver:
        assert module.projected_models(solver, [-1, 2], 3) == [(False, False), (False, True)]


def test_unsatisfiable_theory_has_no_patterns():
    with Solver(name="g4", bootstrap_with=[[1], [-1]]) as solver:
        assert module.projected_models(solver, [1], 2) == []


def test_limit_raises_and_does_not_poison_later_queries():
    with Solver(name="g4", bootstrap_with=[[1, -1]]) as solver:
        with pytest.raises(ValueError, match="more than 1"):
            module.projected_models(solver, [1], 2, limit=1)
        assert module.projected_models(solver, [1], 3) == [(False,), (True,)]


def test_existing_activation_rejected():
    with Solver(name="g4", bootstrap_with=[[1, 2]]) as solver:
        with pytest.raises(ValueError, match="fresh"):
            module.projected_models(solver, [1], 2)


def test_source_exclusions_do_not_shrink_canonical_inventory(tmp_path):
    from topology_by_example.content import load_content
    from topology_by_example.pibase import Atom, PiBase, PiTheorem

    content = load_content(Path(__file__).parent / "fixtures" / "content")
    content.spaces.clear()
    content.properties["alpha"].cross_ids["pi-base"] = "A"
    content.properties["beta"].cross_ids["pi-base"] = "B"
    source = PiBase(path=tmp_path)
    source.theorems["T1"] = PiTheorem("T1", Atom("B", True), Atom("A", True), (), "")
    report = module.inventory(content, source, ["alpha", "beta"], {}, 100)
    assert report["canonical_candidate_count"] == 3
    assert report["candidate_count"] == 2
    assert report["source_refuted_rows"] == ["01"]
    assert report["verified_patterns"] == 0
    assert report["construction_search"] is None


def test_saved_recipes_are_rederived_and_do_not_count_as_named_spaces(tmp_path):
    from topology_by_example.content import load_content
    from topology_by_example.pibase import PiBase

    def fresh_content():
        content = load_content(Path(__file__).parent / "fixtures" / "content")
        content.spaces.pop("pair")
        for theorem in content.theorems.values():
            theorem.status = "lean"
        for space in content.spaces.values():
            for value in space.values.values():
                if value.status == "proved":
                    value.status = "lean"
        return content

    content = fresh_content()
    source = PiBase(path=tmp_path)
    props = ["alpha", "beta", "gamma"]
    before = module.inventory(content, source, props, {}, 100)
    after = module.inventory(content, source, props, {}, 100,
                             witness_recipes=["sum(s110, s001)", "sum(s110,s001)"])
    assert after["verified_named_patterns"] == before["verified_named_patterns"]
    assert after["verified_patterns"] == before["verified_patterns"] + 1
    assert after["witness_recipes"] == ["sum(s110, s001)"]
    row = next(r for r in after["rows"] if r["pattern"] == "000")
    assert row["verified_witnesses"] == ["sum(s110, s001)"]
    # A saved expression is not a cached fact: reducing a proof's status removes its credit.
    content = fresh_content()
    content.theorems["sum-gamma"].status = "claimed"
    changed = module.inventory(content, source, props, {}, 100,
                               witness_recipes=after["witness_recipes"])
    row = next(r for r in changed["rows"] if r["pattern"] == "000")
    assert not row["verified_witnesses"]


@pytest.mark.parametrize("recipe", ["sum(s001, s110, s011)", "invented(s001)", "s001"])
def test_inventory_rejects_invalid_or_conditional_recipes(tmp_path, recipe):
    from topology_by_example.content import load_content
    from topology_by_example.pibase import PiBase

    content = load_content(Path(__file__).parent / "fixtures" / "content")
    if recipe == "s001":
        content.spaces["s001"].requires = ("CH",)
    with pytest.raises(ValueError):
        module.inventory(content, PiBase(path=tmp_path), ["alpha", "beta", "gamma"], {}, 100,
                         witness_recipes=[recipe])


def test_transitive_conditional_constructions_are_excluded_before_closure(tmp_path):
    import copy
    from topology_by_example.content import load_content
    from topology_by_example.pibase import PiBase
    from topology_by_example.frontier import closure

    c = load_content(Path(__file__).parent / "fixtures" / "content")
    c.spaces["s001"].requires = ("CH",)
    alias = copy.deepcopy(c.spaces["top"])
    alias.id = "conditional-alias"
    alias.operator = "sum"
    alias.args = ("s001", "s011")
    alias.values.clear()
    c.spaces[alias.id] = alias
    report = module.inventory(c, PiBase(path=tmp_path), ["alpha", "beta", "gamma"], {}, 100,
                              max_depth=2)
    assert {r["space"] for r in report["excluded_spaces"]} >= {"s001", alias.id}
    assert all("conditional-alias" not in n.text and "s001" not in n.text
               for n in closure(c, max_depth=2).witnesses)
    from topology_by_example.recipe_validation import validate_recipe
    validate_recipe(c, alias.id, ("CH",))
