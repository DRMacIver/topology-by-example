"""Families retaining all closed or all non-closed isolated points."""
from __future__ import annotations

from itertools import product
import re

from marked_infinite import bases, collect, large_facts

PAGES = {
    "infinite-endpoint-indiscrete-fibres": "realize_layers",
    "connected-no-clopen-singleton": "no_clopen",
    "product-no-clopen-singleton": "no_clopen_prod",
}


def no_clopen(r, witness):
    return r["connected"] or connected_factor(witness)


def connected_factor(witness):
    """Infinite preconnected space or product with a preconnected second factor.

    Require a complete top-level second argument of the form emitted by
    products.products for an infinite ordinal, ends.end_products for
    an infinite space with a generic point, or paired.paired for an
    ultraconnected interval space with or without rotating levels.
    A finite ordinal has '-' as both its level count and tail.
    """
    if not witness.startswith("product(") or not witness.endswith(")"):
        return False
    body = witness[len("product("):-1]
    depth = 0
    for i, ch in enumerate(body):
        if ch == "," and not depth:
            if re.fullmatch(r"(?:end|pair)\([^()]+\)|levels\(pair\([^()]+\),[01],[01]\)",
                            body[i + 1:]):
                return True
            return bool(re.fullmatch(
                r"chain\(ordinal,[^,]+,k,(?:initial|1|omega|omega1|times_omega),-\)", body[i + 1:]))
        depth += (ch == "(") - (ch == ")")
    return False


def applications(c, th, decisions, case):
    props = ("homeomorphism-fixed-point-property", "van-douwen-d-space",
             "has-closed-point", "connected")
    for key, r, w, total, k in bases(c, th, decisions, case, extra_properties=props,
                                      evidence=connected_factor):
        for a, b, d in product((1, 2, 3), (False, True), (False, True)):
            if b and not r["has-closed-point"]:
                continue
            if b and a != 1 and not no_clopen(r, w):
                continue
            if not d and r["homeomorphism-fixed-point-property"]:
                continue
            if not b and (a != 1 or d):
                continue
            if a == 2 and k.c_cmp < 0:
                continue
            if (b and not k.countable and r["collectionwise-hausdorff"]
                    and not r["pseudonormal"]):
                continue
            f = {
                **large_facts(r, total, k),
                "has-isolated-point": a == 1,
                "has-closed-point": b,
                "homeomorphism-fixed-point-property": d,
                "collectionwise-hausdorff": not b or r["collectionwise-hausdorff"],
                "van-douwen-d-space": b and r["van-douwen-d-space"],
                "locally-injectively-path-connected": a == 3 and k.c_cmp >= 0,
                "pseudonormal": r["pseudonormal"] if b or k.countable else True,
            }
            yield key, total, f, f"layers({w},{k.name},{a},{int(b)},{int(d)})"


def marked_layers(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.InfiniteBase." + name):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, decisions, applications)
