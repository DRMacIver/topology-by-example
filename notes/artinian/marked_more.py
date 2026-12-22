"""Further witnesses from marked points of a finite T₀ quotient."""
from __future__ import annotations

from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

from marked import KQ, SIZES, solve_quotients

PAGES = {
    "strict-marked-indiscrete-fibres": "realize_strict",
    "closed-marked-indiscrete-fibres": "realize_closed_plus",
    "endpoint-marked-indiscrete-fibres": "realize_ends",
}


def strict(key, r, witness):
    """Choose a strictly comparable isolated and closed pair."""
    if r["connected"] or r["discrete"] or r["has-cut-point"] or r["has-focal-point"]:
        return
    for a, b, k in product((False, True), (False, True), SIZES):
        f = {
            **k.facts(),
            "has-isolated-point": a,
            "has-closed-point": b,
            "has-cut-point": False,
            "homeomorphism-fixed-point-property": a or b,
            "abelian-homeomorphism-group": False,
            "collectionwise-hausdorff": True,
            "locally-injectively-path-connected": k.c_cmp >= 0 and not a,
            "van-douwen-d-space": False,
        }
        if b and not r["collectionwise-hausdorff"]:
            f["pseudonormal"] = False
        if not b and not k.countable:
            f["pseudonormal"] = True
        yield key, k, f, f"strict({witness},{k.name},{int(a)},{int(b)})"


def closed(key, r, witness):
    """Retain all closed points and one non-closed isolated point."""
    if r["extremally-disconnected"]:
        return
    for k in SIZES:
        f = {
            **k.facts(),
            "t0": False,
            "has-isolated-point": True,
            "has-closed-point": True,
            "has-cut-point": r["has-cut-point"],
            "homeomorphism-fixed-point-property": True,
            "abelian-homeomorphism-group": False,
            "collectionwise-hausdorff": r["collectionwise-hausdorff"],
            "locally-injectively-path-connected": False,
            "van-douwen-d-space": True,
        }
        yield key, k, f, f"closed({witness},{k.name})"


def ends(key, r, witness):
    """Retain precisely the closed points, or precisely the isolated points."""
    if not r["connected"] or r["discrete"] or r["has-cut-point"]:
        return
    for a in (False, True):
        fixed = r["rigid"] or r["has-generic-point" if a else "has-focal-point"]
        if not fixed and r["homeomorphism-fixed-point-property"]:
            continue
        for k in SIZES:
            f = {
                **k.facts(),
                "has-isolated-point": a,
                "has-closed-point": not a,
                "has-cut-point": False,
                "homeomorphism-fixed-point-property": fixed,
                "abelian-homeomorphism-group": False,
                "collectionwise-hausdorff": a or r["collectionwise-hausdorff"],
                "locally-injectively-path-connected": not a and k.c_cmp >= 0,
                "van-douwen-d-space": not a,
            }
            if a and not k.countable:
                f["pseudonormal"] = True
            yield key, k, f, f"ends({witness},{k.name},{int(a)})"


def applications(c, th, decisions):
    """Choose one actual witness for each set of inputs to the same transfer clauses."""
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(1 << j for j in {abs(i) - n - 1 for cl in cnf if any(abs(l) <= n for l in cl)
                                    for i in cl if abs(i) > n})
    seen = set()
    required = sum(1 << (th.var[p] - 1) for p in ("finite", "t0"))
    for key, (hyp, witness) in sorted(decisions.items()):
        if hyp != "zfc" or key & required != required:
            continue
        r = decode_profile(key, th.all_props)
        if not (r["finite"] and r["t0"]):
            continue
        for rule in (strict, closed, ends):
            for seed in rule(key, r, witness):
                _, k, f, _ = seed
                sig = key & mask, k.name, tuple(f.items())
                if sig not in seen:
                    seen.add(sig)
                    yield seed


def marked_more(c, th, decisions):
    """Return complete witnesses with their exact cardinal conditions."""
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres." + name):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))
