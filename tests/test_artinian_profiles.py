"""Check the compact Artinian decision procedure against the catalogue."""

from importlib.util import module_from_spec, spec_from_file_location
from itertools import product
from random import Random
from zipfile import ZIP_BZIP2, ZipFile

import pytest
from pysat.solvers import Solver

from topology_by_example import REPO_ROOT

spec = spec_from_file_location("artinian_profiles", REPO_ROOT / "notes/artinian/classify.py")
artinian = module_from_spec(spec)
spec.loader.exec_module(artinian)


def test_count_and_example_match_truth_tables():
    rng = Random(72)
    for n in range(1, 7):
        for _ in range(32):
            clauses = [
                tuple(rng.choice((-1, 1)) * i for i in rng.sample(range(1, n + 1), rng.randint(1, n)))
                for _ in range(rng.randrange(12))
            ]
            models = [
                sum(1 << i for i, b in enumerate(bits) if b)
                for bits in product((False, True), repeat=n)
                if all(any(bits[abs(v) - 1] == (v > 0) for v in c) for c in clauses)
            ]
            count, example = artinian.solve(n, clauses)
            assert len(models) == count
            assert example in models if count else example is None
    assert artinian.solve(3, [()]) == (0, None)


@pytest.mark.integration
def test_every_exclusion_is_a_named_implication_and_needed_in_this_list(real_content):
    p = artinian.Profiles()
    assert len(p.rules) == 98
    for index, (name, clause) in enumerate(p.rules):
        t = real_content.theorems[name]
        assert t.kind == "implication" and t.status == "lean" and t.lean
        assert not t.axioms and not t.conditions
        expected = {(-1 if b else 1) * p.var[prop] for prop, b in t.hypotheses}
        if t.conclusion:
            prop, b = t.conclusion
            expected.add((1 if b else -1) * p.var[prop])
        assert set(clause) == expected
        rest = p.initial + tuple(c for i, (_, c) in enumerate(p.rules) if i != index)
        with Solver(name="g4", bootstrap_with=rest) as solver:
            assert solver.solve(assumptions=[-v for v in clause]), name
            example = sum(1 << (v - 1) for v in solver.get_model() if v > 0)
        result = p.explain(example)
        assert result["status"] == "zfc_refuted" and result["theorem"] == name


def test_partition_and_sorted_witness_lookup(tmp_path):
    p = artinian.Profiles()
    report = p.summary([], show=True)
    assert report["initial"] == 146_618_411
    assert report["zfc_refuted"] == 142_708_857
    assert report["surviving"] == 3_909_554
    assert report["by_status"] == {
        "zfc_witness": 1_113_395, "independent": 2_335_916, "cond_refuted_only": 460_243,
    }
    groups = report["by_condition"]
    assert {g: r["count"] for g, r in groups.items()} == {
        "zfc": 1_113_395, "ch": 575_392, "~ch": 937_836,
        "continuum-above-aleph-two": 362_444, "gap_c_power": 460_242,
        "continuum-at-least-aleph-omega": 1, "singular_gap_c_power": 1,
        "~no-measurable-cardinals": 460_243,
    }
    file = tmp_path / "witnesses"
    keys = {g: r["example"]["key"] for g, r in groups.items()}
    lines = sorted(f"{k} {g} example for {g}" for g, k in keys.items())
    file.write_text("\n".join(lines))
    archive = tmp_path / "witnesses.pyz"
    with ZipFile(archive, "w", compression=ZIP_BZIP2) as out:
        for block in (lines[:3], lines[3:7], lines[7:]):
            out.writestr("witnesses/" + block[0][:78], "\n".join(block) + "\n")
    for g, k in keys.items():
        row = p.explain(int(k, 16), witnesses=file)
        assert row["witness"] == f"example for {g}"
        assert row == p.explain(int(k, 16), witnesses=archive)
        assert row["status"] == (
            "zfc_witness" if g == "zfc" else
            "cond_refuted_only" if g == "~no-measurable-cardinals" else "independent"
        )
        example = groups[g]["example"]
        assert len(example["profile"]) == 312
        assert sum(1 << (p.var[s] - 1) for s in example["profile"] if s in p.var) == int(k, 16)
    with pytest.raises(ValueError, match="missing"):
        artinian.lookup(file, "0" * 78, "zfc")
    with pytest.raises(ValueError, match="unexpected hypothesis"):
        artinian.lookup(file, keys["ch"], "~ch")


def test_signed_filters_and_outside_search():
    p = artinian.Profiles()
    assert p.explain(0)["status"] == "outside_search"
    assert p.summary(["t0", "~t0"])["initial"] == 0
    with pytest.raises(ValueError, match="Unknown property"):
        p.summary(["misspelt"])
    report = p.summary(["finite", "~t0"])
    assert report["initial"] == 30_857 - 5_623
    assert report["surviving"] == 22_682 - 5_378
    assert set(report["by_condition"]) == {"zfc"}
    toronto = p.summary([
        "hereditarily-connected", "t0", "lindelof", "toronto", "~countable",
        "~cardinality-aleph-one", "cardinality-less-than-2-to-c",
    ])
    assert toronto["surviving"] == 2
    assert set(toronto["by_condition"]) == {"continuum-at-least-aleph-omega", "singular_gap_c_power"}


def test_minimum_distinguishing_set():
    p = artinian.Profiles()
    chosen, used = set(), 0
    examples = set()
    for columns, keys in p.blocks():
        assert len(keys) in (2, 3) and len(set(keys)) == len(keys) == len(columns) + 1
        chosen.update(columns)
        examples.update(keys)
        changes = 0
        for k in keys:
            assert "guard" in p.explain(k)
            changes |= k ^ keys[0]
        assert changes & used == 0
        used |= changes
    assert len(chosen) == 49
    assert len(examples) == 67
    assert sum(p.guard(k) == "zfc" for k in examples) == 60

    # Two copies of the theory agree on these coordinates. If any other
    # coordinate differed, swap the two copies to make it true on the left.
    n = len(p.props)

    def other(v):
        if abs(v) in chosen:
            return v
        return v + n if v > 0 else v - n

    both = p.final + tuple(tuple(map(other, cl)) for cl in p.final)
    with Solver(name="g4", bootstrap_with=both) as solver:
        assert solver.solve()
        for v in set(p.var.values()) - chosen:
            assert not solver.solve(assumptions=[v, -other(v)]), p.props[v - 1]
    key = next(p.blocks())[1][0]
    signs = p.explain(key, brief=True)["distinguishing_signs"]
    assert {abs(p.literal(v)) for v in signs} == chosen
    report = p.summary(signs)
    assert report["surviving"] == 1
    only, = report["by_condition"].values()
    assert int(only["example"]["key"], 16) == key
