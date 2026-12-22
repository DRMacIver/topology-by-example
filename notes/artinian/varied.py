"""Reserve extra sites to make two fibre-size tests independent."""
from __future__ import annotations

from itertools import product

from topology_by_example import catalogue

from finite import NS, apply
from marked import SIZES, solve_quotients
from marked_frames import frames
import moving
import poles

PREFIX = NS + "Extended.VariedOrder."
MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitVariedCertificates"


def models(th, decisions):
    """The preexisting motion witnesses already include the control bit."""
    for rule, label, w, flags in moving.models(th, decisions):
        p, s, a, b, h, d, c, l = flags
        if l or (a and b):
            continue
        yield False, rule, label, w, flags
    for rule, label, w, flags in poles.models():
        if rule in poles.DISTINGUISHED:
            continue
        p, s, a, d, c, l = flags
        if a or (l and rule != "omittedWord"):
            continue
        yield True, rule, label.replace(" ", "-"), w, flags


def check(selected):
    """Check the modification against every input used by the replay."""
    checks = []
    for pole, rule, _, w, flags in selected:
        bits = [str(v).lower() for v in flags]
        digits = "".join(str(int(b)) for b in flags)
        if pole:
            source = apply(poles.PREFIX + "Output", str(w), *bits)
            target = apply(PREFIX + "Suspended", str(w), *bits[:-1])
            proof = PREFIX + "suspended"
        else:
            source = apply(moving.PREFIX + "Moving.Certified", str(w), *bits)
            target = apply(PREFIX + "Applied", str(w), *bits[:-1])
            proof = PREFIX + "applied"
        checks.append(catalogue.claim(
            f"artinian/varied/{rule}/{w}/{digits}", [["hyp", "h", source]], target,
            f"by exact {proof} h",
        ))
    catalogue.run_checks(checks, [MODULE])


def rigid_inputs(th, decisions):
    """On a rigid frame use the second isolated point as the reserved site."""
    for (w, c, p), (key, name) in frames(th, decisions).items():
        for a, b, h, d, fixed in product((False, True), repeat=5):
            if a and b or (a or b) and not fixed:
                continue
            if d and (not b or h) or not h and not b:
                continue
            if c and not (a or b):
                continue
            yield key, f"frame({name},{w},{int(c)},{int(p)})", (a, b, h, d, c, fixed)


def moving_inputs(th, selected):
    """Applying the modification gives another Body with three action bits free."""
    for pole, rule, label, w, flags in selected:
        if pole:
            p, s, a, d, c, _ = flags
            b, h = True, False
        else:
            p, s, a, b, h, d, c, _ = flags
        base = moving.body(th, w, p, s)
        if pole:
            base = tuple(x for x in base if abs(x) != th.var["fixed-point-property"])
        digits = "".join(str(int(v)) for v in flags)
        yield base, f"{rule}({label},{w},{digits})", (a, b, h, d, c, False)


def applications(inputs):
    """J and L can only add the corresponding properties above their thresholds."""
    for base, label, flags in inputs:
        a, b, h, d, c, fixed = flags
        digits = "".join(str(int(v)) for v in flags)
        for k in SIZES:
            if k.finite is not None:
                continue
            pseudo = not k.countable and not b
            paths = k.c_cmp >= 0 and not a
            for j, l in product(range(1 + pseudo), range(1 + paths)):
                if (a or b or fixed) and (j, l) == (pseudo, paths):
                    # The uniform-fibre witnesses already give these signs.
                    continue
                facts = {
                    **k.facts(),
                    "t0": False,
                    "has-isolated-point": a,
                    "has-closed-point": b,
                    "collectionwise-hausdorff": h,
                    "van-douwen-d-space": d,
                    "nontrivial-point-stabilizers": True,
                    "has-cut-point": c,
                    "abelian-homeomorphism-group": False,
                    "homeomorphism-fixed-point-property": fixed,
                    "pseudonormal": bool(j),
                    "locally-injectively-path-connected": bool(l),
                }
                yield base, k, facts, f"varied({label},{k.name},{digits}{j}{l})"


def varied(c, th, decisions, *, proofs=False):
    """Use the existing framed and moving quotients with three fibre sizes."""
    for slug, name in (("indiscrete-fibres-three-sizes", "Sites.realize"),
                       ("rigid-frame-three-sizes", "Frame.varied")):
        t = c.theorems[slug]
        if (t.status != "lean" or t.kind != "general" or t.axioms or
                t.lean != "TopologyByExample.MarkedFibres." + name):
            raise ValueError("unexpected theorem linkage")
    selected = list(models(th, decisions))
    if proofs:
        check(selected)
    inputs = list(rigid_inputs(th, decisions)) + list(moving_inputs(th, selected))
    return solve_quotients(c, th, applications(inputs))
