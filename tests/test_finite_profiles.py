"""Replay the guarded finite-space clauses independently of catalogue search."""

from pysat.solvers import Solver

from topology_by_example.finite_profiles import COORDINATES, COVER, finite_t0_clauses


def _variables():
    props = ["subsingleton" if p == "size-one" else p for p in COORDINATES]
    return {p: i for i, p in enumerate([*props, "finite", "t0"], 1)}


def test_finite_clauses_have_both_guards_and_no_extra_variables():
    var = _variables()
    assert len(var) == 34
    assert not finite_t0_clauses({"finite": 1, "t0": 2})
    clauses = finite_t0_clauses(var)
    assert len(COVER) == 83 and len(clauses) == 84
    for cl in clauses:
        assert -var["finite"] in cl and -var["t0"] in cl
        assert all(1 <= abs(lit) <= len(var) for lit in cl)


def test_finite_singleton_substitution_both_polarities():
    var = _variables()
    e, s = var["empty-space-property"], var["subsingleton"]
    unguarded = [set(cl) - {-var["finite"], -var["t0"]} for cl in finite_t0_clauses(var)]
    # A singleton has a dispersion point. A discrete space with HFPP is a singleton.
    d, f = var["discrete"], var["homeomorphism-fixed-point-property"]
    h = var["has-dispersion-point"]
    assert {h, e, -s} in unguarded
    assert {-d, -f, s} in unguarded
    assert {-d, -f, -e} in unguarded


def test_finite_projections_match_the_classification():
    var = _variables()
    e, s = var["empty-space-property"], var["subsingleton"]
    # Empty carriers are subsingletons, making all 32 catalogue values recoverable.
    base = ((var["finite"],), (var["t0"],), (-e, s))
    words = set()
    with Solver(name="g4", bootstrap_with=base + finite_t0_clauses(var)) as solver:
        for model in solver.enum_models():
            values = {p: model[v - 1] > 0 for p, v in var.items()}
            values["size-one"] = values["subsingleton"] and not values["empty-space-property"]
            assert all(any(values[p] == v for p, v in clause) for clause in COVER)
            words.add(tuple(values[p] for p in COORDINATES))
    assert len(words) == 2260
    assert len({w[:22] + w[-1:] for w in words}) == 230
