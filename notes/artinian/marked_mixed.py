"""Sums with one marked and one ordinary product over the same finite factor."""

from collections import defaultdict
from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import ends
import marked_support
import paired
import sums
from marked import KQ
from marked_replace import (
    FIELDS,
    LIPC,
    OPEN_FIN,
    WEIGHT,
    SECOND,
    OPEN,
    CLOSED,
    CWH,
    PSEUDO,
    KERNEL,
    CUT,
    ABELIAN,
    TORSION,
    FINITE,
    COUNT_G,
    STAB,
    HFPP,
    transfers,
    contractible,
)


def vertical_facts(w):
    """A fixed-point-free space over F×R. R has at most one closed point."""
    return {
        **w,
        "t0": False,
        OPEN: False,
        CLOSED: False,
        CWH: True,
        KERNEL: False,
        CUT: False,
        STAB: True,
        HFPP: False,
        "rigid": False,
        ABELIAN: True,
        PSEUDO: w[PSEUDO],
        FINITE: w[FINITE],
        COUNT_G: w[FINITE],
        TORSION: w[TORSION],
        LIPC: False,
        OPEN_FIN: False,
        WEIGHT: w["cardinality-at-most-c"],
        SECOND: w["countable"],
    }


def partners():
    yield from marked_support.partners()
    for y, large, hyp, n in ends.models():
        if y[CWH] and not y[FINITE] and y[TORSION] and y[ABELIAN]:
            yield y, large, hyp, n


def bases(e, th, decisions):
    split, _, simple = sums.inputs(th, decisions)
    grouped = defaultdict(list)
    for x, _, alg, label in sums.bases(e, split, simple):
        if alg:
            grouped[tuple(sorted(x.items()))].append((alg, label))
    return grouped


def projections(e, x, tails):
    op = e.operators["product"]
    cols = tuple(p for p in FIELDS if p != STAB)
    left = e.arg_literals(x, op.arg1_offset)
    right = []
    for y, large, _, _ in tails:
        assert y[ABELIAN] and not y.get("rigid", y[HFPP]) and not x[PSEUDO]
        extra = {
            HFPP: y[HFPP],
            FINITE: y[FINITE],
            TORSION: y[TORSION],
            ABELIAN: True,
            PSEUDO: large,
            CWH: not y[CLOSED],
            CUT: False,
        }
        right.append(e.arg_literals(y, op.arg2_offset) + e.arg_literals(extra, op.result_offset))
    results = e.evaluate_edge_literals_each("product", left, right, e.slice_plan(cols))
    for (y, large, h, n), z in zip(tails, results, strict=True):
        if z is None:
            arm = right[tails.index((y, large, h, n))]
            missing = [
                p
                for p in cols
                if e.evaluate_edge_literals("product", left + arm, e.slice_plan((p,))) is None
            ]
            raise ValueError("Incomplete product", x, n, missing)
        w = decode_profile(z, cols)
        assert w[HFPP] == y[HFPP] and not w["rigid"] and w[CLOSED] == y[CLOSED]
        yield w, h, n


def final_probes(e, th, decisions):
    op = e.operators["sum"]
    double = next(
        (decode_profile(k, th.all_props), n)
        for k, (h, n) in decisions.items()
        if h == "zfc"
        and all(k & (1 << (th.var[p] - 1)) for p in ("discrete", "finite"))
        and not k
        & ((1 << (th.var["at-least-three-points"] - 1)) | (1 << (th.var["subsingleton"] - 1)))
    )
    assert not double[0][HFPP] and double[0][KERNEL]
    right = [
        (y, n)
        for y, h, n in contractible(th, decisions)
        if h == "zfc" and y["finite"] and not y[HFPP] and y[ABELIAN]
    ]
    right = list(
        {
            tuple(y[p] for p in (OPEN, CLOSED, PSEUDO, CWH, LIPC, sums.DIM)): (y, n)
            for y, n in right
        }.values()
    )
    tails = list(partners())
    pairs = [m for m in paired.models() if m[0][ABELIAN] and m[1]]
    plan = e.slice_plan(FIELDS)
    for signs, variants in bases(e, th, decisions).items():
        x = dict(signs)
        x.update({PSEUDO: False, CWH: False, HFPP: True, STAB: False, ABELIAN: True})
        seen = set()

        def probes(r, y, code, h):
            act = sums.sum_action(r, y)
            probe = (
                e.arg_literals(r, op.arg1_offset)
                + e.arg_literals(y, op.arg2_offset)
                + e.arg_literals(act, op.result_offset)
            )
            for alg, name in variants:
                yield probe + e.arg_literals(alg, op.result_offset), h, f"{code},{name})"

        stems = {}
        for q, h, n in projections(e, x, tails):
            r = vertical_facts(q)
            if q[PSEUDO] and q[FINITE]:
                stems.setdefault(
                    (
                        tuple(q[p] for p in chains.SIZE),
                        q["locally-countable"],
                        q["coherent"],
                        q["countably-compact"],
                        q["lindelof"],
                    ),
                    (r, h, n),
                )
            sig = tuple(r[p] for p in FIELDS)
            if sig in seen:
                continue
            seen.add(sig)
            for y, b in right:
                yield from probes(r, y, f"replace-vertical({n},{b}", h)
        for q, h, n in projections(e, x, pairs):
            key = (
                tuple(q[p] for p in chains.SIZE),
                q["locally-countable"],
                q["coherent"],
                q["countably-compact"],
                q["lindelof"],
            )
            r, g, u = stems[key]
            assert h == g and not q[HFPP] and not q[CLOSED] and q["t0"]
            act = {p: r[p] and q[p] for p in sums.GROUP if p != STAB}
            act[STAB] = True
            add = e.arg_literals(r, op.arg1_offset) + e.arg_literals(q, op.arg2_offset)
            add += e.arg_literals(act, op.result_offset)
            z = e.evaluate_edge_literals("sum", add, plan)
            if z is None:
                raise ValueError("incomplete sum", n, u)
            s = decode_profile(z, FIELDS)
            assert not s[CLOSED]
            yield from probes(s, double[0], f"vertical-pair({u},{n}", h)


def marked_mixed(c, th, decisions):
    pages = {
        "sum-invariant-isolated-generisations": "HomeoGroups.sum_invariant_of_no_isolated",
        "sum-kolmogorov-quotients": "HomeoGroups.sum_quotient",
        "sum-invariant-infinite-quotient-lines": "HomeoGroups.sum_invariant_of_infinite_quotient_lines",
        "sum-euler-replacing-contractible-factor": "IndependentProjection.mixed_double_iff",
        "product-second-coordinate-marks": "MarkedFibres.Moving.vertical_tests",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
    }
    for p, decl in (ends.DEPENDENCIES | paired.PAGES | sums.PAGES | pages).items():
        t = c.theorems[p]
        if (
            t.kind != "general"
            or t.status != "lean"
            or t.axioms
            or t.lean != "TopologyByExample." + decl
        ):
            raise ValueError("unexpected theorem linkage", p)
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as s:
        for p in ("has-generic-point", "ultraconnected"):
            assert not s.solve(
                assumptions=[
                    th.var["artinian"],
                    th.var[p],
                    -th.var["finite"],
                    -th.var["contractible"],
                ]
            )
    with OperatorEngine(c, th, only={"product", "sum", KQ}) as e:
        transfers(e, th)
        op = e.operators[KQ]
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            assert not s.solve(
                assumptions=[th.var["artinian"], th.var[FINITE], -th.var[FINITE] - op.result_offset]
            )
        add = e.operators["sum"]
        with Solver(name="g4", bootstrap_with=add.clauses) as s:
            # The two halves carry the algebraic signs of the original split.
            # Euler vanishing for their sum uses the mixed-double theorem.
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
        return sums.finish(e, th, final_probes(e, th, decisions))
