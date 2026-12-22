"""Compact incoherent factors obtained by pairing minima with closed points."""

from itertools import product

import chains
import marked
import paired
from attachments import ED, CUT
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, STAB, TORSION

PAGES = {
    "artinian-paired-endpoints": "TipPair.properties",
    "artinian-paired-endpoints-finite-prefix": "TipPair.prefixed",
    "artinian-paired-endpoints-intervals": "TipPair.intervals",
    "artinian-paired-intervals": "PairedInterval.properties",
    "artinian-rotating-levels-paired-intervals": "MinChains.levelled_properties",
    "artinian-ordinal-sum-actions": "ArtinianEnds.End.actions",
    "artinian-ordinal-sum-action-properties": "ArtinianEnds.End.action_properties",
    "ordinal-lower-topology-sizes-and-covers": "LowerOrdinal.properties",
    "product-parallel-initial-chains": "InitialChains.preserves",
    "product-parallel-chain-actions": "InitialChains.actions",
}


def actions():
    """Prefix and tail, rigidity, stabilizers, finiteness, commutativity, torsion, HFPP."""
    yield "free", False, False, True, True, True, False
    # Use a rigid ordinal tail. The prefix is either the sum of chains of
    # sizes one and two, or two singletons.
    yield "unequal", True, False, True, True, True, True
    yield "equal", False, False, True, True, True, True
    for fixed in (False, True):
        # Two isolated points form the prefix. A singleton inserted before
        # the tail provides a fixed point without changing its group.
        yield f"pair,{int(fixed)}", False, True, True, True, True, fixed
        for a, t in product((False, True), repeat=2):
            yield f"levels,{int(a)},{int(t)},{int(fixed)}", False, True, False, a, t, fixed


def models():
    for k in chains.CELLS:
        if k.finite is not None:
            continue
        for label, rigid, stab, finite, abelian, torsion, fixed in actions():
            facts = {
                **k.facts(), "artinian": True, "t0": True, "compact": True, "coherent": False,
                "locally-countable": k.countable, CLOSED: True, CWH: False, CUT: False,
                ED: False, DIM: True, "pointed-contractions": True, "fixed-point-property": False,
                "rigid": rigid, STAB: stab, FINITE: finite, ABELIAN: abelian,
                TORSION: torsion, HFPP: fixed,
            }
            yield facts, False, marked.guard(k), f"crown({k.name},{label})"


def conclusions(x, y, _large):
    """Use initial chains of length |X|+2 at both minima of the compact factor."""
    result = {
        FINITE: y[FINITE], TORSION: y[TORSION], HFPP: x[HFPP] and y[HFPP],
        STAB: x[STAB] or y[STAB] or (not x["connected"] and not y["rigid"]),
        "rigid": x["rigid"] and y["rigid"],
    }
    if x["connected"] or x["rigid"] or y["rigid"] or not x[ABELIAN] or not y[ABELIAN]:
        result[ABELIAN] = x[ABELIAN] and y[ABELIAN]
    return result


def crowns(c, th, decisions):
    fields = ("connected", "rigid", STAB, ABELIAN, HFPP)
    return paired.multiply(c, th, decisions, PAGES, list(models()), fields, conclusions)


def thickened_models():
    """Retain the closed tips, replacing every other point by the same finite space."""
    for base, _, hyp, tail in models():
        # The three equators come from tip_examples. Take k = |F|+1 in the model.
        for kind, rigid, cut in product(("unit", "weak", "torsion"), (False, True), (False, True)):
            clean = kind != "torsion"
            unit = kind == "unit"
            facts = {
                **base, "connected": True, CUT: cut, "pointed-contractions": False,
                "contractible": unit, "h-space": unit, "simply-connected": True,
                "acyclic": clean, "aspherical": clean, "torsion-free-homology": clean,
                "rationally-acyclic": True, "euler-characteristic-zero": False,
                "rigid": rigid and base["rigid"], ABELIAN: rigid and base[ABELIAN],
            }
            yield facts, hyp, f"thicken({kind},{int(rigid)},{tail},{int(cut)})"


def tips(c, th, decisions):
    import attachments

    names = {
        **PAGES,
        "artinian-thickened-pairs": "TipProduct.crown",
        "artinian-thickened-cuts": "TipProduct.Properties.insert",
        "finite-two-pole-equators": "FinitePoset.Extended.Poles.tip_examples",
    }
    for page, name in names.items():
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return attachments.close(th, thickened_models())
