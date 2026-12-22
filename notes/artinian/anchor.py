"""Change one of two homotopy units without changing the algebraic signs."""
from itertools import product

from topology_by_example import catalogue
from topology_by_example.profile_dag import OperatorEngine
from topology_by_example.finite_profiles import COORDINATES

from finite import NS, apply, bit
from marked import SIZES, solve_quotients
from marked_frames import frames
import sums

PREFIX = NS + "Extended."
MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitAnchorCertificates"


def models(th, decisions):
    """A framed rigid quotient and its contractible summand."""
    for (w, cut, p), (_, label) in frames(th, decisions).items():
        if cut or bit(w, "connected") or not bit(w, "h-space"):
            continue
        for a in (False, True):
            yield w, p, a, label


def check(selected):
    checks = []
    for w, p, a, _ in selected:
        row = apply(NS + "wordRow32", str(w))
        source = apply(PREFIX + "FrameOrder.Framed", row, "false", str(p).lower())
        target = apply(PREFIX + "Anchor.Prepared", row, str(a).lower())
        checks.append(catalogue.claim(
            f"artinian/anchor/{w}/{int(p)}/{int(a)}", [["hyp", "h", source]], target,
            f"by apply {PREFIX}Anchor.word h; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def applications(th, selected):
    """The endpoint and cardinal tests are applied after replacing a component."""
    for w, p, a, label in selected:
        tested = (8, 10, 11, 12, 13, 21, 23, 24, 25, 26, 29, 30, 31)
        base = tuple(th.lit(COORDINATES[i], bool(w & (1 << i))) for i in tested)
        base += (th.var["finite"], th.var["t0"])
        for h, d, j, l in product((False, True), repeat=4):
            if h and d or not h and (not a or j):
                continue
            if not (j or a and l):
                continue
            for k in SIZES:
                if k.finite is not None or j and k.countable or l and k.c_cmp < 0:
                    continue
                facts = {
                    **k.facts(),
                    "t0": False,
                    "has-isolated-point": a,
                    "has-closed-point": True,
                    "collectionwise-hausdorff": h,
                    "van-douwen-d-space": d,
                    "homeomorphism-fixed-point-property": True,
                    "pseudonormal": j,
                    "locally-injectively-path-connected": l,
                }
                flags = "".join(str(int(v)) for v in (p, a, h, d, j, l))
                yield base, k, facts, f"anchor({label},{w},{k.name},{flags})"


def realize(c, th, selected):
    out = solve_quotients(c, th, applications(th, selected))
    with OperatorEngine(c, th, only={"sum"}) as engine:
        out.update(sums.finish(engine, th, sums.double_edges(engine, th, out)))
    return out


def anchor(c, th, decisions, *, proofs=False):
    """One copy fixes an endpoint, two copies admit a fixed-point-free exchange."""
    for slug, name in (
        ("protected-closed-fibre", "MarkedFibres.UnitSites.realize"),
        ("sum-double-action-tests", "HomeoGroups.double_tests"),
    ):
        t = c.theorems[slug]
        if (t.status != "lean" or t.kind != "general" or t.axioms or
                t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage")
    selected = list(models(th, decisions))
    if proofs:
        check(selected)
    return realize(c, th, selected)
