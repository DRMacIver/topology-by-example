"""Finite prefixes and changes to cuts of connected Artinian spaces."""

import attachments
import chains
from attachments import CUT, ED
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION

CN = "completely-normal"
PAGES = {
    "artinian-infinite-chain-above-finite-space": "ArtinianEnds.End.finite_chain",
    "artinian-removing-isolated-cuts": "MinChains.suppression",
    "artinian-chains-below-all-closed-points": "ChainAttachment.all_closed_cuts",
}


def matching(th, decisions, yes, no, fields):
    """Select one witness per combination of relevant signs and hypotheses."""
    include = sum(1 << (th.var[p] - 1) for p in yes)
    forbid = sum(1 << (th.var[p] - 1) for p in no)
    bits = {p: 1 << (th.var[p] - 1) for p in fields}
    mask = sum(bits.values())
    seen = set()
    for key, (hyp, w) in decisions.items():
        if key & include != include or key & forbid:
            continue
        sig = key & mask, hyp
        if sig not in seen:
            seen.add(sig)
            yield {p: bool(key & v) for p, v in bits.items()}, hyp, w


def prefixes(th, decisions):
    """Put an infinite hereditarily connected order above a finite order."""
    signs = (CN, "has-generic-point", "rigid", ABELIAN, STAB)
    finite = list(matching(th, decisions, ("artinian", "t0", "finite"), ("subsingleton",), signs))
    keep = (*chains.SIZE, "locally-finite", "locally-countable", "compact", "countably-compact",
            "lindelof", "coherent", CLOSED)
    for y, hyp, wy in matching(th, decisions, ("artinian", "t0", "hereditarily-connected"),
                               ("finite",), keep):
        for x, hx, wx in finite:
            assert hx == "zfc"
            f = {
                **y, "artinian": True, "t0": True, "ultraconnected": True, CUT: False,
                CN: x[CN], ED: x["has-generic-point"], "rigid": x["rigid"],
                FINITE: True, TORSION: True, HFPP: True, STAB: x[STAB], ABELIAN: x[ABELIAN],
            }
            yield f, hyp, f"prefix({wx},{wy})"


def cuts(th, decisions):
    """Remove all cuts in the absence of closed points, or make closed points into cuts."""
    keep = (*attachments.PRESERVED, "normal", CN, CWH, DIM, PSEUDO)
    base = ("artinian", "t0", "connected")
    for x, hyp, w in matching(th, decisions, (*base, CUT), ("finite", CLOSED),
                              (*keep, ED, "ultraconnected")):
        yield {**x, CUT: False, CLOSED: False}, hyp, f"suppress({w})"
    for x, hyp, w in matching(th, decisions, (*base, CLOSED), ("finite", CUT), keep):
        yield {**x, CUT: True, CLOSED: True, ED: False}, hyp, f"cap({w})"


def normal(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    out = attachments.close(th, prefixes(th, decisions))
    out.update(attachments.close(th, cuts(th, decisions)))
    out.update(attachments.close(th, cuts(th, out)))
    return out
