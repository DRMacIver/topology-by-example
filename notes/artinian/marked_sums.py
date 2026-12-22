"""Infinite Artinian spaces with an invariant finite summand."""

from collections import defaultdict
from functools import cache

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine

import products
from sums import ALG, GROUP, EULER, STAB, HFPP, CLOSED, ABELIAN, FINITE, TORSION


def masks(c, th):
    """Compile all 312 coordinate laws by SAT except the invariant group and Euler tests."""
    result = defaultdict(int)
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        assumptions = e.arg_literals({"artinian": True, "finite": False}, op.arg1_offset)
        assumptions += e.arg_literals(
            {"finite": True, "empty-space-property": False}, op.arg2_offset
        )
        assumptions += e.arg_literals({"homogeneous": False}, op.result_offset)
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            assert s.solve(assumptions=assumptions)
            for p in th.all_props:
                v = th.var[p]
                x, y, z = (v + j for j in (op.arg1_offset, op.arg2_offset, op.result_offset))
                tests = {
                    "0": [[z]],
                    "1": [[-z]],
                    "x": [[x, -z], [-x, z]],
                    "y": [[y, -z], [-y, z]],
                    "and": [[x, y, -z], [-x, z], [-y, z]],
                    "or": [[-x, -y, z], [x, -z], [y, -z]],
                }
                if p in GROUP:
                    rule = {HFPP: "or", STAB: "stab"}.get(p, "and")
                elif p == EULER:
                    # Vanishing on either summand determines the result.
                    assert all(
                        not s.solve(assumptions=assumptions + t)
                        for t in ([x, y, -z], [x, -y, z], [-x, y, z])
                    )
                    rule = "euler"
                else:
                    rule = next(
                        (
                            r
                            for r, ls in tests.items()
                            if all(not s.solve(assumptions=assumptions + t) for t in ls)
                        ),
                        None,
                    )
                    if rule is None:
                        raise ValueError("Incomplete sum test", p)
                result[rule] |= 1 << (v - 1)
    return result


def tables(th, m):
    """Cache the combinations of homological and homotopy signs independently."""

    def bit(p):
        return 1 << (th.var[p] - 1)

    aps = (*ALG, "h-space")
    a = sum(map(bit, aps))
    eu = bit(EULER)
    assert a & ~(m["and"] | m["or"] | eu) == 0
    # Under the other algebraic signs, Euler characteristic zero can be impossible.
    impossible = set()
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as s:
        for i in range(1 << len(aps)):
            z = sum(bit(p) for j, p in enumerate(aps) if i >> j & 1)
            ass = [th.var["artinian"], -th.var["connected"], -th.var["finite"], -th.var["t0"]]
            ass += [th.lit(p, bool(z & bit(p))) for p in aps]
            if z & eu and not s.solve(assumptions=ass):
                impossible.add(z ^ eu)

    @cache
    def combine(xs, ys, allow_copy):
        table = {}
        for x in sorted(xs):
            for y in sorted(ys):
                z = x & y & (m["and"] | eu) | (x | y) & m["or"]
                cancel = not (x | y) & eu and z not in impossible
                if not cancel:
                    table[z] = x, y, False
                elif allow_copy:
                    table.setdefault(z, (x, y, True))
        return table

    return a, combine


def join(c, th, decisions):
    """Group actual inputs by the coordinates that affect a finite sum.

    The shared part is split between algebraic signs and the rest. The
    other properties depend on X alone or are constant. Each combination
    used below retains one original input for each of the two summands.
    """
    m = masks(c, th)
    a, combine = tables(th, m)
    check_doubling(c, th, m)

    def bit(p):
        return 1 << (th.var[p] - 1)

    var = (m["and"] | m["or"] | m["stab"]) & ~a
    f, con, d, closed, t0, rigid, stab, empty = map(
        bit,
        (
            "finite",
            "connected",
            "van-douwen-d-space",
            CLOSED,
            "t0",
            "rigid",
            STAB,
            "empty-space-property",
        ),
    )
    ab, fixed = bit(ABELIAN), bit(HFPP)
    assert not (var & m["x"])
    assert m["0"] & (con | f) == con | f and m["1"] & bit("artinian")
    assert d & var and closed & var and bit("t0") & var
    left = {}
    right = {}
    lm = var | con | closed
    rm = var | m["y"] | d
    artinian = bit("artinian")
    for k in decisions:
        if k & empty or not k & artinian:
            continue
        if k & f:
            right.setdefault(k & rm, {}).setdefault(k & a, k)
        elif k & con or not k & closed:
            left.setdefault(k & m["x"], {}).setdefault(k & lm, {}).setdefault(k & a, k)
    rhs = [(y, frozenset(terms)) for y, terms in right.items()]

    @cache
    def possibilities(x, xs):
        seen = set()
        out = []
        for y, ys in rhs:
            if not x & con and not y & d:
                continue
            z = (x & y & m["and"]) | ((x | y) & m["or"]) | (y & m["y"])
            if z & t0:
                continue
            if (x & stab or not y & rigid) and (y & stab or not x & rigid):
                z |= stab
            # Replacing Y by Y + Y loses rigidity and HFPP, and has
            # abelian group exactly if Y was rigid. Require both sums
            # to have the same action signs. The new stabilizer test
            # needs no information about the double since X is nonrigid.
            allow_copy = bool(
                not x & rigid
                and z & stab
                and (x & fixed or not y & fixed)
                and (y & rigid or not z & ab)
            )
            if (z, ys, allow_copy) in seen:
                continue
            seen.add((z, ys, allow_copy))
            out.append((z, ys, y, allow_copy, combine(xs, ys, allow_copy)))
        return out

    results = products.Decisions(th)
    delayed = {}
    for common, variants in left.items():
        used = set()
        for x, terms in variants.items():
            xs = frozenset(terms)
            for z, ys, y, allow_copy, matches in possibilities(x, xs):
                sig = (z, xs, ys, allow_copy)
                if sig in used:
                    continue
                used.add(sig)
                whole = z | common | m["1"]
                for b, (xv, yv, cancel) in matches.items():
                    key = whole | b
                    if key in decisions or key in results.complete:
                        continue
                    hyp, wx = decisions[terms[xv]]
                    hy, wy = decisions[right[y][yv]]
                    assert hy == "zfc"
                    if cancel:
                        delayed.setdefault((key, hyp), (wx, wy))
                    else:
                        results.offer(key, f"sum({wx},{wy})", hyp)
    for (key, hyp), (wx, wy) in delayed.items():
        if key not in results.complete:
            results.offer(key, f"once-or-twice({wx},{wy})", hyp)
    return results.complete


def check_doubling(c, th, m):
    """Verify the ordinary coordinates used for two copies of a summand."""
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            for p in th.all_props:
                v = th.var[p]
                x, y = (v + j for j in (op.arg1_offset, op.arg2_offset))
                s.add_clause([-x, y])
                s.add_clause([-y, x])
            checks = (
                ({"finite": True, "empty-space-property": False}, m["y"] | m["and"] | m["or"]),
                (
                    {
                        "artinian": True,
                        "finitely-many-open-sets": False,
                        "connected": False,
                        "t0": False,
                    },
                    -1,
                ),
            )
            for ctx, keep in checks:
                a = e.arg_literals(ctx, op.arg1_offset)
                assert s.solve(assumptions=a)
                for p in th.all_props:
                    if p in GROUP or p == EULER:
                        continue
                    v = th.var[p]
                    if not (1 << (v - 1)) & keep:
                        continue
                    x, z = (v + j for j in (op.arg1_offset, op.result_offset))
                    assert not s.solve(assumptions=a + [x, -z]), p
                    assert not s.solve(assumptions=a + [-x, z]), p
                if ctx.get("finite"):
                    for p in ("finite", FINITE, "countable-homeomorphism-group", TORSION):
                        assert not s.solve(assumptions=a + [-th.var[p] - op.result_offset]), p


def doubles(th, decisions, added):
    """Apply double_tests to disconnected, non-T₀ infinite-quotient inputs."""

    def bit(p):
        return 1 << (th.var[p] - 1)

    forbid = sum(map(bit, ("finitely-many-open-sets", "connected", "t0")))
    need = bit("artinian") | bit("finitely-generated-homology")
    remove = bit(HFPP) | bit(ABELIAN)
    stab = bit(STAB)
    rigid = bit("rigid")
    out = {}
    for inputs in (decisions, added):
        for k, (g, w) in inputs.items():
            if k & forbid or k & need != need:
                continue
            assert not k & rigid
            z = (k & ~remove) | stab
            if z not in decisions and z not in added:
                out.setdefault(z, (g, f"copies({w})"))
    return out


def marked_sums(c, th, decisions):
    pages = {
        "sum-distinguished-summands": "distinguished_summands",
        "sum-avoid-euler-cancellation": "avoid_cancellation",
        "sum-invariant-action-tests": "sum_action_tests",
        "sum-double-action-tests": "double_tests",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample.HomeoGroups." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    out = join(c, th, decisions)
    out.update(doubles(th, decisions, out))
    return out
