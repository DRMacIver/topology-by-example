"""A single exceptional closed point of a product or sum."""

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import ends
import moving
import poles
import sums
from attachments import ED
from ends import ABELIAN, CLOSED, CWH, DIM, HFPP, PSEUDO, STAB
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_motion import CUT, KERNEL, OPEN
from marked_sparse import sparse_facts

FPP = "fixed-point-property"
GENERIC = "has-generic-point"
KEEP = tuple(p for p in attachments.PRESERVED if p != FPP)
FIELDS = (*KEEP, CLOSED, CUT, ED, CWH, PSEUDO, DIM, "normal")


def finite_seeds(th):
    """The same rigid quotient and witness as in the checked finite pole models."""
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as sat:
        for rule, term, w, flags in poles.models():
            if rule not in poles.DISTINGUISHED:
                continue
            p, semi, cut = flags
            if semi or cut:
                continue
            body = [v for v in moving.body(th, w, p, semi) if abs(v) != th.var[FPP]]
            body.extend([th.var["rigid"], th.var[ABELIAN], th.var[HFPP]])
            assert sat.solve(assumptions=body)
            for name in (CWH, PSEUDO, STAB, "subsingleton"):
                assert not sat.solve(assumptions=body + [th.var[name]]), (name, w)
            label = f"{rule}({term},{w},{int(p)}00)".replace(" ", "-")
            yield body, label


def fixed_pair(th, q, k, closed, name):
    assert q["rigid"] and q["artinian"] and q["t0"] and not q[PSEUDO]
    facts = {
        **sparse_facts(q, k, 2),
        OPEN: True,
        CLOSED: closed,
        CUT: q[CUT],
        CWH: True,
        STAB: False,
        HFPP: True,
        KERNEL: False,
    }
    key = tuple(th.lit(p, b) for p, b in q.items())
    return key, k, facts, name


def products_at_poles(e, th):
    partners = [m for m in ends.models() if m[0]["rigid"] and m[0]["compact"] and m[0][CWH]]
    op = e.operators["product"]
    assert op.arg1_offset == 0
    seeds = list(finite_seeds(th))
    left = [lits for lits, name in seeds]
    right = []
    x = {"rigid": True, CWH: False, PSEUDO: False, STAB: False, ABELIAN: True, HFPP: True}
    for y, large, _, _ in partners:
        assert y[GENERIC] and y[CLOSED]
        right.append(
            e.arg_literals(y, op.arg2_offset)
            + e.arg_literals(ends.conclusions(x, y, large), op.result_offset)
        )
    matrix = e.evaluate_edge_literals_matrix_indexed("product", left, right, e.slice_plan(FIELDS))
    for (_, seed), row in zip(seeds, matrix, strict=True):
        for (y, large, hyp, tail), z in zip(partners, row, strict=True):
            if z is None:
                raise ValueError("incomplete pole product", seed, tail)
            q = decode_profile(z, FIELDS)
            assert q[CLOSED] and not q[CWH] and not q[CUT]
            k = SIZES[BY_SIG[tuple(q[p] for p in chains.SIZE)]]
            assert guard(k) == hyp
            for cut in (False, True) if q["connected"] else (False,):
                r = {**q, CUT: cut, ED: q[ED] and not cut}
                name = f"pole-product({seed},{tail},{int(cut)})"
                yield fixed_pair(th, r, k, True, name)


def distinguished_sums(e, th, decisions):
    """The connected summand has a unique closed point. The other has none."""
    required = sum(
        1 << (th.var[p] - 1) for p in ("artinian", "t0", "rigid", "countably-compact", ED)
    )
    exclude = sum(1 << (th.var[p] - 1) for p in ("compact", "finite"))
    options = {True: {}, False: {}}
    for key, (hyp, w) in decisions.items():
        if key & required != required or key & exclude:
            continue
        x = decode_profile(key, th.all_props)
        if not x[CWH]:
            continue
        if x[CLOSED] and (not x[GENERIC] or x[PSEUDO] or not x["connected"]):
            continue
        if not x["contractible"]:
            continue
        sig = tuple(x[p] for p in (*chains.SIZE, "locally-countable", DIM, "coherent"))
        options[x[CLOSED]].setdefault(sig, (x, hyp, w))
    op = e.operators["sum"]
    plan = e.slice_plan(FIELDS)
    for sig, (x, h, wx) in options[True].items():
        for key, (y, g, wy) in options[False].items():
            if sig[:-2] != key[:-2]:
                continue
            assert g == h
            inputs = e.arg_literals(x, op.arg1_offset) + e.arg_literals(y, op.arg2_offset)
            inputs += e.arg_literals(sums.sum_action(x, y), op.result_offset)
            z = e.evaluate_edge_literals("sum", inputs, plan)
            if z is None:
                raise ValueError("incomplete distinguished sum", wx, wy)
            q = decode_profile(z, FIELDS)
            k = SIZES[BY_SIG[tuple(q[p] for p in chains.SIZE)]]
            assert h == guard(k) and not q[CUT]
            yield fixed_pair(th, q, k, False, f"one-closed-sum({wx},{wy})")


def normal_caps(th, decisions):
    """Retain complete normality when testing all closed cuts simultaneously."""
    selectors = ("artinian", "t0", "rigid", "compact", "connected", CLOSED, "normal", PSEUDO, CWH)
    required = sum(1 << (th.var[p] - 1) for p in selectors)
    finite = 1 << (th.var["finite"] - 1)
    seen = set()
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as sat:
        assert not sat.solve(assumptions=[th.var[p] for p in selectors] + [-th.var[KERNEL]])
    for key, (h, w) in decisions.items():
        if key & required != required or key & finite:
            continue
        x = decode_profile(key, th.all_props)
        q = {p: x[p] for p in (*FIELDS, "completely-normal")}
        q.update({ED: False, CUT: True})
        sig = tuple(q.values()), h
        if sig in seen:
            continue
        seen.add(sig)
        k = SIZES[BY_SIG[tuple(q[p] for p in chains.SIZE)]]
        assert guard(k) == h
        facts = {
            **sparse_facts(q, k, 2),
            OPEN: True,
            CLOSED: True,
            STAB: False,
            HFPP: True,
            CUT: True,
            CWH: True,
            KERNEL: True,
        }
        yield tuple(th.lit(p, b) for p, b in q.items()), k, facts, f"double(cap({w}),0,0)"


def generic_pairs(th, decisions):
    require = sum(
        1 << (th.var[p] - 1) for p in ("artinian", "t0", "rigid", "compact", GENERIC, DIM)
    )
    exclude = sum(1 << (th.var[p] - 1) for p in ("finite", CWH))
    for key, (h, w) in decisions.items():
        if key & require != require or key & exclude:
            continue
        x = decode_profile(key, th.all_props)
        k = SIZES[BY_SIG[tuple(x[p] for p in chains.SIZE)]]
        assert guard(k) == h
        yield fixed_pair(th, x, k, True, f"double-generic-pair({w})")


def applications(c, th, decisions):
    with OperatorEngine(c, th, only={"product", "sum"}) as e:
        yield from products_at_poles(e, th)
        yield from distinguished_sums(e, th, decisions)
    yield from normal_caps(th, decisions)
    yield from generic_pairs(th, decisions)


def marked_distinguished(c, th, decisions):
    base = "MarkedFibres.InfiniteBase."
    pages = {
        "artinian-double-closed-point": base + "double_closed",
        "single-doubleton-indiscrete-fibres": base + "realize_double",
        "artinian-distinguished-generic": base + "distinguished_of_generic",
        "artinian-distinguished-quotient": base + "distinguished_of_quotient",
        "artinian-generic-unique-closed": base + "unique_closed",
        "product-distinguished-closed": base + "Distinguished.prod",
        "product-distinguished-closed-cuts": base + "Distinguished.predecessors",
        "sum-unique-closed-point": base + "unique_closed_sum",
        "sum-invariant-connected-closed": "HomeoGroups.sum_invariant_of_connected_closed",
        "sum-invariant-action-tests": "HomeoGroups.sum_action_tests",
        "artinian-chains-below-all-closed-points": "ChainAttachment.all_closed_cuts",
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
