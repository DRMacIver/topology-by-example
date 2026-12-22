"""Classify Artinian profiles by their cardinal requirements and recorded axiom contexts."""

from collections import Counter

from pysat.solvers import Solver

from topology_by_example.content import axiom_closure, consistency_covered, parse_literal
from topology_by_example.rows import open_engine

from classify import COFINALITY, EXCEPTIONS, REGIONS, Profiles, status

LARGE_POWER = ("ch", "power-continuum-at-least-aleph-omega")
# Sufficient contexts (with consistency references) on each side.
# A measurable cardinal is a strictly stronger consistency assumption.
CONTEXTS = {
    "ch": (("ch",), ("~ch",)),
    "~ch": (("~ch",), ("ch",)),
    "continuum-above-aleph-two": (("continuum-above-aleph-two",), ("ch",)),
    "continuum-at-least-aleph-omega": (("continuum-at-least-aleph-omega",), ("ch",)),
    "gap_c_power": (LARGE_POWER, ("gch",)),
    "singular_gap_c_power": (LARGE_POWER, ("gch",)),
    "~no-measurable-cardinals": (None, ("no-measurable-cardinals",)),
}


def clauses(c, th, context):
    assert consistency_covered(c, context), context
    known = axiom_closure(c, context)
    return [clause for ax, group in th.conditional_clauses.items()
            if known.issuperset(ax) for clause in group]


def check_exclusions(c, th, profiles):
    """Identify every extra clause with a theorem and verify the two SAT implications."""
    assert profiles.props == th.all_props and profiles.var == th.var
    assert len({name for name, _ in profiles.rules}) == len(profiles.rules) == 98
    for name, clause in profiles.rules:
        t = c.theorems[name]
        assert t.kind == "implication" and t.status == "lean" and t.lean, name
        assert not t.axioms and not t.conditions, name
        expected = {-th.lit(*h) for h in t.hypotheses}
        if t.conclusion is not None:
            expected.add(th.lit(*t.conclusion))
        assert tuple(sorted(expected, key=abs)) == clause, name
    active = (*th.ambient_units(["artinian"]), *th.zfc_clauses)
    for left, right in ((active, profiles.final), (profiles.final, active)):
        with Solver(name="g4", bootstrap_with=left) as solver:
            for clause in right:
                assert not solver.solve(assumptions=[-v for v in clause]), clause


def check_partition(c, th):
    """Count the independent regions and verify opposing exclusions, without using recipes."""
    profiles = Profiles()
    check_exclusions(c, th, profiles)
    for guard, pair in CONTEXTS.items():
        assert status(guard) == ("independent" if pair[0] else "cond_refuted_only")
        for context in pair:
            if context is not None:
                assert consistency_covered(c, context), context
    t = c.theorems["toronto-artinian-chain-power-interval-models"]
    assert t.kind == "general" and t.status == "lean" and t.axioms == LARGE_POWER
    assert t.lean == "TopologyByExample.LowerOrdinal.power_interval_models"
    engine = open_engine()
    n = engine.count_projected(th.all_props, ambient=["artinian"])["count"]
    assert n == th.count_zfc(ambient=["artinian"])[0]
    totals = Counter()
    base = (*th.zfc_clauses, *th.ambient_units(["artinian"]))
    prior = []
    for guard, code in REGIONS:
        group = code.split()
        units = [th.lit(*parse_literal(literal)) for literal in group]
        with Solver(name="g4", bootstrap_with=base) as solver:
            for earlier in prior:
                assert not solver.solve(assumptions=[*earlier, *units])
        prior.append(units)
        count = engine.count_projected(
            th.all_props, ambient=["artinian"], assumptions=[parse_literal(literal) for literal in group]
        )["count"]
        totals[guard] += count
        if guard in EXCEPTIONS:
            special = engine.count_projected(
                th.all_props, ambient=["artinian", *COFINALITY],
                assumptions=[parse_literal(literal) for literal in group],
            )["count"]
            assert special == 1
            totals[EXCEPTIONS[guard]] += special
            totals[guard] -= special
        if guard == "zfc":
            continue
        pos, neg = CONTEXTS[guard]
        if guard in EXCEPTIONS:
            # The stronger witness context works for the entire interval.
            pos, other = CONTEXTS[EXCEPTIONS[guard]]
            assert other == neg
        if pos:
            extra = clauses(c, th, pos)
            available = th.count_zfc(ambient=["artinian", *group], extra_clauses=extra)[0]
            assert count == available, (guard, pos, count, available)
        with Solver(name="g4", bootstrap_with=[*base, *clauses(c, th, neg)]) as solver:
            assert not solver.solve(assumptions=units), (guard, neg)
    assert totals.total() == n
    assert th.count_all_conditional_union(ambient=["artinian"])[0] == totals["zfc"]
    report = profiles.summary([])
    assert report["initial"] == 146_618_411 and report["surviving"] == n
    assert {g: data["count"] for g, data in report["by_condition"].items()} == totals
    return totals


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("The partition check requires assertions to be enabled")
    from topology_by_example.content import load_content
    from topology_by_example.profile_dag import extract_theory_cnf

    c = load_content()
    totals = check_partition(c, extract_theory_cnf(c))
    print(totals, totals.total())
