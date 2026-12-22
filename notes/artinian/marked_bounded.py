"""Finite fibres over infinite Artinian quotients."""
from itertools import product

import chains
from marked import solve_quotients
from marked_infinite import bases
from marked_layers import PAGES, connected_factor, no_clopen


def applications(c, th, decisions):
    """Use size two only over rigid quotients, and size three otherwise."""
    props = (*chains.SIZE, "rigid", "homeomorphism-fixed-point-property",
             "van-douwen-d-space", "has-closed-point", "connected",
             "locally-finite", "torsion-homeomorphism-group")
    for key, r, w, total, k in bases(c, th, decisions, None, extra_properties=props,
                                      evidence=connected_factor):
        if k != total:
            continue
        if any(r[p] != v for p, v in total.facts().items()):
            continue
        for a, b, d, n in product((True, False), (0, 1, 2), (False, True), (2, 3)):
            if n == 2 and not r["rigid"]:
                continue
            if b and not r["has-closed-point"]:
                continue
            if b == 1 and r["collectionwise-hausdorff"]:
                continue
            if b == 2 and not a and not no_clopen(r, w):
                continue
            if not d and not (a or b):
                continue
            if not d and (b == 1 or r["homeomorphism-fixed-point-property"]):
                continue
            f = {
                **k.facts(),
                "artinian": True,
                "t0": False,
                "finitely-many-open-sets": False,
                "second-countable": k.countable,
                "weight-at-most-c": k.c_cmp <= 0,
                "has-isolated-point": a,
                "has-closed-point": bool(b),
                "homeomorphism-fixed-point-property": d,
                "collectionwise-hausdorff": b != 2 or r["collectionwise-hausdorff"],
                "van-douwen-d-space": b == 2 and r["van-douwen-d-space"],
                "locally-injectively-path-connected": False,
                "has-cut-point": False,
                "locally-countable": r["locally-countable"],
                "locally-finite": r["locally-finite"],
                "pseudonormal": r["pseudonormal"],
                "abelian-homeomorphism-group": n == 2,
                "torsion-homeomorphism-group": r["torsion-homeomorphism-group"],
                "countable-homeomorphism-group": False,
            }
            yield key, k, f, f"bounded({w},{n},{int(a)},{b},{int(d)})"


def marked_bounded(c, th, decisions):
    pages = {**PAGES, "bounded-marked-indiscrete-fibres": "realize_bounded",
             "indiscrete-fibres-periodicity": "periodic_iff"}
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.InfiniteBase." + name):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))
