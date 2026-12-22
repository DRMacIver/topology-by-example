"""Moving lower points and attaching a single point above two chains."""

import attachments
import chains
import ends
import marked_support
import normal
import paired
from marked_infinite import BY_SIG, SIZES, collect
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)
from generic import COVERS, ULTRA

CN = "completely-normal"
ED = attachments.ED


def bases(th, decisions):
    """For finite groups the first Boolean after ed denotes finite omissions."""
    # Use a discrete lower pair below a chain, with the transposition.
    # Alternatively exchange two chains below a common upper point.
    for t, hyp, label in normal.matching(
        th, decisions, ("artinian", "t0", "hereditarily-connected"), ("finite",),
        (*chains.SIZE, *COVERS, CLOSED),
    ):
        yield t, hyp, f"two-below({label})", True, False, False, True, True
        if t[CLOSED]:
            continue
        z = {**t, "locally-finite": False, "locally-countable": t["countable"],
             "compact": True, "countably-compact": True, "lindelof": True, CLOSED: True}
        assert t["coherent"]
        yield z, hyp, f"two-below-point({label})", True, False, True, True, True
    # A four-point lower space, two consecutive discrete pairs, prevents
    # complete normality. Move both pairs and use the motion of the end.
    for t, _, hyp, label in ends.models():
        if t[ULTRA] and t[ABELIAN] and (t["rigid"] or not t[TORSION]):
            yield t, hyp, f"two-pairs({label})", False, False, False, t[FINITE], t[TORSION]
    # The mobile part of the end has finite complement and is nonempty.
    # Thus there are always some unmarked points in its fixed stem.
    for t, _, hyp, label in marked_support.finite_partners():
        if t[ULTRA]:
            yield t, hyp, f"two-mobile({label})", False, False, True, True, True
            yield t, hyp, f"one-mobile({label})", False, True, True, True, True


def applications(c, th, rows, case):
    for t, hyp, label, cn, ed, omitted, finite, torsion in rows:
        if case is not None and case != hyp:
            continue
        lo = BY_SIG[tuple(t[p] for p in chains.SIZE)]
        a = {
            **SIZES[lo].facts(), **{p: t[p] for p in COVERS}, "artinian": True, "t0": True,
            CLOSED: t[CLOSED], ULTRA: True, CN: cn, ED: ed,
        }
        key = tuple(th.lit(p, b) for p, b in a.items())
        for ab in (True, False):
            for k, total, card in sizes(lo, ab, case, hyp):
                for opened in ((not ed,) if ab or ed else (True, False)):
                    if not opened and not ed and not torsion and k.finite:
                        continue
                    facts = {
                        **card, "artinian": True, "t0": False, "finitely-many-open-sets": False,
                        CLOSED: False, OPEN: opened, CUT: False, CWH: True, PSEUDO: True,
                        KERNEL: False, STAB: True, ABELIAN: ab, HFPP: False,
                        FINITE: finite and omitted and bool(k.finite),
                        TORSION: torsion and bool(k.finite),
                        "second-countable": a["countable"],
                        "weight-at-most-c": a["cardinality-at-most-c"],
                        "locally-finite": bool(k.finite) and a["locally-finite"],
                        "locally-countable": k.countable and a["locally-countable"],
                        "locally-injectively-path-connected": k.c_cmp >= 0 and not opened,
                    }
                    yield key, total, facts, f"lower({label},{k.name},{int(opened)})"


def marked_lower(c, th, decisions):
    pages = {
        **ends.DEPENDENCIES,
        **paired.PAGES,
        "artinian-moving-lower-marks": "MarkedFibres.Moving.lower_motion",
        "artinian-finite-lower-part": "ArtinianEnds.End.finite_lower",
        "artinian-single-point-above": "ArtinianEnds.End.singleton_upper",
        "artinian-ordinal-sum-action-properties": "ArtinianEnds.End.action_properties",
        "artinian-rotating-levels": "MarkedFibres.Moving.levels_motion",
        "ordinal-sum-invariant-fixed-points": "MarkedFibres.Moving.ordered_motion",
        "sum-invariant-fixed-points": "MarkedFibres.Moving.disjoint_motion",
        "moving-unmark-isolated-points": "MarkedFibres.Moving.Marks.hide",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
        "sum-rigid-copies-fixed-points": "MarkedFibres.Moving.doubled",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(bases(th, decisions)), applications)
