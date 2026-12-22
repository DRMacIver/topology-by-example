"""Two separate consistency arguments for twelve saved projections of dimension 42."""

import json
from pathlib import Path

import pytest
from pysat.solvers import Solver

from topology_by_example.full_cubes import contexts
from topology_by_example.profile_dag import extract_theory_cnf


@pytest.mark.integration
def test_spread_projections(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/bounds/projection42.json"
    saved = json.loads(path.read_text())
    theory = extract_theory_cnf(real_content)
    clauses = next(cs for guard, cs in contexts(real_content, theory) if guard == ("pfa",))
    with Solver(name="g4", bootstrap_with=clauses) as sat:
        assert sat.solve()
        for axes in [saved["checked"], *saved["selections"][:7]]:
            signs = {"countable-spread": True, "countable-dimensional": True}
            signs["t-d" if "t-d" in axes else "semi-hausdorff"] = True
            if "weight-at-most-c" in axes:
                signs["weight-at-most-c"] = True
            else:
                signs.update({"separable": True, "semiregular": True})
            if "cardinality-2-to-c" in axes:
                signs["cardinality-2-to-c"] = True
            else:
                signs["cardinality-less-than-2-to-c"] = False
            assert len(axes) == 42 and signs.keys() <= set(axes)
            row = [theory.var[p] if value else -theory.var[p] for p, value in signs.items()]
            assert not sat.solve(assumptions=row)


@pytest.mark.integration
def test_miller_projections(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/bounds/projection42.json"
    saved = json.loads(path.read_text())
    theory = extract_theory_cnf(real_content)
    clauses = next(cs for guard, cs in contexts(real_content, theory) if guard == ("miller-principles",))
    signs = {"semi-hausdorff": True, "countable-strong-fan-tightness": True, "reznichenko": False}
    with Solver(name="g4", bootstrap_with=clauses) as sat:
        assert sat.solve()
        for axes in saved["selections"][7:11]:
            assert len(axes) == 42 and signs.keys() <= set(axes)
        row = [theory.var[p] if value else -theory.var[p] for p, value in signs.items()]
        assert not sat.solve(assumptions=row)
