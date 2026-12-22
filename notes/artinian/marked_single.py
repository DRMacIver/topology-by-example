"""A single doubled point over one terminal chain or a fork of two chains."""

from collections import defaultdict

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import ends
import products
from ends import CLOSED, CWH, DIM, HFPP, PSEUDO, STAB
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_motion import CUT, KERNEL, OPEN
from marked_sparse import sparse_facts


def products_at_mark(c, th, decisions):
    """Use a rigid nontrivial finite factor and an infinite rigid end."""
    mask = sum(1 << (th.var[p] - 1) for p in ("finite", "rigid", "t0"))
    by_left = defaultdict(list)
    for key, (h, name) in sorted(decisions.items()):
        if key & mask != mask:
            continue
        x = decode_profile(key, th.all_props)
        if x["discrete"]:
            continue
        assert h == "zfc" and not x["subsingleton"]
        sig = tuple(x[p] for p in (PSEUDO, CWH, STAB, "connected"))
        by_left[sig].append((key, name))
    partners = [p for p in ends.models() if p[0]["rigid"] and not p[0][CLOSED]]
    seen = set()
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        fields = (*attachments.PRESERVED, CUT, DIM)
        plan = e.slice_plan(fields)
        for left in by_left.values():
            x = decode_profile(left[0][0], th.all_props)
            assert x[HFPP] and x[ends.ABELIAN]
            right = [
                e.arg_literals(y, op.arg2_offset)
                + e.arg_literals(ends.conclusions(x, y, large), op.result_offset)
                for y, large, _, _ in partners
            ]
            inputs = [products.literals(key, th.nvars, op.arg1_offset) for key, _ in left]
            matrix = e.evaluate_edge_literals_matrix_indexed("product", inputs, right, plan)
            for (_, wx), outputs in zip(left, matrix, strict=True):
                for (y, _, hyp, wy), z in zip(partners, outputs, strict=True):
                    if z is None or (z, hyp) in seen:
                        continue
                    q = decode_profile(z, fields)
                    if q[DIM] and not y["ultraconnected"]:
                        continue
                    assert q["rigid"] and not q[CUT] and y["has-generic-point"]
                    k = SIZES[BY_SIG[tuple(q[p] for p in chains.SIZE)]]
                    assert guard(k) == hyp
                    seen.add((z, hyp))
                    yield q, k, f"product({wx},{wy})"


def applications(c, th, decisions):
    for q, k, prod in products_at_mark(c, th, decisions):
        for two in (False, True):
            for cut in (False, True) if q["connected"] else (False,):
                base = {
                    **q,
                    CLOSED: True,
                    CWH: not two,
                    PSEUDO: False,
                    attachments.ED: False,
                    CUT: cut,
                }
                orig = tuple(th.lit(p, b) for p, b in base.items())
                facts = {
                    **sparse_facts(base, k, 2),
                    CLOSED: two,
                    OPEN: True,
                    CWH: True,
                    KERNEL: False,
                    STAB: False,
                    HFPP: True,
                    CUT: cut,
                }
                yield orig, k, facts, f"single-terminal({prod},{int(two)},{int(cut)})"


def marked_single(c, th, decisions):
    pages = {
        "artinian-double-closed-point": "MarkedFibres.InfiniteBase.double_closed",
        "artinian-rigid-single-terminal": "ChainAttachment.single_terminal",
        "artinian-rigid-single-fork": "ChainAttachment.single_fork",
    }
    for p, decl in (ends.DEPENDENCIES | pages).items():
        t = c.theorems[p]
        if (
            t.kind != "general"
            or t.status != "lean"
            or t.axioms
            or t.lean != "TopologyByExample." + decl
        ):
            raise ValueError("unexpected theorem linkage", p)
    return solve_quotients(c, th, applications(c, th, decisions))
