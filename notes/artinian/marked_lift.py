"""Mixed sums of infinite fibres over two contractible-factor products."""

from itertools import batched
from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import ends
import products
import sums
from marked import KQ
from marked_replace import (
    FIELDS,
    LIPC,
    OPEN,
    CLOSED,
    CWH,
    PSEUDO,
    KERNEL,
    HFPP,
    transfers,
    quotients,
    inflate,
)


def cardinal_layers(q):
    """Give each minimal point the full infinite size, at least continuum."""
    for r, h, label in inflate(q):
        if not r[LIPC] or not label.endswith(",3,0,1)"):
            continue
        kappa = label.split(",")[0].split("(")[1]
        assert label == f"layers({kappa},3,0,1)" and not r[CLOSED] and not r[OPEN]
        yield r, h, kappa


def options(e, th, decisions):
    base = list(quotients(e, th, decisions))
    left = {}
    for q, h, n, variants in base:
        if not (q["rigid"] and q["countable"] and q["compact"] and q["coherent"]):
            continue
        assert q[CLOSED] and not q[CWH] and q[KERNEL] and h == "zfc"
        for r, g, label in inflate(q):
            if not (r[LIPC] and r[CLOSED]):
                continue
            kappa = label.split(",")[0].split("(")[1]
            if label not in (f"middle({kappa},3,1,1)", f"layers({kappa},3,1,1)"):
                continue
            assert not r[PSEUDO] and r[HFPP] and not r[OPEN]
            assert r[CWH] != r[KERNEL]
            left.setdefault(
                (tuple(name for _, name in variants), kappa, r[CWH]), (r, g, n, variants)
            )
    seen = set()
    for q, h, n, variants in base:
        if not q["rigid"] or q[CLOSED] and not q["compact"]:
            continue
        for r, g, kappa in cardinal_layers(q):
            for one in (True, False):
                if one and q[CLOSED]:
                    continue
                v, gv, first, orig = left[tuple(name for _, name in variants), kappa, one]
                assert gv == g and orig == variants
                # If all closed points are retained, v is a D-space. Otherwise use
                # the same test on the two Kolmogorov quotients, q having no closed point.
                assert v[KERNEL] or not q[CLOSED]
                assert v[HFPP] and r[HFPP]
                sig = tuple(r[p] for p in FIELDS), h, g, one, tuple(name for _, name in variants)
                if sig in seen:
                    continue
                seen.add(sig)
                yield r, v, h, g, n, first, kappa, one, variants


def edges(e, th, decisions):
    op = e.operators["sum"]
    plans = e.slice_plan(FIELDS)
    double = next(
        decode_profile(k, th.all_props)
        for k, (h, _) in decisions.items()
        if h == "zfc"
        and all(k & (1 << (th.var[p] - 1)) for p in ("finite", "discrete"))
        and not k & sum(1 << (th.var[p] - 1) for p in ("at-least-three-points", "subsingleton"))
    )
    assert double[KERNEL] and not double[HFPP]
    for r, v, h, g, n, first, kappa, one, variants in options(e, th, decisions):
        act = sums.sum_action(r, v)
        a = (
            e.arg_literals(r, op.arg1_offset)
            + e.arg_literals(v, op.arg2_offset)
            + e.arg_literals(act, op.result_offset)
        )
        z = e.evaluate_edge_literals("sum", a, plans)
        if z is None:
            raise ValueError("incomplete mixed layers", n, first)
        x = decode_profile(z, FIELDS)
        assert x[LIPC] and not x[OPEN] and x[HFPP] and x[CWH] == one and not x[KERNEL]
        # All points of the two products are nonisolated. The new addend is discrete.
        act = sums.sum_action(x, double)
        common = e.arg_literals(x, op.arg1_offset) + e.arg_literals(double, op.arg2_offset)
        common += e.arg_literals(act, op.result_offset)
        for alg, name in variants:
            label = f"paired-layers({first},{n},{kappa},{int(one)},{name})"
            yield common + e.arg_literals(alg, op.result_offset), label, h, g


def marked_lift(c, th, decisions):
    pages = {
        "sum-invariant-isolated-generisations": "HomeoGroups.sum_invariant_of_no_isolated",
        "sum-invariant-quotient": "HomeoGroups.sum_invariant_of_quotient",
        "sum-kolmogorov-quotients": "HomeoGroups.sum_quotient",
        "sum-euler-replacing-contractible-factor": "IndependentProjection.mixed_double_iff",
        "infinite-marked-indiscrete-fibres": "MarkedFibres.InfiniteBase.realize",
        "infinite-endpoint-indiscrete-fibres": "MarkedFibres.InfiniteBase.realize_layers",
    }
    for p, decl in (ends.DEPENDENCIES | sums.PAGES | pages).items():
        t = c.theorems[p]
        if (
            t.kind != "general"
            or t.status != "lean"
            or t.axioms
            or t.lean != "TopologyByExample." + decl
        ):
            raise ValueError("unexpected theorem linkage", p)
    out = products.Decisions(th)
    with OperatorEngine(c, th, only={"product", "sum", KQ}) as e:
        transfers(e, th)
        with Solver(name="g4", bootstrap_with=th.zfc_clauses) as s:
            assert not s.solve(
                assumptions=[
                    th.var["artinian"],
                    th.var["has-generic-point"],
                    -th.var["contractible"],
                ]
            )
            assert not s.solve(assumptions=[th.var["finite"], -th.var["artinian"]])
        add = e.operators["sum"]
        with Solver(name="g4", bootstrap_with=add.clauses) as s:
            for p in sums.ALG:
                if p == sums.EULER:
                    continue
                for sign in (1, -1):
                    v = th.var[p]
                    assert not s.solve(
                        assumptions=[
                            sign * (v + add.arg1_offset),
                            sign * (v + add.arg2_offset),
                            -sign * (v + add.result_offset),
                            th.var["artinian"] + add.arg1_offset,
                            th.var["artinian"] + add.arg2_offset,
                        ]
                    ), p
        plan = e.slice_plan(th.all_props)
        for batch in batched(edges(e, th, decisions), 1024):
            results = e.evaluate_edge_literals_each("sum", [], [a for a, _, _, _ in batch], plan)
            for z, (_, label, h, g) in zip(results, batch, strict=True):
                if z is None:
                    raise ValueError("incomplete sum", label)
                out.offer(z, label, h, g)
    return out.complete
