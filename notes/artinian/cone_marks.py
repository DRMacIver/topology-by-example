"""Moving closed marks with no isolated marks and a shared generisation."""

from topology_by_example.profile_dag import OperatorEngine

import chains
import ends
import marked_motion
import marked_support
from finite import bit
from marked_infinite import BY_SIG, collect
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, DIM, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)

PATHS = "locally-injectively-path-connected"


def fans(c, th, partners):
    """Two finite arms above a two-point chain.

    Each fan comes with a mark-preserving action moving all its marks.
    All other points are fixed by all homeomorphisms. Its group is abelian.
    The product needs all closed points marked only for compact partners.
    """
    projected = (*chains.SIZE, "artinian", "t0", "connected", "has-generic-point",
                 "compact", "coherent", "countably-compact", "lindelof",
                 "locally-countable", "locally-finite", DIM)
    choices = [(True, True), (False, True), (False, False)]
    with OperatorEngine(c, th, only={"product"}) as engine:
        n = th.nvars
        op = engine.operators["product"]
        assert op.arg1_offset == 0 and op.arg2_offset == n and op.result_offset == 2 * n
        plan = engine.slice_plan(projected)
        a = [engine.arg_literals({"finite": True, "t0": True, "has-generic-point": True,
                                  CWH: False, DIM: dim, "at-least-four-points": True}, 0)
             for dim, _ in choices]
        right = [engine.arg_literals(y, n) for y, *_ in partners]
        m = engine.evaluate_edge_literals_matrix_indexed("product", a, right, plan)
        for (dim, all_closed), outputs in zip(choices, m, strict=True):
            for (y, _, hyp, label), z in zip(partners, outputs, strict=True):
                if all_closed and not y["compact"]:
                    continue
                if z is None:
                    raise ValueError("Incomplete fan product", dim, label)
                r = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
                assert r["has-generic-point"] and r["connected"] and r["compact"] == y["compact"]
                lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
                key = tuple(th.lit(p, v) for p, v in r.items())
                name = f"fan({int(dim)},{int(all_closed)})"
                yield r, hyp, label, lo, False, key, all_closed, name


def bases(c, th, decisions):
    """Use a rigid end or the stem with a finite fixed set.

    For nongeneric examples all closed points are marked. Use the
    compact partner with a single closed point, optionally putting a
    predecessor at every closed point of the product before removing
    the isolated marks. Every cut in this case is closed.
    """
    selected = [
        (rule, name, w, flags)
        for rule, name, w, flags in marked_motion.motion_models(th, decisions)
        if bit(w, "connected") and bit(w, "rationally-acyclic") and not flags[1]
        and flags[3] and not flags[4] and flags[5] and not flags[6] and not flags[7]
    ]
    for finite, pool in ((True, marked_support.finite_partners()), (False, ends.models())):
        partners = [
            row for row in pool if row[0][CLOSED] and row[0][CWH] and (finite or row[0]["rigid"])
        ]
        for row in fans(c, th, partners):
            yield finite, True, True, *row
        compact = [row for row in partners if row[0]["compact"]]
        products = marked_motion.quotients(c, th, selected, compact)
        for rows, r, _, hyp, label, lo, cap, key in products:
            assert r[FINITE] and r[TORSION] and r[CLOSED] and r["compact"] and r["connected"]
            _, model = rows[0]
            yield finite, True, False, r, hyp, label, lo, cap, key, True, model

    # In the remaining choices an end supplies an action
    # of infinite order preserving the marks, even for finite fibres.
    tails = [
        t for t in marked_support.partners()
        if t[0][CLOSED] and not t[0][TORSION]
    ]
    for row in fans(c, th, tails):
        yield False, False, True, *row


def applications(c, th, bases, case):
    """Keep all marks except the isolated ones, doubling there if needed."""
    for finite, torsion, fan, r, hyp, label, lo, cap, key, all_closed, model in bases:
        if case is not None and hyp != case:
            continue
        facts = {
            OPEN: False, CLOSED: True, CUT: cap, CWH: False, PSEUDO: False,
            KERNEL: r["compact"] and all_closed, STAB: True, HFPP: False,
            "t0": False, "artinian": True, "finitely-many-open-sets": False,
            "second-countable": r["countable"],
            "weight-at-most-c": r["cardinality-at-most-c"],
        }
        # Only the fan uses the commutation and fixed-point conditions
        # on the unmarked set. Its product has no isolated mark to erase.
        options = sizes(lo, False, case, hyp)
        if fan:
            options = options + sizes(lo, True, case, hyp)
        for k, total, card in options:
            if (finite or not torsion) and not k.finite:
                continue
            for double in (False, True) if k.c_cmp >= 0 else (False,):
                f = {
                    **facts, **card, ABELIAN: k.finite == 2,
                    FINITE: finite, TORSION: torsion and bool(k.finite),
                    "locally-finite": bool(k.finite) and r["locally-finite"],
                    "locally-countable": k.countable and r["locally-countable"],
                    PATHS: k.c_cmp >= 0 and not double,
                }
                name = f"cone({model},{label},{int(cap)},{k.name},{int(double)})"
                yield key, total, f, name


def cone_marks(c, th, decisions):
    """Keep the moving closed pair, with or without the D-space condition."""
    pages = {
        "moving-finite-generic-arms": "moving_fan",
        "product-moving-marked-points": "Moving.product_tests",
        "product-moving-marked-closed-cuts": "Moving.capped_product",
        "moving-unmark-isolated-points": "Moving.Marks.hide",
        "moving-double-isolated-points": "Moving.Marks.small_isolated",
        "moving-keep-closed-points": "Moving.Marks.small_isolated_all",
        "infinite-moving-marked-indiscrete-fibres": "Moving.Marks.realize",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres." + decl):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(bases(c, th, decisions)), applications)
