"""Finite exceptional fibres over an infinite quotient with finite symmetry group."""
from __future__ import annotations

from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
from marked import KQ, guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_layers import connected_factor, no_clopen

PAGES = {
    "sparse-marked-indiscrete-fibres": "realize_sparse",
    "single-doubleton-indiscrete-fibres": "realize_double",
    "connected-no-clopen-singleton": "no_clopen",
    "product-no-clopen-singleton": "no_clopen_prod",
}


def unchanged_bases(c, th, decisions, required, extra, *, control=None):
    """Take actual witnesses with the same absolute size as the target."""
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(1 << j for j in {abs(i) - n - 1 for cl in cnf if any(abs(l) <= n for l in cl)
                                    for i in cl if abs(i) > n})
    props = set((*chains.SIZE, *extra, "locally-countable", "locally-finite", "pseudonormal"))
    mask |= sum(1 << (th.var[p] - 1) for p in props)
    include = sum(1 << (th.var[p] - 1) for p in {"t0", "artinian", *required})
    forbid = sum(1 << (th.var[p] - 1) for p in ("finite", "has-cut-point"))
    seen = set()
    for key, (hyp, w) in sorted(decisions.items()):
        if key & include != include or key & forbid:
            continue
        # A product description may certify control or rule out clopen singletons.
        # Neither assertion can be transferred to a different witness by a projection.
        sig = key & mask, connected_factor(w), control(w) if control else None
        if sig in seen:
            continue
        r = decode_profile(key, th.all_props)
        k = SIZES[BY_SIG[tuple(r[p] for p in chains.SIZE)]]
        if guard(k) != hyp:
            continue
        seen.add(sig)
        yield key, r, w, k


def sparse_facts(r, k, n):
    return {
        **k.facts(),
        "artinian": True,
        "t0": False,
        "finitely-many-open-sets": False,
        "second-countable": k.countable,
        "weight-at-most-c": k.c_cmp <= 0,
        "locally-injectively-path-connected": False,
        "has-cut-point": False,
        "locally-countable": r["locally-countable"],
        "locally-finite": r["locally-finite"],
        "pseudonormal": r["pseudonormal"],
        "abelian-homeomorphism-group": n == 2,
        "finite-homeomorphism-group": True,
    }


def applications(c, th, decisions):
    extra = ("rigid", "homeomorphism-fixed-point-property", "van-douwen-d-space",
             "has-closed-point", "connected", "collectionwise-hausdorff",
             "has-generic-point", "has-focal-point")
    for key, r, w, k in unchanged_bases(c, th, decisions, ("finite-homeomorphism-group",), extra):
        for a, b, d, n in product((True, False), (0, 1, 2), (False, True), (2, 3)):
            if n == 2 and not r["rigid"]:
                continue
            if b and not r["has-closed-point"]:
                continue
            if b == 1 and r["collectionwise-hausdorff"]:
                continue
            if b == 2 and not a and not no_clopen(r, w):
                continue
            if not d and (b == 1 or r["homeomorphism-fixed-point-property"]):
                continue
            f = {
                **sparse_facts(r, k, n),
                "has-isolated-point": a,
                "has-closed-point": bool(b),
                "homeomorphism-fixed-point-property": d,
                "collectionwise-hausdorff": b != 2 or r["collectionwise-hausdorff"],
                "van-douwen-d-space": b == 2 and r["van-douwen-d-space"],
                "nontrivial-point-stabilizers": True,
            }
            yield key, k, f, f"sparse({w},{n},{int(a)},{b},{int(d)})"
        if r["rigid"]:
            for g, b in ((False, False), (True, False), (False, True)):
                if (g and not r["has-generic-point"]) or (b and not r["has-focal-point"]):
                    continue
                f = {
                    **sparse_facts(r, k, 2),
                    "has-isolated-point": not g,
                    "has-closed-point": not b and r["has-closed-point"],
                    "homeomorphism-fixed-point-property": True,
                    "collectionwise-hausdorff": b or r["collectionwise-hausdorff"],
                    "van-douwen-d-space": not b and r["van-douwen-d-space"],
                    "nontrivial-point-stabilizers": False,
                }
                yield key, k, f, f"double({w},{int(g)},{int(b)})"


def marked_sparse(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.InfiniteBase." + name):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))
