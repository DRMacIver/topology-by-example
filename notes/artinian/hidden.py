"""Preserve marked closed points and omit isolated ones."""

import chains
import ends
import marked_branches
import marked_motion
import moving
import marked_support
from finite import bit
from marked_infinite import BY_SIG, collect
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, quotients, sizes,
)

PATHS = "locally-injectively-path-connected"


def products(c, th, decisions):
    """A connected finite factor with some but not all closed points marked.

    For the finite group use the stem with an involution having finitely
    many fixed points. For infinite groups take a rigid end. The second
    factor always has a unique closed point, so the marked conflict
    coming from the finite factor survives.
    """
    selected = [
        (rule, name, w, flags) for rule, name, w, flags in moving.models(th, decisions)
        if bit(w, "connected") and flags[3] and not flags[5] and not flags[7]
    ]
    for finite, pool in ((True, marked_support.finite_partners()), (False, ends.models())):
        partners = [
            pair for pair in pool if pair[0][CLOSED] and pair[0][CWH]
            and (finite or pair[0]["rigid"])
        ]
        for q in quotients(c, th, selected, partners):
            yield finite, False, q
    yield from terminal(c, th, selected)


def terminal(c, th, selected):
    """One or two terminal arms, preserving dimension in the ultraconnected case.

    The open end is rigid, so there are infinitely many omissions.
    Two links on the final arm give no cut point. The terminal arm
    test supplies the marked conflict and the closed point tests. In
    the collectionwise Hausdorff case we can also add a predecessor
    at every closed point before removing isolated marks.
    """
    partners = [
        pair for pair in ends.models() if not pair[0][CLOSED] and pair[0]["rigid"]
        and pair[0]["ultraconnected"]
    ]
    seen = set()
    for rows, projected, z, y, large, hyp, label in marked_motion.bases(c, th, selected, partners):
        r = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
        if not r["dim-at-most-one"]:
            continue
        assert not r[CLOSED] and not r["compact"]
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        for q, op, code in marked_branches.operations(r, y, large, True):
            if q[CUT]:
                continue
            key = tuple(th.lit(p, b) for p, b in q.items())
            if (key, hyp) in seen:
                continue
            seen.add((key, hyp))
            (_, b, _, d, controlled), model = rows[0]
            assert b and not d and not controlled
            marked = [((True, True, q[CWH], False, True, False), model)]
            name = f"{op}({label},{code})"
            yield False, True, (marked, q, False, hyp, name, lo, False, key)
            if q[CWH]:
                capped = {**q, CUT: True}
                literals = tuple(th.lit(p, v) for p, v in capped.items())
                yield False, True, (
                    marked, capped, False, hyp, f"add-tip({name})", lo, True, literals
                )


def applications(c, th, bases, case):
    """Erase all isolated marks, including any new ones over closed cuts.

    Use κ = 3 or an infinite cardinal over the omitted points. When κ
    reaches the continuum, optionally reduce the isolated fibres to
    doubletons. For uncapped products only the latter is needed.
    """
    for finite, terminal_arms, (rows, r, large, hyp, label, lo, cap, key) in bases:
        if case is not None and hyp != case:
            continue
        assert r[FINITE] and r[TORSION] and r[CLOSED] and r["connected"] and not large
        seen = set()
        for (_, closed, h, d, _, controlled), model in rows:
            assert closed and not d and not controlled
            if h in seen:
                continue
            seen.add(h)
            facts = {
                OPEN: False, CLOSED: True, CUT: cap, CWH: h, KERNEL: False, PSEUDO: False,
                STAB: True, HFPP: False, ABELIAN: False,
                "t0": False, "artinian": True, "finitely-many-open-sets": False,
                "second-countable": r["countable"],
                "weight-at-most-c": r["cardinality-at-most-c"],
            }
            for k, total, card in sizes(lo, False, case, hyp):
                if finite and not k.finite:
                    continue
                for hide in (False, True) if k.c_cmp >= 0 else (False,):
                    if not terminal_arms and not cap and not hide:
                        continue
                    f = {
                        **facts, **card,
                        FINITE: finite, TORSION: bool(k.finite),
                        "locally-finite": bool(k.finite) and r["locally-finite"],
                        "locally-countable": k.countable and r["locally-countable"],
                        PATHS: k.c_cmp >= 0 and not hide,
                    }
                    w = f"hidden({model},{label},{int(cap)},{k.name},{int(hide)})"
                    yield key, total, f, w


def check_pages(c):
    pages = {
        "moving-closed-cuts-no-isolated": "MarkedFibres.Moving.Marks.closed_cuts",
        "product-moving-terminal-arms": "MarkedFibres.Moving.product_arms",
        "artinian-predecessor-cut-tests": "ChainAttachment.existing_tests",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
        "product-moving-marked-points": "MarkedFibres.Moving.product_tests",
        "product-moving-marked-closed-cuts": "MarkedFibres.Moving.capped_product",
        "moving-unmark-isolated-points": "MarkedFibres.Moving.Marks.hide",
        "moving-double-isolated-points": "MarkedFibres.Moving.Marks.small_isolated",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)


def hidden(c, th, decisions):
    """Use the same finite inputs as marked_motion and marked_support."""
    check_pages(c)
    return collect(c, th, list(products(c, th, decisions)), applications)
