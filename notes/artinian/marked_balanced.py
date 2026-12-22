"""Invariant T₀ and non-T₀ summands, and sums preserving local injective paths."""

from collections import defaultdict
from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine

from marked_sums import OPEN_FIN, masks, tables, cardinal_sums, check_links
from sums import GROUP, STAB, ABELIAN, CLOSED, HFPP

LIPC = "locally-injectively-path-connected"
D = "van-douwen-d-space"


def lipc_actions(c, th):
    """Certify the action tests for locally injectively path connected summands."""
    ctx = {"artinian": True, OPEN_FIN: False, LIPC: True}
    groups = {p: p == STAB for p in GROUP if p != HFPP}
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            left = e.arg_literals(ctx, op.arg1_offset)
            both = left + e.arg_literals(ctx, op.arg2_offset)
            assert s.solve(assumptions=both)
            for p, b in groups.items():
                for off in (op.arg1_offset, op.result_offset):
                    assert not s.solve(assumptions=both + e.arg_literals({p: not b}, off)), p
            for p in ("homogeneous", OPEN_FIN):
                assert not s.solve(
                    assumptions=both + e.arg_literals({p: True}, op.result_offset)
                ), p
            assert not s.solve(
                assumptions=both
                + [
                    -th.var[HFPP] - op.arg1_offset,
                    -th.var[HFPP] - op.arg2_offset,
                    th.var[HFPP] + op.result_offset,
                ]
            )


def check_balanced(c):
    check_links(c)
    for page, suffix in (
        ("non-t0", "non_t0"),
        ("connected-closed", "connected_closed"),
        ("closed-point", "closed_points"),
    ):
        t = c.theorems["sum-invariant-" + page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample.HomeoGroups.sum_invariant_of_" + suffix
        ):
            raise ValueError("unexpected theorem linkage", page)


def marked_balanced(c, th, decisions):
    check_balanced(c)
    m = masks(c, th, both=True)
    a, combine = tables(th, m)
    lipc_actions(c, th)
    assert not m["x"] and not m["y"]

    def bit(p):
        return 1 << (th.var[p] - 1)

    t0, ab, con, hf, cc, coh, closed, lipc, d, stab, art, finite = map(
        bit,
        (
            "t0",
            ABELIAN,
            "connected",
            HFPP,
            "countably-compact",
            "coherent",
            CLOSED,
            LIPC,
            D,
            STAB,
            "artinian",
            OPEN_FIN,
        ),
    )
    geom = (m["and"] | m["or"] | m["stab"]) & ~a
    rows = defaultdict(dict)
    cols = defaultdict(dict)

    def store(table, sig, k):
        table[sig].setdefault(k & geom, {}).setdefault(k & a, k)

    for k, (h, _) in decisions.items():
        if k & (art | finite) != art:
            continue
        if k & lipc:
            if k & con:
                store(rows, (1, k & m["size"], h), k)
            store(cols, (1, k & m["size"], h), k)
        if k & (ab | cc | coh | hf) == ab | cc | coh:
            if k & t0:
                store(cols, (0, k & m["size"], h), k)
            elif k & con:
                store(rows, (0, k & m["size"], h), k)
    sizes = {s for _, s, _ in rows}
    sums = cardinal_sums(c, th, sizes)
    assert all(sums[s, s] == s for s in sizes)
    result = {}
    for sig, left in rows.items():
        path, size, h = sig
        right = cols.get(sig, {})
        common = size | m["1"] | stab
        seen = set()
        for x, lterms in left.items():
            xs = frozenset(lterms)
            for y, rterms in right.items():
                if path:
                    # For positive HFPP, keep X invariant under all homeomorphisms.
                    if (x | y) & hf and not (
                        x & hf and ((x & closed and not y & closed) or (not x & closed and y & d))
                    ):
                        continue
                z = common | (x & y & m["and"]) | ((x | y) & m["or"])
                ys = frozenset(rterms)
                if (z, xs, ys) in seen:
                    continue
                seen.add((z, xs, ys))
                for b, (xv, yv, _) in combine(xs, ys, False).items():
                    key = z | b
                    if key in decisions or key in result:
                        continue
                    label = "lipc-sum" if path else "non-t0-sum"
                    wx = decisions[lterms[xv]][1]
                    wy = decisions[rterms[yv]][1]
                    result[key] = h, f"{label}({wx},{wy})"
    return result
