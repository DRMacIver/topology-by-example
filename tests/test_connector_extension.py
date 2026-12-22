"""Regression tests for the connector functor on finite and infinite inputs."""

import pytest

from topology_by_example.cube_recipes import additional_suppliers
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf


@pytest.mark.integration
def test_connectors_retain_symmetry_while_adding_loops(real_content):
    recipe = "connector-extension(van-mill-boolean-group)"
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        _, row, _ = next(additional_suppliers(engine, (recipe,)))
    for p in ("path-connected", "first-countable", "baire", "has-isolated-point",
              "finitely-many-orbits", "torsion-homeomorphism-group",
              "abelian-homeomorphism-group", "homeomorphism-fixed-point-property"):
        assert row[p], p
    for p in ("finitely-generated-fundamental-group", "weakly-lindelof", "t1",
              "semiregular", "countable-homeomorphism-group"):
        assert not row[p], p


@pytest.mark.integration
def test_connector_symmetry_needs_a_nontrivial_base(real_content):
    # For a singleton base its tip and the second common point can be exchanged.
    names = ["connector-extension(one-point-space)", "connector-extension(discrete-three)"]
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        single, triple = (r for _, r, _ in additional_suppliers(engine, names))
    assert single["path-connected"] and not single["semiregular"]
    assert not single.get("rigid")
    assert triple["finite-homeomorphism-group"] and not triple["abelian-homeomorphism-group"]
    assert not triple["rigid"] and triple["homeomorphism-fixed-point-property"]
