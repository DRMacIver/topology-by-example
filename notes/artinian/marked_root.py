"""Moving all marks or using only nonsingleton fibres below two arms."""

import chains
import ends
import marked_support
import normal
import paired
from generic import COVERS, GENERIC, ULTRA
from marked_infinite import BY_SIG, collect, large_facts
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, DIM, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)


def bases(th, decisions):
    """The first arm has infinite size and the listed covering tests.

    A pair of identical rigid arms can move by exchange. For the other
    cases use a separate one-point arm and a finite motion on the first
    arm, or give every point at least two copies.
    """
    for t, large, hyp, label in ends.models():
        if t["rigid"] and t[ULTRA] and not t[CLOSED]:
            yield t, hyp, f"thick({label})", True, False, False
            if large:
                yield t, hyp, f"mirror({label})", True, True, True
    # A non-ultraconnected rigid arm gives the same exchange in dimension
    # above one. Pseudonormality and hyperconnectedness make all its
    # nonempty closed sets uncountable, so in particular no point is closed.
    for t, hyp, label in normal.matching(
        th, decisions, ("artinian", "t0", "hyperconnected", "rigid", PSEUDO),
        ("finite", ULTRA), (*chains.SIZE, *COVERS),
    ):
        yield t, hyp, f"mirror({label})", False, True, True
    for t, _, hyp, label in marked_support.finite_partners():
        yield t, hyp, f"point({label})", t[ULTRA], False, True
        if t[ULTRA] and t["compact"]:
            # First turn the arm and a point into a non-ultraconnected
            # connected arm by adding a new generic point underneath.
            yield t, hyp, f"point(point({label}))", False, False, True


def applications(c, th, rows, case):
    """A singleton root always lies below the indicated pair of arms."""
    base = {
        "t0": False, "artinian": True, "finitely-many-open-sets": False,
        OPEN: False, CLOSED: False, CUT: False, CWH: True, KERNEL: False,
        HFPP: False, STAB: True,
    }
    for t, hyp, label, dim, pseudo, finite in rows:
        if case is not None and hyp != case:
            continue
        lo = BY_SIG[tuple(t[p] for p in chains.SIZE)]
        body = {
            **{p: t[p] for p in (*chains.SIZE, *COVERS)}, "t0": True, "artinian": True,
            GENERIC: True, "normal": False, DIM: dim, PSEUDO: pseudo, CLOSED: not pseudo,
        }
        key = tuple(th.lit(p, b) for p, b in body.items())
        for ab in ((True, False) if finite else (False,)):
            for k, total, card in sizes(lo, ab, case, hyp):
                if finite != bool(k.finite):
                    continue
                if not finite:
                    for paths in ((True, False) if k.c_cmp >= 0 else (False,)):
                        f = {
                            **base, **large_facts(t, total, k),
                            "locally-injectively-path-connected": paths,
                            PSEUDO: False,
                        }
                        yield key, total, f, f"root({label},{k.name},{int(paths)})"
                    continue
                f = {
                    **base, **card, "locally-injectively-path-connected": False,
                    "second-countable": t["countable"],
                    "weight-at-most-c": t["cardinality-at-most-c"],
                    "locally-finite": t["locally-finite"],
                    "locally-countable": t["locally-countable"],
                    PSEUDO: pseudo, FINITE: True, ABELIAN: ab, TORSION: True,
                }
                yield key, total, f, f"root({label},{k.name})"


def marked_root(c, th, decisions):
    pages = {
        **ends.DEPENDENCIES,
        **paired.PAGES,
        "artinian-generic-arms": "GenericRoot.properties",
        "artinian-moving-lower-marks": "MarkedFibres.Moving.lower_motion",
        "artinian-ordinal-sum-action-properties": "ArtinianEnds.End.action_properties",
        "ordinal-sum-invariant-fixed-points": "MarkedFibres.Moving.ordered_motion",
        "sum-invariant-fixed-points": "MarkedFibres.Moving.disjoint_motion",
        "sum-rigid-copies-fixed-points": "MarkedFibres.Moving.doubled",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
        "hyperconnected-pseudonormal-closed-sets": "hyperconnected_pseudo_iff",
        "indiscrete-fibres-generic-closed-point": "MarkedFibres.InfiniteBase.thick_generic",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(bases(th, decisions)), applications)
