"""Infinite T₀ quotients with a cut point and no closed point."""

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
from marked import guard, KQ, solve_quotients
from marked_cuts import finite_apps, PAGES
from marked_infinite import BY_SIG, SIZES
from marked_sparse import sparse_facts


def sources(c, th, decisions):
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(
            1 << j
            for j in {
                abs(i) - n - 1
                for cl in cnf
                if any(abs(l) <= n for l in cl)
                for i in cl
                if abs(i) > n
            }
        )
    extra = {
        "locally-countable",
        "pseudonormal",
        "homeomorphism-fixed-point-property",
        *chains.SIZE,
    }
    extra.update(
        (
            "rigid",
            "abelian-homeomorphism-group",
            "finite-homeomorphism-group",
            "torsion-homeomorphism-group",
            "locally-finite",
        )
    )
    mask |= sum(1 << (th.var[p] - 1) for p in extra)
    include = sum(1 << (th.var[p] - 1) for p in ("t0", "artinian", "has-cut-point"))
    forbid = sum(1 << (th.var[p] - 1) for p in ("finite", "has-closed-point"))
    seen = set()
    for key, (hyp, w) in decisions.items():
        if key & include != include or key & forbid:
            continue
        state = key & mask, hyp
        if state in seen:
            continue
        seen.add(state)
        r = decode_profile(key, th.all_props)
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        yield key, hyp, r, w, lo


def finite(c, th, decisions):
    for key, hyp, r, w, lo in sources(c, th, decisions):
        k = SIZES[lo]
        if guard(k) != hyp:
            continue
        # Retaining the isolated points and omitting no closed points requires
        # no control hypotheses. The connected quotient has no clopen singleton.
        for f, label in finite_apps(r, w, k, False, True):
            if f["has-isolated-point"] and not f["has-closed-point"]:
                yield key, k, f, label
        if r["rigid"]:
            f = {
                **sparse_facts(r, k, 2),
                "has-isolated-point": True,
                "has-closed-point": False,
                "has-cut-point": True,
                "van-douwen-d-space": r["van-douwen-d-space"],
                "collectionwise-hausdorff": r["collectionwise-hausdorff"],
                "homeomorphism-fixed-point-property": True,
                "nontrivial-point-stabilizers": False,
            }
            yield key, k, f, f"double({w},0,0)"


def marked_open_cuts(c, th, decisions):
    pages = {**PAGES, "cuts-without-closed-points": "ChainAttachment.isolated_cuts_no_closed"}
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, finite(c, th, decisions))
