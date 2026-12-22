"""Finite sets of doubletons over infinite Artinian abelian quotients."""
from __future__ import annotations

from itertools import product
import re

from marked import solve_quotients
from marked_layers import no_clopen
from marked_sparse import unchanged_bases, sparse_facts

PAGES = {
    "commuting-marked-indiscrete-fibres": "realize_commuting",
    "commuting-generic-fibre": "controlled_generic",
    "commuting-focal-fibre": "controlled_focal",
    "commuting-isolated-product": "controlled_isolated_prod",
    "commuting-closed-product-ultra": "controlled_closed_ultra",
    "commuting-closed-product-initial": "controlled_closed_initial",
    "indiscrete-fibres-periodicity": "periodic_iff",
    "indiscrete-fibres-finite-group": "finite_group_iff",
    "connected-no-clopen-singleton": "no_clopen",
    "product-no-clopen-singleton": "no_clopen_prod",
}
CONTROLS = {
    "artinian-parallel-chains-control": "MultiMarks.controlled",
    "product-vertical-lines-control": "MultiMarks.controlled_product",
    "artinian-removing-isolated-cuts": "MinChains.suppression",
    "artinian-terminal-arms-several-minima": "MultiMarks.terminal_extension",
    "artinian-unbounded-arms-several-minima": "MultiMarks.branch_choice",
    "artinian-product-two-stage-chains": "ForkArms.properties",
    "artinian-disconnected-two-stage-chains": "ForkArms.disconnected",
    "artinian-generic-arms": "GenericRoot.properties",
    "sum-closed-point-controls": "GenericRoot.arm_control",
}


def product_controls(w):
    """Recognize a full second factor with generic point, or also controlled closed points.

    The ordinal factors are infinite and ultraconnected. An end begins with a chain
    of length |X|+2 ≥ 3 for X the finite nontrivial first factor, and is collectionwise
    Hausdorff except for the fork. In a paired interval product all points
    are controlled, as they are after the indicated chain attachments.
    """
    if w.startswith(("terminal(", "unbounded(", "forkarms(", "suppress(", "arms(")):
        return True, True
    if w.startswith("product(") and w.endswith(")"):
        body = w[len("product("):-1]
        depth = 0
        for i, ch in enumerate(body):
            if ch == "," and not depth:
                y = body[i + 1:]
                if re.fullmatch(r"pair\([^()]+\)|levels\(pair\([^()]+\),[01],[01]\)", y):
                    return True, True
                if re.fullmatch(r"chain\(ordinal,[^,]+,k,(?:initial|1|omega|omega1|times_omega),-\)", y):
                    return True, True
                if re.fullmatch(r"end\([^(),]+,(?:R|[01]{2}),[01],[01],[^(),]+\)", y):
                    return True, not y.endswith(",fork)")
                break
            depth += (ch == "(") - (ch == ")")
    return False, False


def applications(c, th, decisions):
    extra = ("van-douwen-d-space", "has-closed-point", "connected", "collectionwise-hausdorff",
             "has-generic-point", "has-focal-point", "torsion-homeomorphism-group",
             "finite-homeomorphism-group")
    for key, r, w, k in unchanged_bases(c, th, decisions, ("abelian-homeomorphism-group",),
                                         extra, control=product_controls):
        op, cl = product_controls(w)
        for a, b in product((True, False), (0, 1, 2)):
            if not a and not op and not r["has-generic-point"]:
                continue
            if b and not r["has-closed-point"]:
                continue
            if b == 1 and r["collectionwise-hausdorff"]:
                continue
            if b != 2 and r["has-closed-point"] and not cl and not r["has-focal-point"]:
                continue
            if b == 2 and not a and not no_clopen(r, w):
                continue
            f = {
                **sparse_facts(r, k, 2),
                "has-isolated-point": a,
                "has-closed-point": bool(b),
                "homeomorphism-fixed-point-property": True,
                "collectionwise-hausdorff": b != 2 or r["collectionwise-hausdorff"],
                "van-douwen-d-space": b == 2 and r["van-douwen-d-space"],
                "nontrivial-point-stabilizers": True,
                "finite-homeomorphism-group": r["finite-homeomorphism-group"],
                "torsion-homeomorphism-group": r["torsion-homeomorphism-group"],
            }
            yield key, k, f, f"commuting({w},{int(a)},{b})"


def marked_commuting(c, th, decisions):
    pages = {p: "MarkedFibres.InfiniteBase." + name for p, name in PAGES.items()}
    for page, name in (pages | CONTROLS).items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))
