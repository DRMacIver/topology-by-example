"""Moving marked points on a finite T₀ quotient."""
from __future__ import annotations

from itertools import product

from topology_by_example import catalogue
from topology_by_example.finite_profiles import COORDINATES

from finite import NS, SEMI, apply, bit, decorate, mask
from marked import SIZES, solve_quotients
from marked_frames import frames

PREFIX = NS + "Extended."
MODULES = ["TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionLinks"]


def inputs(th, decisions):
    """Choose rigid seeds, one per homotopy, dimension and connectedness pattern."""
    seen = set()
    for (w, cut, p), (_, name) in sorted(frames(th, decisions).items()):
        if cut:
            continue
        # Neither semiregularity nor the fixed-point sign is needed to select a seed.
        k = (w & ~(SEMI | mask("fixed-point-property")), p)
        if k in seen:
            continue
        seen.add(k)
        yield w, p, name


def models(th, decisions):
    """Select a certificate and an actual source witness for each choice of signs."""
    for w, p, name in inputs(th, decisions):
        connected = bit(w, "connected")
        dimension = bit(w, "dim-at-most-one")
        for s, a, b, h, d, c, l in product((False, True), repeat=7):
            if c and not connected:
                continue
            if a and not b and h and not d and not c:
                yield "canopyWord", name, w, (p, s, a, b, h, d, c, l)
            if h and not d and (not l or a) and (b or (a and c and not l)):
                yield "armsWord", name, w, (p, s, a, b, h, d, c, l)
            if dimension and b and not h and not d and (not l or a):
                yield "linksWord", name, w, (p, s, a, b, h, d, c, l)
            if not dimension and b and not h:
                if l and not a and (s or c):
                    continue
                yield "forkWord", name, w, (p, s, a, b, h, d, c, l)


def check(selected):
    """Check the moving quotient and all requested signs against the compiled library."""
    checks = []
    for rule, _, w, flags in selected:
        row = apply(NS + "wordRow32", str(w))
        bits = [str(v).lower() for v in flags]
        source = apply(PREFIX + "Pointed", row, "false", "false", bits[0])
        target = apply(PREFIX + "Moving.Certified", str(w), *bits)
        digits = "".join(str(int(b)) for b in flags)
        checks.append(catalogue.claim(
            f"artinian/motion/{rule}/{w}/{digits}", [["hyp", "h", source]], target,
            f"by apply {PREFIX}Moving.{rule} h; decide +kernel",
        ))
    catalogue.run_checks(checks, MODULES)


def body(th, w, p, semi):
    """The Body predicate leaves only three quotient action coordinates free."""
    v = decorate(w, False, False, semi, False)
    free = {"rigid", "abelian-homeomorphism-group", "homeomorphism-fixed-point-property"}
    known = {k: bool(v & (1 << i)) for i, k in enumerate(COORDINATES)
             if k not in free and k != "size-one"}
    known.update({"finite": True, "t0": True, "pointed-contractions": p})
    return tuple(th.lit(k, sign) for k, sign in known.items())


def applications(th, selected, sizes=SIZES):
    """Use κ=2 for the controlled case, κ=3 or infinite otherwise."""
    for rule, witness, w, flags in selected:
        p, s, a, b, h, d, c, ab = flags
        base = body(th, w, p, s)
        digits = "".join(str(int(v)) for v in flags)
        for k in sizes:
            if ab and k.finite is None:
                continue
            f = {
                **k.facts(),
                "t0": False,
                "has-isolated-point": a,
                "has-closed-point": b,
                "collectionwise-hausdorff": h,
                "van-douwen-d-space": d,
                "nontrivial-point-stabilizers": True,
                "has-cut-point": c,
                "abelian-homeomorphism-group": ab,
                "homeomorphism-fixed-point-property": False,
                "pseudonormal": not k.countable and not b,
                "locally-injectively-path-connected": k.c_cmp >= 0 and not a,
            }
            yield base, k, f, f"{rule}({witness},{w},{digits},{k.name})"


def moving(c, th, decisions, *, proofs=False):
    """Complete total-space profiles determined even with free quotient action signs."""
    t = c.theorems["moving-marked-indiscrete-fibres"]
    if (t.status != "lean" or t.kind != "general" or t.axioms or
            t.lean != "TopologyByExample.MarkedFibres.Motion.realize"):
        raise ValueError("unexpected theorem linkage")
    selected = list(models(th, decisions))
    if proofs:
        check(selected)
    return solve_quotients(c, th, applications(th, selected))
