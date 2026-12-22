"""Check the partition-space recipes against both full-theory enumerators."""

from collections import Counter
from dataclasses import replace

import pytest

from topology_by_example import REPO_ROOT, _query
from topology_by_example.profile_dag import extract_theory_cnf


@pytest.fixture
def partitions(monkeypatch):
    monkeypatch.syspath_prepend(str(REPO_ROOT))
    from notes.partitions import classify

    return classify


def test_construction_counts(partitions):
    recipes = partitions.recipes()
    assert Counter(r["theorem"] for _, r in recipes.values()) == {
        "uniform_blocks": 52, "without_paths": 430,
        "few_with_paths": 79, "many_with_paths": 64,
    }
    for signs, (guard, recipe) in recipes.items():
        flags = dict(zip(partitions.TESTS, signs, strict=True))
        assert flags["homogeneous"] == (recipe["theorem"] == "uniform_blocks")
        if guard.startswith("room_"):
            assert flags["locally-injectively-path-connected"]
            assert not flags["finitely-many-orbits"]
            assert flags["cardinality-at-most-2-to-c"]
            assert flags["cardinality-2-to-c"] == guard.startswith("room_power")


@pytest.mark.integration
def test_full_partition_search(real_content, partitions):
    rows = partitions.replay(real_content)
    assert Counter(r["status"] for r in rows.values()) == {
        "zfc_refuted": 627, "zfc_witness": 212, "independent": 381, "large_cardinal": 107,
    }
    assert Counter(r["guard"] for r in rows.values() if "guard" in r) == {
        "zfc": 212, "ch": 61, "~ch": 145, "continuum-above-aleph-two": 52,
        "gap_c_power": 80, "gap_c_power+~ch": 11, "room_gap": 14, "room_gap+~ch": 2,
        "room_power": 14, "room_power+~ch": 2,
        "~no-measurable-cardinals": 94, "~no-measurable-cardinals+~ch": 13,
    }
    assert Counter(r["theorem"] for r in rows.values() if "theorem" in r) == dict(
        zip(partitions.RULES, (173, 31, 340, 48, 20, 15), strict=True)
    )
    assert len(partitions.select(rows, ["artinian"])) == 75
    assert len(partitions.select(rows, ["~artinian", "homogeneous"])) == 52
    large = partitions.select(rows, ["~below-measurable"])
    assert {k for k, r in rows.items() if r["status"] == "large_cardinal"} == {
        k for k, r in large.items() if r["status"] != "zfc_refuted"
    }
    assert not partitions.select(rows, ["~partition-topology"])

    var = partitions.Profiles().var
    theory = extract_theory_cnf(real_content)
    live = {k for k, r in rows.items() if r["status"] != "zfc_refuted"}
    projector = _query.Projector(theory.nvars, list(theory.zfc_clauses))
    keys = projector.project_signed([theory.var[p] for p in reversed(var)],
                                    [theory.var["partition-topology"]], len(live), 1 << 58)
    assert isinstance(keys, list)
    assert {int(s, 2) for s in keys} == live


@pytest.mark.integration
def test_later_laws_and_properties_are_harmless(real_content, partitions, monkeypatch):
    """The frozen search survives a new property, listed first, and new true laws."""
    old = extract_theory_cnf(real_content)
    names = ("a-new-property", *old.all_props)
    var = {p: i for i, p in enumerate(names, 1)}

    def shift(clauses):
        return tuple(tuple(v + 1 if v > 0 else v - 1 for v in cl) for cl in clauses)

    new = (
        (-var["partition-topology"], var["alexandrov"], var["compact"]),
        (-1, var["homogeneous"]),
    )
    later = replace(old, all_props=names, var=var, zfc_clauses=shift(old.zfc_clauses) + new,
                    conditional_clauses={
                        guard: (*shift(cls), (1, var["homogeneous"]))
                        for guard, cls in old.conditional_clauses.items()})
    expected = partitions.replay(real_content)
    monkeypatch.setattr(partitions, "extract_theory_cnf", lambda c: later)
    assert partitions.replay(real_content) == expected
