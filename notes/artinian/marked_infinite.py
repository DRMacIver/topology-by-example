"""Exceptional singleton and doubleton fibres over an infinite Artinian quotient."""
from __future__ import annotations

from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
from marked import KQ, guard, solve_quotients
from products import hypotheses

PAGE = "infinite-marked-indiscrete-fibres"
SIZES = tuple(k for k in chains.CELLS if k.finite is None)
BY_SIG = {tuple(k.facts().values()): i for i, k in enumerate(SIZES)}


def bases(c, th, decisions, case, *, extra_properties=(), evidence=None):
    """Choose kappa=countable, or any available target at least as large as X.

    For equal comparison patterns take kappa=|X|. Otherwise compatible
    cells in SIZES are in increasing order. For the countable parameter
    with uncountable X, the output size is |X| instead.
    """
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(1 << j for j in {abs(i) - n - 1 for cl in cnf if any(abs(l) <= n for l in cl)
                                    for i in cl if abs(i) > n})
    extra = ("locally-countable", "countable", "cardinality-at-most-c",
             "collectionwise-hausdorff", "pseudonormal", *extra_properties)
    mask |= sum(1 << (th.var[p] - 1) for p in set(extra))
    required = sum(1 << (th.var[p] - 1) for p in ("t0", "artinian"))
    forbidden = sum(1 << (th.var[p] - 1) for p in ("finite", "has-cut-point"))
    states = mask | sum(1 << (th.var[p] - 1) for p in chains.SIZE)
    seen, tried = set(), set()
    for key, (hyp, w) in sorted(decisions.items()):
        if key & required != required or key & forbidden or (case is not None and hyp != case):
            continue
        proof = evidence(w) if evidence is not None else None
        state = key & states, hyp, proof
        if state in tried:
            continue
        tried.add(state)
        r = decode_profile(key, th.all_props)
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
            kappa = SIZES[j]
            total = SIZES[max(lo, j)]
            if case is None:
                if hyp not in hypotheses(guard(total)):
                    continue
            elif total.c_cmp <= 0:
                continue
            sig = key & mask, total.name, kappa.name, proof
            if sig not in seen:
                seen.add(sig)
                yield key, r, w, total, kappa


def large_facts(r, total, kappa):
    """Consequences of InfiniteBase.Large on bases without cut points."""
    return {
        **total.facts(),
        "t0": False,
        "artinian": True,
        "second-countable": r["countable"],
        "weight-at-most-c": r["cardinality-at-most-c"],
        "locally-finite": False,
        "locally-countable": kappa.countable and r["locally-countable"],
        "finitely-many-open-sets": False,
        "has-cut-point": False,
        "abelian-homeomorphism-group": False,
        "torsion-homeomorphism-group": False,
    }


def applications(c, th, decisions, case):
    """The two endpoint codes indicate singleton, doubleton, or ordinary size."""
    for key, r, w, total, kappa in bases(c, th, decisions, case):
        for a, b, d in product((1, 2, 3), (1, 2, 3), (False, True)):
            if r["collectionwise-hausdorff"] and b != 3:
                continue
            if d and (a == 1 or b == 1):
                continue
            if not d and a == 3 and b == 3:
                continue
            f = {
                **large_facts(r, total, kappa),
                "has-isolated-point": a == 1,
                "has-closed-point": b == 1,
                "homeomorphism-fixed-point-property": a == 1 or b == 1 or d,
                "collectionwise-hausdorff": True,
                "van-douwen-d-space": False,
                "locally-injectively-path-connected": a == 3 and kappa.c_cmp >= 0,
                "pseudonormal": r["pseudonormal"] if kappa.countable else b == 3,
            }
            label = f"middle({w},{kappa.name},{a},{b},{int(d)})"
            yield key, total, f, label


def marked_infinite(c, th, decisions):
    t = c.theorems[PAGE]
    if (t.status != "lean" or t.kind != "general" or t.axioms
            or t.lean != "TopologyByExample.MarkedFibres.InfiniteBase.realize"):
        raise ValueError("unexpected theorem linkage", PAGE)
    return collect(c, th, decisions, applications)


def collect(c, th, decisions, rule):
    """Solve directly and separately under CH and its negation."""
    direct = solve_quotients(c, th, rule(c, th, decisions, None))
    cases = [solve_quotients(c, th, rule(c, th, decisions, case))
             for case in ("ch", "~ch")]
    # Above c, the desired cardinal guard alone may leave CH undecided.
    # Independently determined witnesses from the two exhaustive cases
    # establish the profile under that guard, without an extra axiom.
    for key in sorted((cases[0].keys() & cases[1].keys()) - direct.keys()):
        g, pos = cases[0][key]
        g2, neg = cases[1][key]
        if g != g2:
            raise ValueError("incompatible case split", key, g, g2)
        direct[key] = g, f"if-ch({pos},{neg})"
    return direct
