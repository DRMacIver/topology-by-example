"""Locate cut points on attached products before prescribing fibre sizes."""
from __future__ import annotations

from itertools import product
import re

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import ends
from marked import KQ, guard, solve_quotients
from marked_infinite import BY_SIG, SIZES, collect, large_facts
from marked_sparse import sparse_facts
from products import hypotheses

BASE = "MarkedFibres.InfiniteBase."
PAGES = {
    "artinian-terminal-arms-several-minima": "MultiMarks.terminal_extension",
    "artinian-product-two-stage-chains": "ForkArms.properties",
    "artinian-generic-arms": "GenericRoot.properties",
    "sum-closed-point-controls": "GenericRoot.arm_control",
    "artinian-product-closed-cut-points": "ChainAttachment.product_extension",
    "artinian-predecessor-cut-tests": "ChainAttachment.existing_tests",
    "artinian-terminal-cut-tests": "ChainAttachment.terminal_tests",
    "indiscrete-fibres-closed-cuts": BASE + "closed_cut_iff",
    "indiscrete-fibres-isolated-cuts": BASE + "isolated_of_cut",
    "indiscrete-fibres-retain-isolated-cuts": BASE + "keep_isolated_cut",
    "sparse-marked-indiscrete-fibres": BASE + "realize_sparse",
    "single-doubleton-indiscrete-fibres": BASE + "realize_double",
    "commuting-marked-indiscrete-fibres": BASE + "realize_commuting",
    "infinite-marked-indiscrete-fibres": BASE + "realize",
    "infinite-endpoint-indiscrete-fibres": BASE + "realize_layers",
    "bounded-marked-indiscrete-fibres": BASE + "realize_bounded",
    "connected-no-clopen-singleton": BASE + "no_clopen",
}
ATTACH = re.compile(r"attach\(product\((.+),(end\([^()]+\))\),1\)")
EXTRA = ("van-douwen-d-space", "collectionwise-hausdorff", "pseudonormal",
         "locally-finite", "locally-countable", "rigid", "homeomorphism-fixed-point-property",
         "abelian-homeomorphism-group", "torsion-homeomorphism-group",
         "finite-homeomorphism-group", "has-generic-point", "has-focal-point")


def bases(c, th, decisions, case, *, large=False):
    """For each relevant set of quotient signs keep an actual product attachment.

    The explicit end controls the positions of the cuts in the quotient
    as well as the availability of all the commuting assignments.
    """
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(1 << j for j in {abs(i) - n - 1 for cl in cnf if any(abs(l) <= n for l in cl)
                                    for i in cl if abs(i) > n})
    extra = (*chains.SIZE, *EXTRA)
    if large:
        extra = (*chains.SIZE, "van-douwen-d-space", "collectionwise-hausdorff", "pseudonormal",
                 "locally-countable", "homeomorphism-fixed-point-property")
    mask |= sum(1 << (th.var[p] - 1) for p in set(extra))
    include = sum(1 << (th.var[p] - 1) for p in ("t0", "artinian", "has-cut-point"))
    forbid = 1 << (th.var["finite"] - 1)
    models = {name: (y[ends.CLOSED], y[ends.CWH]) for y, _, _, name in ends.models()}
    seen = set()
    for key, (hyp, w) in decisions.items():
        if key & include != include or key & forbid or (case is not None and hyp != case):
            continue
        match = ATTACH.fullmatch(w)
        if ((w.startswith("arms(") and key & (1 << (th.var[ends.CLOSED] - 1)))
                or (w.startswith("terminal(") and w.endswith(",1)"))
                or (w.startswith("forkarms(") and w.endswith(",0)"))):
            closed, control = False, True
        elif match is not None and match[2] in models:
            closed, control = models[match[2]]
        else:
            continue
        sig = key & mask, closed, control and not large, hyp
        if sig in seen:
            continue
        seen.add(sig)
        r = decode_profile(key, th.all_props)
        assert r["connected"] and r["has-closed-point"] and not r["t1"]
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        yield key, hyp, r, w, lo, closed, control


def endpoints(r, closed, a, b, fixed):
    """With every nonclosed isolated point retained at a=1."""
    return {
        "has-isolated-point": a,
        "has-closed-point": bool(b),
        "has-cut-point": bool(b) if closed else a,
        "homeomorphism-fixed-point-property": fixed,
        "collectionwise-hausdorff": b != 2 or r["collectionwise-hausdorff"],
        "van-douwen-d-space": b == 2 and r["van-douwen-d-space"],
    }


def finite_apps(r, w, k, closed, control):
    """Sparse and bounded exceptional sets and abelian variants."""
    for a, b, d in product((True, False), (0, 1, 2), (False, True)):
        if b == 1 and r["collectionwise-hausdorff"]:
            continue
        if not d and (b == 1 or r["homeomorphism-fixed-point-property"]):
            continue
        f = {
            **sparse_facts(r, k, 2),
            **endpoints(r, closed, a, b, d),
            "torsion-homeomorphism-group": r["torsion-homeomorphism-group"],
            "nontrivial-point-stabilizers": True,
        }
        for n in ((2, 3) if r["rigid"] else (3,)):
            g = {**f, "abelian-homeomorphism-group": n == 2}
            if r["finite-homeomorphism-group"]:
                yield g, f"sparse({w},{n},{int(a)},{b},{int(d)})"
            if a or b or d:
                bounded = {**g, "countable-homeomorphism-group": False}
                del bounded["finite-homeomorphism-group"], bounded["nontrivial-point-stabilizers"]
                yield bounded, f"bounded({w},{n},{int(a)},{b},{int(d)})"
        if d and r["abelian-homeomorphism-group"] and (control or (a and b == 2)):
            yield {**f, "finite-homeomorphism-group": r["finite-homeomorphism-group"]}, (
                f"commuting({w},{int(a)},{b})")
        if (d and r["rigid"] and b != 1 and (a or b)
                and (a or r["has-generic-point"]) and (b or r["has-focal-point"])):
            yield {**f, "nontrivial-point-stabilizers": False}, (
                f"double({w},{int(not a)},{int(not b)})")


def large_apps(r, w, total, k, closed):
    """Whole endpoint layers, or individual marks when the cuts are exactly closed."""
    common = large_facts(r, total, k)
    if closed:
        for a, b, d in product((1, 2, 3), (1, 2, 3), (False, True)):
            if r["collectionwise-hausdorff"] and b != 3:
                continue
            if d and (a == 1 or b == 1):
                continue
            if a == 2 and k.c_cmp < 0:
                continue
            f = {
                **common,
                **endpoints(r, closed, a == 1, int(b == 1), a == 1 or b == 1 or d),
                "locally-injectively-path-connected": a == 3 and k.c_cmp >= 0,
                "pseudonormal": r["pseudonormal"] if k.countable else b == 3,
            }
            yield f, f"middle({w},{k.name},{a},{b},{int(d)})"
    for a, b, d in product((1, 2, 3), (False, True), (False, True)):
        if not d and r["homeomorphism-fixed-point-property"]:
            continue
        if a == 2 and k.c_cmp < 0:
            continue
        if b and not k.countable and r["collectionwise-hausdorff"] and not r["pseudonormal"]:
            continue
        f = {
            **common,
            **endpoints(r, closed, a == 1, 2 if b else 0, d),
            "locally-injectively-path-connected": a == 3 and k.c_cmp >= 0,
            "pseudonormal": r["pseudonormal"] if b or k.countable else True,
        }
        yield f, f"layers({w},{k.name},{a},{int(b)},{int(d)})"


def finite(c, th, decisions):
    for key, hyp, r, w, lo, closed, control in bases(c, th, decisions, None):
        k = SIZES[lo]
        if guard(k) != hyp:
            continue
        for f, label in finite_apps(r, w, k, closed, control):
            yield key, k, f, label


def large(c, th, decisions, case):
    for key, hyp, r, w, lo, closed, _ in bases(c, th, decisions, case, large=True):
        for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
            k = SIZES[j]
            total = SIZES[max(lo, j)]
            if case is None:
                if hyp not in hypotheses(guard(total)):
                    continue
            elif total.c_cmp <= 0:
                continue
            for f, label in large_apps(r, w, total, k, closed):
                yield key, total, f, label


def marked_cuts(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    result = solve_quotients(c, th, finite(c, th, decisions))
    for key, choice in collect(c, th, decisions, large).items():
        if result.setdefault(key, choice)[0] != choice[0]:
            raise ValueError("conflicting cardinal guards", key)
    return result
