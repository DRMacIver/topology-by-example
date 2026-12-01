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
