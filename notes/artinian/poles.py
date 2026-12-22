"""Suspensions with a rigid equator and a moving or distinguished pole."""

from __future__ import annotations

from itertools import product

from topology_by_example import catalogue

from finite import NS, apply
from marked import SIZES, solve_quotients
import moving

PREFIX = NS + "Extended.Poles."
MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleFinish"
DISTINGUISHED = {"singleWord", "extraWord"}


def connected():
    """Templates with arbitrary Euler value for the higher homology cases."""
    for p in (False, True):
        yield f"(.unit {str(p).lower()})", p, True, (True,) * 9, 1
    yield ".weak", False, False, (True,) * 9, 1
    yield ".torsion", False, False, (True, False, True, True, True, False, True, False, True), 1
    for n in (0, 1, 2):
        data = (False, True, not n, False, True, False, False, True, False)
        yield f"(.circles {n})", False, False, data, -n
    for n, z, free in product(range(3), (0, 1, -1), (False, True)):
        data = (not n, False, n <= 1, not n, True, False, False, free, not n)
        yield f"(.higher {n} ({z}) {str(free).lower()})", False, False, data, z


def word(conn, unit, data, z):
    return (1 << 12 | conn << 13 | unit << 21 | (z == 0) << 31 |
            sum(b << i for i, b in enumerate(data, 22)))


def singles():
    seen = set()
    for term, p, unit, data, z in connected():
        w = word(True, unit, data, z)
        if (w, p) in seen:
            continue
        seen.add((w, p))
        yield term, w, p


def pairs():
    """Use a point-like or weakly contractible second summand, or a circle."""
    seen = set()
    for left, right in product(connected(), repeat=2):
        x, _, u, a, z = left
        y, _, v, b, r = right
        if y not in (".weak", "(.unit true)", "(.circles 0)"):
            continue
        data = tuple(False if i in (0, 5, 6) else l and m
                     for i, (l, m) in enumerate(zip(a, b, strict=True)))
        w = word(False, u or v, data, z + r)
        if w in seen:
            continue
        seen.add(w)
        yield f"{x} {y}", w, False


def models():
    """Each template is checked at the exact requested values."""
    for term, w, p in singles():
        for s, c in product((False, True), repeat=2):
            yield "singleWord", term, w, (p, s, c)
        for s, a, c, ab in product((False, True), repeat=4):
            if ab and not a and (s or c):
                continue
            yield "connectedWord", term, w, (p, s, a, True, c, ab)
    for term, w, p in pairs():
        yield "omittedWord", term, w, (p, False, False, False, False, True)
        for s, a, ab in product((False, True), repeat=3):
            if ab and not a and s:
                continue
            yield "apartWord", term, w, (p, s, a, True, False, ab)
    seen = set()
    for term, _, _, data, z in connected():
        combined = tuple(False if i in (0, 5, 6) else x for i, x in enumerate(data))
        w = word(False, True, combined, z + 1)
        if w in seen:
            continue
        seen.add(w)
        for s in (False, True):
            yield "extraWord", term, w, (False, s, False)


def check(selected):
    """Check packed existential claims without importing a model for the quotient."""
    checks = []
    for rule, term, w, flags in selected:
        digits = "".join(str(int(v)) for v in flags)
        goal = "Distinguished" if rule in DISTINGUISHED else "Output"
        target = apply(PREFIX + goal, str(w), *(str(v).lower() for v in flags))
        checks.append(catalogue.claim(
            f"artinian/poles/{rule}/{w}/{digits}", [], target,
            f"by apply {PREFIX}{rule} {term}; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def applications(th, selected, sizes=SIZES):
    """The quotient's fixed-point coordinate can vary between witnesses."""
    selected = list(selected)
    motions = (row for row in selected if row[0] not in DISTINGUISHED)
    to_run = ((rule, term, w, (p, s, a, True, False, d, c, ab))
              for rule, term, w, (p, s, a, d, c, ab) in motions)
    unknown = th.var["fixed-point-property"]
    for base, k, facts, label in moving.applications(th, to_run, sizes=sizes):
        yield tuple(x for x in base if abs(x) != unknown), k, facts, label.replace(" ", "-")
    for rule, term, w, flags in selected:
        if rule not in DISTINGUISHED:
            continue
        p, s, c = flags
        base = tuple(x for x in moving.body(th, w, p, s) if abs(x) != unknown)
        digits = "".join(str(int(v)) for v in flags)
        for k in sizes:
            if k.finite != 4:
                continue
            facts = {
                **k.facts(),
                "t0": False,
                "has-isolated-point": True,
                "has-closed-point": True,
                "collectionwise-hausdorff": True,
                "van-douwen-d-space": False,
                "nontrivial-point-stabilizers": False,
                "has-cut-point": c,
                "abelian-homeomorphism-group": True,
                "homeomorphism-fixed-point-property": True,
                "pseudonormal": False,
                "locally-injectively-path-connected": False,
            }
            yield base, k, facts, f"{rule}({term},{w},{digits})".replace(" ", "-")


def poles(c, th, *, proofs=False):
    """Transfer the moving or distinguished marked witnesses to the full signs."""
    for name, suffix in (
        ("moving-marked-indiscrete-fibres", "Motion.realize"),
        ("double-distinguished-closed-point", "exceptional"),
    ):
        t = c.theorems[name]
        if (t.status != "lean" or t.kind != "general" or t.axioms or
                t.lean != "TopologyByExample.MarkedFibres." + suffix):
            raise ValueError("unexpected theorem linkage", name)
    selected = list(models())
    if proofs:
        check(selected)
    return solve_quotients(c, th, applications(th, selected))
