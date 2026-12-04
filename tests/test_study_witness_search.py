"""Heuristic pruning must not turn guesses or conditional seeds into witnesses."""
import copy
import importlib.util
from pathlib import Path

import pytest

from topology_by_example.content import evaluate, load_content, parse_expr

spec = importlib.util.spec_from_file_location(
    "study_witness_search", Path(__file__).parents[1] / "tools" / "study_witness_search.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def fixture():
    c = load_content(Path(__file__).parent / "fixtures" / "content")
    c.spaces.pop("pair")
    for t in c.theorems.values():
        t.status = "lean"
    for s in c.spaces.values():
        for v in s.values.values():
            if v.status == "proved":
                v.status = "lean"
    return c


def test_search_finds_and_rederives_a_missing_sum():
    c = fixture()
    report = module.search(c, ["alpha", "beta", "gamma"], rounds=2)
    assert report["heuristic"] and not report["exhaustive"]
    values = []
    for recipe in report["recipes"]:
        row = evaluate(c, parse_expr(recipe), ())
        assert not row.contradictions
        values.append(tuple(row.derivations[p].value for p in ["alpha", "beta", "gamma"]))
    assert (False, False, False) in values


def test_retention_distinguishes_true_false_and_unknown():
    c = fixture()
    value = copy.deepcopy(next(iter(c.spaces["s001"].values.values())))
    c.spaces = {k: c.spaces[k] for k in ["s001", "s011", "s110"]}
    c.theorems.clear()
    c.conditions.clear()
    for s in c.spaces.values():
        s.values.clear()
    for sid, truth in [("s001", True), ("s011", False)]:
        v = copy.deepcopy(value)
        v.value = "true" if truth else "false"
        v.property = "alpha"
        v.space = sid
        c.spaces[sid].values["alpha"] = v
    assert module.search(c, ["alpha"], rounds=0)["retained"] == 3


def test_conditional_recipe_rejected_and_conditional_named_seed_omitted():
    c = fixture()
    c.spaces["s001"].requires = ["CH"]
    assert module.search(c, ["alpha"], rounds=0)["recipes"] == []
    with pytest.raises(ValueError, match="conditional seed"):
        module.search(c, ["alpha"], ["sum(s001, s110)"], rounds=0)


def test_cap_is_reported_without_claiming_exhaustion():
    report = module.search(fixture(), ["alpha", "beta", "gamma"], max_nodes=1)
    assert report["capped"] and not report["exhaustive"]
    assert report["retained"] == 1


@pytest.mark.parametrize("properties", [["alpha", "alpha"], ["missing"]])
def test_invalid_coordinates_rejected(properties):
    with pytest.raises(ValueError, match="properties"):
        module.search(fixture(), properties)


@pytest.mark.parametrize("recipe", ["sum(s001, s110, s011)", "invented(s001)"])
def test_invalid_recipe_rejected_even_before_seed_cap(recipe):
    with pytest.raises(ValueError):
        module.search(fixture(), ["alpha"], [recipe], rounds=0, max_nodes=1)


def test_transitive_conditional_seed_rejected():
    c = fixture()
    c.spaces["s001"].requires = ("CH",)
    c.spaces["top"].operator = "sum"
    c.spaces["top"].args = ("s001", "s110")
    with pytest.raises(ValueError, match="conditional seed"):
        module.search(c, ["alpha"], ["top"], rounds=0, max_nodes=1)


def test_stub_operator_and_named_cycle_rejected():
    c = fixture()
    c.operators["sum"].stub = True
    with pytest.raises(ValueError, match="stub operator"):
        module.search(c, ["alpha"], ["sum(s001, s011)"], rounds=0)
    c.operators["sum"].stub = False
    c.spaces["top"].operator = "sum"
    c.spaces["top"].args = ("top", "s001")
    with pytest.raises(ValueError, match="cyclic construction"):
        module.search(c, ["alpha"], rounds=0)


def test_auxiliary_properties_retain_distinct_representatives_and_unlock_construction():
    c = fixture()
    value = copy.deepcopy(next(iter(c.spaces["s001"].values.values())))
    c.spaces = {k: c.spaces[k] for k in ["s001", "s011"]}
    sum_alpha = copy.deepcopy(c.theorems["sum-alpha"])
    sum_beta = copy.deepcopy(c.theorems["sum-beta"])
    c.conditions.clear()
    for s in c.spaces.values():
        s.values.clear()
    # Both spaces share alpha=False, while s011 has beta=True and s001 has beta=False.
    for sid, beta_val in [("s001", "false"), ("s011", "true")]:
        va = copy.deepcopy(value)
        va.space, va.property, va.value = sid, "alpha", "false"
        vb = copy.deepcopy(value)
        vb.space, vb.property, vb.value = sid, "beta", beta_val
        c.spaces[sid].values = {"alpha": va, "beta": vb}
    # Add a transfer rule: sum(X, Y) has gamma=True when both arguments have beta=True.
    rule = copy.deepcopy(sum_alpha)
    rule.id = "sum-beta-to-gamma"
    rule.rule_property = None
    rule.rule = None
    rule.clauses = ((("arg1", "beta", False), ("arg2", "beta", False), ("result", "gamma", True)),)
    c.theorems = {"sum-alpha": sum_alpha, "sum-beta": sum_beta, "sum-beta-to-gamma": rule}

    plain = module.search(c, ["alpha", "gamma"], rounds=1)
    assert plain["auxiliary_properties"] == []
    assert plain["retained"] == 1
    assert plain["recipes"] == []

    augmented = module.search(c, ["alpha", "gamma"], auxiliary_properties=["beta"], rounds=1)
    assert augmented["auxiliary_properties"] == ["beta"]
    assert augmented["retained"] == 3
    assert augmented["recipes"] == ["sum(s011, s011)"]
    row = evaluate(c, parse_expr("sum(s011, s011)"), ())
    assert row.derivations["gamma"].value is True


@pytest.mark.parametrize("auxiliary", [["alpha", "alpha"], ["missing"]])
def test_invalid_auxiliary_properties_rejected(auxiliary):
    with pytest.raises(ValueError, match="auxiliary_properties"):
        module.search(fixture(), ["alpha"], auxiliary_properties=auxiliary)
