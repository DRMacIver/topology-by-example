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


def test_frontier_uses_partial_witnesses_and_rejects_inconsistent_combinations():
    props = ["a", "b", "c"]
    # a and b cannot both hold; c is independent.
    models = [(a, b, c) for a in (False, True) for b in (False, True)
              for c in (False, True) if not (a and b)]
    witnesses = [{"a": False, "b": False}, {"a": True, "c": True},
                 {"b": True, "c": False}]
    result = module.minimal_frontier(props, models, witnesses, 3)
    assert ["a", "b"] not in result
    assert ["a", "~c"] in result
    assert ["~a", "~b"] not in result  # a partial row already witnesses this pair
    assert all(len(r) == 2 for r in result)


def test_frontier_detects_triple_with_all_pairs_witnessed():
    from itertools import product
    props = ["a", "b", "c"]
    models = list(product((False, True), repeat=3))
    witnesses = [dict(zip(props, m)) for m in models if m != (True, True, True)]
    assert module.minimal_frontier(props, models, witnesses, 3) == [["a", "b", "c"]]
    assert module.minimal_frontier(props, models, witnesses, 2) == []


def test_frontier_empty_evidence_cases():
    assert module.minimal_frontier(["a"], [], [], 3) == []
    assert module.minimal_frontier(["a"], [(True,)], [], 3) == [[]]
    assert module.minimal_frontier(["a"], [(True,)], [{}], 3) == [["a"]]


def test_frontier_matches_exhaustive_partial_assignment_oracle():
    import random
    from itertools import product

    rng = random.Random(749)
    props = ["a", "b", "c", "d"]
    universe = list(product((False, True), repeat=4))
    for _ in range(40):
        models = [m for m in universe if rng.randrange(3)]
        witnesses = [{p: v for p, v in zip(props, m) if rng.randrange(3)}
                     for m in models if rng.randrange(2)]
        unresolved = []
        for choices in product((None, False, True), repeat=4):
            literals = frozenset((p, v) for p, v in zip(props, choices) if v is not None)
            if len(literals) > 3:
                continue
            if not any(all(dict(zip(props, m))[p] == v for p, v in literals) for m in models):
                continue
            if any(all(w.get(p) == v for p, v in literals) for w in witnesses):
                continue
            unresolved.append(literals)
        expected = {r for r in unresolved if not any(s < r for s in unresolved)}
        actual = {frozenset((s.lstrip("~"), not s.startswith("~")) for s in row)
                  for row in module.minimal_frontier(props, models, witnesses, 3)}
        assert actual == expected
