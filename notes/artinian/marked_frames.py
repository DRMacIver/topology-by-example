"""Framed rigid finite quotients with independently chosen endpoint data."""
from __future__ import annotations

from itertools import product

from topology_by_example import catalogue
from topology_by_example.finite_profiles import COORDINATES
from topology_by_example.profile_dag import decode_profile

from finite import NS, apply, decorate
from marked import SIZES, solve_quotients

PREFIX = NS + "Extended."
MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameFinish"


def frames(th, decisions):
    """A frame may replace a witness when its coordinates fix the full quotient profile."""
    required = sum(1 << (th.var[p] - 1) for p in ("finite", "t0", "rigid"))
    seen = {}
    for key, (guard, witness) in decisions.items():
        if guard != "zfc" or key & required != required:
            continue
        x = decode_profile(key, th.all_props)
        if x["normal"] or x["extremally-disconnected"]:
            continue
        assert not x["nontrivial-point-stabilizers"]
        x["size-one"] = x["subsingleton"] and not x["empty-space-property"]
        w = sum(1 << i for i, prop in enumerate(COORDINATES) if x[prop])
        c, p = x["has-cut-point"], x["pointed-contractions"]
        assert not c or x["connected"]
        assert w == decorate(w, True, True, x["semiregular"], True)
        # The calling audit has checked completeness on all finite T₀ profiles.
        assert (w, c, p) not in seen, (key, seen.get((w, c, p)))
        seen[w, c, p] = key, witness
    return seen


def check(frames):
    """Check the witnesses produced by the replacement theorem, with their actual inputs."""
    checks = []
    for w, c, p in frames:
        row = apply(NS + "wordRow32", str(w))
        cut, pointed = str(c).lower(), str(p).lower()
        source = apply(PREFIX + "Pointed", row, cut, "false", pointed)
        target = apply(PREFIX + "FrameOrder.Framed", row, cut, pointed)
        checks.append(catalogue.claim(
            f"artinian/frame/{w}/{int(c)}/{int(p)}", [["hyp", "h", source]], target,
            f"by apply {PREFIX}FrameOrder.frameWord h; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def applications(frames, sizes=SIZES):
    """Apply Frame.realize with κ=2 or 3 in the finite cell and κ=|Y| otherwise."""
    for (w, c, p), (key, witness) in frames.items():
        for a, b, h, d, s in product((False, True), repeat=5):
            if (d and (not b or h)) or (not h and not b):
                continue
            if (not s and not (a and b and not h)) or (c and not (a or b)):
                continue
            for k in sizes:
                for ab in ((False, True) if k.finite else (False,)):
                    if not s and not ab:
                        continue
                    f = {
                        **k.facts(),
                        "t0": False,
                        "has-isolated-point": a,
                        "has-closed-point": b,
                        "collectionwise-hausdorff": h,
                        "van-douwen-d-space": d,
                        "nontrivial-point-stabilizers": s,
                        "has-cut-point": c,
                        "abelian-homeomorphism-group": ab,
                        "homeomorphism-fixed-point-property": True,
                        "pseudonormal": not k.countable and not b,
                        "locally-injectively-path-connected": k.c_cmp >= 0 and not a,
                    }
                    flags = "".join(str(int(v)) for v in (a, b, h, d, s, ab))
                    yield key, k, f, f"frame({witness},{w},{int(c)},{int(p)},{k.name},{flags})"


def marked_frames(c, th, decisions, *, proofs=False):
    """Complete profiles realised by fibre markings of rigid framed quotients."""
    t = c.theorems["rigid-quotient-marked-fibres"]
    if (t.status != "lean" or t.kind != "general" or t.axioms or
            t.lean != "TopologyByExample.MarkedFibres.Frame.realize"):
        raise ValueError("unexpected theorem linkage")
    models = frames(th, decisions)
    if proofs:
        check(models)
    return solve_quotients(c, th, applications(models))

