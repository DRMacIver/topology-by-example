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
