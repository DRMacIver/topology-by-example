"""Orbit transfers used in the obstruction to the proposed βℕ witnesses."""

import pytest
from pysat.solvers import Solver

from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf


@pytest.mark.integration
def test_kolmogorov_orbit_transfers(real_content):
    quotient = "kolmogorov-quotient"
    properties = (
        "finitely-many-orbits", "open-orbits", "homogeneous", "bihomogeneous",
        "strongly-2-homogeneous", "strongly-locally-homogeneous", "countable-dense-homogeneous",
    )
    with OperatorEngine(real_content, extract_theory_cnf(real_content), only={quotient}) as engine:
        for prop in properties:
            result = engine.forced_result_literals(quotient, {prop: True}, check_props=[prop])
            assert result is not None and result.get(prop), prop


@pytest.mark.integration
def test_beta_nat_orbit_obstructions(real_content):
    theory = extract_theory_cnf(real_content)
    var = theory.var
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as sat:
        for orbit in ("finitely-many-orbits", "open-orbits"):
            for props in (
                ("semiregular", "countable-pi-weight"),
                ("r1", "countable-pi-character", "density-at-most-c"),
                ("r0", "finite-dimensional", "countable-pi-character", "density-at-most-c"),
            ):
                assumptions = [var[orbit], *(var[p] for p in props)]
                assert sat.solve(assumptions=assumptions)
                assert not sat.solve(assumptions=[*assumptions, var["contains-beta-nat"]])
