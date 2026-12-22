"""Remove the marked closed points of a moving product, optionally after adding spurs."""

import attachments
import chains
import ends
import marked_motion
import marked_support
from topology_by_example.profile_dag import decode_profile
from marked import guard
from marked_twins import ALGEBRAIC, COVERS
from finite import bit
from marked_infinite import BY_SIG, SIZES, collect
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, DIM, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)


def bases(c, th, decisions):
    """Start with both a marked isolated point and a marked closed point."""
    selected = [
        (rule, name, w, flags) for rule, name, w, flags in marked_motion.motion_models(th, decisions)
        if bit(w, "connected") and flags[2] and flags[3] and not flags[7]
    ]
    used = set()
    for finite, pool in ((True, marked_support.finite_partners()), (False, ends.models())):
        partners = [
            pair for pair in pool if pair[0][CLOSED] and pair[0][CWH]
            and (finite or pair[0]["rigid"])
        ]
        for rows, projected, z, y, large, hyp, label in marked_motion.bases(c, th, selected, partners):
            r = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
            assert r[CLOSED] and not r[CWH] and not r[PSEUDO] and r[FINITE] and r[TORSION]
            assert not large and r["connected"] and not r[CUT] and not r[attachments.ED]
            lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
            (opened, closed, _, _, _), model = rows[0]
            assert opened and closed
            for spur in (False, True):
                q = {p: r[p] for p in (*attachments.PRESERVED, DIM, CLOSED, CWH, PSEUDO,
                                        attachments.ED) if p in r}
                key = tuple(th.lit(p, b) for p, b in {**q, CUT: spur}.items())
                sig = finite, key, hyp
                if sig not in used:
                    used.add(sig)
                    yield key, q, finite, hyp, lo, spur, model, label


def twins(th, decisions):
    """Two interchangeable branches over a finite non-collectionwise-Hausdorff part."""
    tails = [(t, h, label) for t, _, h, label in ends.models()
             if t["rigid"] and not t[CLOSED] and t["ultraconnected"]]
    yes = sum(1 << (th.var[p] - 1) for p in ("finite", "t0", "rigid", "connected"))
    no = 1 << (th.var[CWH] - 1)
    mask = sum(1 << (th.var[p] - 1) for p in ALGEBRAIC)
    seen = set()
    for z, (hyp, name) in decisions.items():
        if z & yes != yes or z & no or z & mask in seen:
            continue
        seen.add(z & mask)
        x = decode_profile(z, th.all_props)
        assert x[CLOSED] and hyp == "zfc"
        for t, h, label in tails:
            lo = BY_SIG[tuple(t[p] for p in chains.SIZE)]
            assert h == guard(SIZES[lo])
            r = {
                **SIZES[lo].facts(), **{p: x[p] for p in ALGEBRAIC}, **{p: t[p] for p in COVERS},
                "t0": True, "artinian": True, CLOSED: True, PSEUDO: False, CWH: False,
                attachments.ED: False, "locally-finite": t["locally-finite"],
            }
            key = tuple(th.lit(p, b) for p, b in r.items())
            yield key, r, True, h, lo, False, f"exchange({name})", label


def applications(c, th, rows, case):
    for key, r, finite, hyp, lo, spur, model, label in rows:
        if case is not None and case != hyp:
            continue
        for k, total, card in sizes(lo, False, case, hyp):
            twin = model.startswith("exchange(")
            if twin and k.countable and not k.finite:
                continue
            for opened in (True,) if spur else (True, False):
                f = {
                    **card,
                    "artinian": True, "t0": False, "finitely-many-open-sets": False,
                    "second-countable": r["countable"], "weight-at-most-c": r["cardinality-at-most-c"],
                    "locally-countable": k.countable and r["locally-countable"],
                    "locally-finite": bool(k.finite) and r["locally-finite"],
                    "locally-injectively-path-connected": k.c_cmp >= 0 and not opened,
                    OPEN: opened, CLOSED: False, CUT: spur, KERNEL: False, CWH: True,
                    PSEUDO: not k.countable, HFPP: False, STAB: True, ABELIAN: False,
                    TORSION: bool(k.finite), FINITE: bool(k.finite and finite),
                }
                tag = f"erase({model},{label},{k.name},{int(opened)},{int(spur)})"
                if (k.countable or r["compact"]) and not (twin and opened):
                    yield key, total, f, tag
                if twin and opened and not k.countable:
                    yield key, total, {**f, PSEUDO: False, CUT: True}, "cut-double-closed-" + tag
                if opened and not k.countable:
                    yield key, total, {**f, PSEUDO: False}, "double-closed-" + tag


def marked_erase(c, th, decisions):
    """Use the finite motions and partners already checked for marked_motion, marked_support."""
    for page, name in {
        "artinian-interchangeable-branches": "Branches.twin_tests",
        "artinian-moving-marks-without-cuts": "MarkedFibres.Moving.suppress",
        "moving-twin-omissions": "Branches.twins_erase",
    }.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    pages = {
        "moving-small-closed-fibres": "Marks.small_closed",
        "moving-unmark-closed-points": "Marks.erase",
        "moving-omit-closed-spurs": "Marks.spurs",
        "moving-compact-unmarked-endpoints": "Marks.escape",
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
        "product-moving-marked-points": "product_tests",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.Moving." + decl):
            raise ValueError("unexpected theorem linkage", page)
    rows = [*bases(c, th, decisions), *twins(th, decisions)]
    return collect(c, th, rows, applications)
