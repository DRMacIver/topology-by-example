"""Explicit forbidden assignments within the saved 42-dimensional projections."""

import json
from pathlib import Path

import pytest
from pysat.solvers import Solver

from topology_by_example.full_cubes import contexts
from topology_by_example.profile_dag import extract_theory_cnf


@pytest.mark.integration
def test_diagonal_projections(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/bounds/projection42.json"
    saved = json.loads(path.read_text())
    theory = extract_theory_cnf(real_content)

    def missing(sat, axes, *positive, negative):
        assert len(axes) == 42 and {*positive, negative} <= set(axes)
        row = [theory.var[p] for p in positive] + [-theory.var[negative]]
        assert not sat.solve(assumptions=row)

    sets = saved["selections"]
    assert len(sets) == 12
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as sat:
        assert sat.solve()
        for axes in sets[7:11]:
            missing(
                sat, axes, "countably-paracompact", "gdelta-diagonal", "hereditarily-lindelof",
                negative="subparacompact",
            )

    pfa = next(cs for guard, cs in contexts(real_content, theory) if guard == ("pfa",))
    with Solver(name="g4", bootstrap_with=pfa) as sat:
        assert sat.solve()
        missing(
            sat, sets[-1], "strongly-paracompact", "gdelta-diagonal",
            "countable-spread", "countable-dimensional", negative="subparacompact",
        )
        for axes in [saved["checked"], *sets[:7]]:
            positive = ["countable-dimensional", "countable-spread"]
            positive.append("t-d" if "t-d" in axes else "semi-hausdorff")
            assert set(positive) <= set(axes)
            big = "cardinality-2-to-c"
            small = "cardinality-less-than-2-to-c"
            assert len(axes) == 42 and {big, small} & set(axes)
            row = [theory.var[p] for p in positive]
            row.append(theory.var[big] if big in axes else -theory.var[small])
            assert not sat.solve(assumptions=row)
