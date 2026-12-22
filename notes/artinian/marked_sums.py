"""Artinian sums distinguished by cardinality, quotient size or closed points."""

from collections import defaultdict
from functools import cache

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import products
from sums import ALG, GROUP, EULER, STAB, HFPP, CLOSED, ABELIAN, FINITE, TORSION


OPEN_FIN = "finitely-many-open-sets"
CARDINAL = (*chains.SIZE, "countably-infinite")


def masks(c, th, countably_infinite=False, *, larger=False, by_group=False, both=False):
    """Compile all 312 coordinate laws by SAT except the invariant group and Euler tests."""
    result = defaultdict(int)
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        if both:
            left = right = {"artinian": True, OPEN_FIN: False}
        elif by_group:
            left = right = {"artinian": True, "finite": False, "t0": True}
        elif larger:
            left = {"artinian": True, OPEN_FIN: False}
            right = {"artinian": True, OPEN_FIN: True, "finite": False}
        elif countably_infinite:
            left = {"artinian": True, "connected": True, "countable": False}
            right = {"artinian": True, "finite": False, "countable": True}
        else:
            left = {"artinian": True, "finite": False}
            right = {"finite": True, "empty-space-property": False}
        assumptions = e.arg_literals(left, op.arg1_offset)
        assumptions += e.arg_literals(right, op.arg2_offset)
        assumptions += e.arg_literals({"homogeneous": False}, op.result_offset)
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            if by_group:
                # Equal comparison signs suffice. Equality of actual sizes is unnecessary.
                for p in CARDINAL:
                    x, y = (th.var[p] + j for j in (op.arg1_offset, op.arg2_offset))
                    s.add_clause([-x, y])
                    s.add_clause([x, -y])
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
                if (both or larger) and p in CARDINAL:
                    rule = "size"
                elif p in GROUP:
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
            ass = [th.var["artinian"], -th.var["connected"], -th.var["finite"]]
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


def join(c, th, decisions, *, countably_infinite=False, by_group=False):
    """Group actual inputs by the coordinates that affect a sum.

    The shared part is split between algebraic signs and the rest. The
    other properties depend on X alone or are constant. Each combination
    used below retains one original input for each of the two summands.
    """
    m = masks(c, th, countably_infinite, by_group=by_group)
    a, combine = tables(th, m)
    if not by_group:
        check_doubling(c, th, m, countably_infinite)

    def bit(p):
        return 1 << (th.var[p] - 1)

    var = (m["and"] | m["or"] | m["stab"]) & ~a
    f, con, d, closed, ct, rigid, stab, empty = map(
        bit,
        (
            "finite",
            "connected",
            "van-douwen-d-space",
            CLOSED,
            "countable",
            "rigid",
            STAB,
            "empty-space-property",
        ),
    )
    ab, fixed = bit(ABELIAN), bit(HFPP)
    assert not (var & m["x"])
    assert m["0"] & (con | f) == con | f and m["1"] & bit("artinian")
    assert d & var and closed & var
    left = {}
    right = {}
    same = sum(map(bit, CARDINAL)) if by_group else 0
    lm = var | con | closed | same
    rm = var | m["y"] | d | same
    t0, fg = bit("t0"), bit(FINITE)
    artinian = bit("artinian")
    for k, (hyp, _) in decisions.items():
        if k & empty or not k & artinian:
            continue
        # A nontrivial sum is disconnected. Its cardinal signs cannot
        # require the stronger cofinality assumption of a Toronto chain.
        # Do not let such a chain displace another representative.
        if hyp in ("continuum-at-least-aleph-omega", "singular_gap_c_power"):
            continue
        if countably_infinite and k & f:
            continue
        if by_group:
            # Apply sum_invariant_of_lines with a singleton first factor on
            # the connected side. Both summands lack the homeomorphism FPP.
            if k & (f | fixed) or not k & t0 or not k & ab:
                continue
            if k & fg:
                right.setdefault(k & rm, {}).setdefault(k & a, k)
            elif k & con:
                left.setdefault(k & m["x"], {}).setdefault(k & lm, {}).setdefault(k & a, k)
        elif k & (ct if countably_infinite else f):
            right.setdefault(k & rm, {}).setdefault(k & a, k)
        elif k & con or (not countably_infinite and not k & closed):
            left.setdefault(k & m["x"], {}).setdefault(k & lm, {}).setdefault(k & a, k)
    rhs = [(y, frozenset(terms)) for y, terms in right.items()]

    @cache
    def possibilities(x, xs):
        seen = set()
        out = []
        for y, ys in rhs:
            if (x ^ y) & same:
                continue
            if not x & con and not y & d:
                continue
            z = (x & y & m["and"]) | ((x | y) & m["or"]) | (y & m["y"])
            if (x & stab or not y & rigid) and (y & stab or not x & rigid):
                z |= stab
            # Replacing Y by Y + Y loses rigidity and HFPP, and has
            # abelian group exactly if Y was rigid. Require both sums
            # to have the same action signs. The new stabilizer test
            # needs no information about the double since X is nonrigid.
            allow_copy = bool(
                not by_group
                and not x & rigid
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
                    if cancel:
                        assert hy == "zfc"
                        delayed.setdefault((key, hyp), (wx, wy))
                    else:
                        results.offer(key, f"sum({wx},{wy})", hyp, hy)
    for (key, hyp), (wx, wy) in delayed.items():
        if key not in results.complete:
            results.offer(key, f"once-or-twice({wx},{wy})", hyp)
    return results.complete


def check_doubling(c, th, m, countably_infinite=False, *, larger=False):
    """Verify the ordinary coordinates used for two copies of a summand."""
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            for p in th.all_props:
                v = th.var[p]
                x, y = (v + j for j in (op.arg1_offset, op.arg2_offset))
                s.add_clause([-x, y])
                s.add_clause([-y, x])
            right = ({"artinian": True, "countable": True, "finite": False} if countably_infinite
                     else {"finite": True, "empty-space-property": False})
            checks = (
                (right, m["y"] | m["and"] | m["or"]),
                (
                    {
                        "artinian": True,
                        "finitely-many-open-sets": False,
                        "connected": False,
                    },
                    -1,
                ),
            )
            if larger:
                keep = m["y"] | m["and"] | m["or"] | m["size"] | (1 << (th.var[OPEN_FIN] - 1))
                checks = (({OPEN_FIN: True, "finite": False, "artinian": True}, keep),)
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
                if larger:
                    for i in (op.arg1_offset, op.result_offset):
                        for p in (
                            "rigid",
                            FINITE,
                            TORSION,
                            ABELIAN,
                            "countable-homeomorphism-group",
                        ):
                            assert not s.solve(assumptions=a + [th.var[p] + i]), p
                        assert not s.solve(assumptions=a + [-th.var[STAB] - i])
                if ctx.get("countable"):
                    # The two copies still qualify as the smaller summand.
                    # Finite generation gives finitely many clopens, so finiteness
                    # and torsion of the group pass in both directions.
                    for p in ("countable", "finitely-generated-homology", "artinian"):
                        assert not s.solve(assumptions=a + [-th.var[p] - op.result_offset]), p
                    assert not s.solve(assumptions=a + [th.var["finite"] + op.result_offset])
                elif ctx.get("finite"):
                    for p in ("finite", FINITE, "countable-homeomorphism-group", TORSION):
                        assert not s.solve(assumptions=a + [-th.var[p] - op.result_offset]), p


def doubles(c, th, decisions, added):
    """Two copies of an infinite-quotient space, connected or disconnected.

    The double has the same cardinality and Euler zero test as the input.
    Its group is finite or torsion precisely when the input group is.
    Only a connected rigid input gives a point with trivial stabilizer.
    """

    def bit(p):
        return 1 << (th.var[p] - 1)

    forbid = bit(OPEN_FIN)
    need = bit("artinian") | bit("finitely-generated-homology")
    m = masks(c, th, both=True)
    # The sum has infinitely many opens, ruling out homogeneity.
    assert forbid & (m["and"] | m["0"])
    keep = (m["x"] | m["y"] | m["and"] | m["or"] | m["size"] | m["euler"])
    keep &= ~sum(map(bit, ("rigid", HFPP, ABELIAN, STAB)))
    connected, stab, rigid, abelian = map(bit, ("connected", STAB, "rigid", ABELIAN))
    assert m["0"] & connected
    out = {}
    for inputs in (decisions, added):
        for k, (g, w) in inputs.items():
            if k & forbid or k & need != need:
                continue
            z = (k & keep) | m["1"]
            if k & rigid:
                z |= abelian
            if not (k & rigid and k & connected):
                z |= stab
            if z not in decisions and z not in added:
                out.setdefault(z, (g, f"copies({w})"))
    return out


def check_links(c):
    pages = {
        "sum-distinguished-summands": "distinguished_summands",
        "sum-avoid-euler-cancellation": "avoid_cancellation",
        "sum-invariant-action-tests": "sum_action_tests",
        "sum-double-action-tests": "double_tests",
        "sum-connected-double-action-tests": "connected_double_tests",
        "sum-invariant-connected-lines": "sum_invariant_of_lines",
        "sum-invariant-infinite-quotient-lines": "sum_invariant_of_infinite_quotient_lines",
    }
    names = {p: "HomeoGroups." + name for p, name in pages.items()}
    names.update({
        "finitely-generated-homology-finite-clopens": "IndependentProjection.finiteClopens_of_fg",
        "sum-finite-clopens-finite-homeomorphism-group":
            "IndependentProjection.finiteHomeomorphismGroup_sum_iff",
        "sum-finite-clopens-torsion-homeomorphism-group":
            "IndependentProjection.torsionHomeomorphismGroup_sum_iff",
    })
    for page, name in names.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)


def marked_sums(c, th, decisions):
    check_links(c)
    out = join(c, th, decisions)
    out.update(join(c, th, decisions, countably_infinite=True))
    for key, value in infinite_right(c, th, decisions).items():
        out.setdefault(key, value)
    out.update(doubles(c, th, decisions, out))
    return out


def t0_sums(c, th, decisions):
    """Use all T₀ sums as input before the fibre constructions."""
    check_links(c)
    t0 = 1 << (th.var["t0"] - 1)
    base = {k: v for k, v in decisions.items() if k & t0}
    out = join(c, th, base)
    # A countable chain together with a finite summand can itself
    # serve as the countable side of a sum with an uncountable chain.
    base.update(out)
    out.update(join(c, th, base, countably_infinite=True))
    out.update(doubles(c, th, base, out))
    base.update(out)
    out.update(join(c, th, base, by_group=True))
    assert all(k & t0 for k in out)
    return out


def cardinal_sums(c, th, sizes):
    """Use the sum transfers for the complete cardinal comparison, including equality."""
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        plan = e.slice_plan(CARDINAL)
        facts = {s: {p: bool(s & (1 << (th.var[p] - 1))) for p in CARDINAL} for s in sizes}
        table = {}
        for x, f in facts.items():
            left = e.arg_literals(f, op.arg1_offset)
            for y, g in facts.items():
                guards = set()
                for row in (f, g):
                    hyp = products.guard({**row, "hereditarily-connected": False})
                    guards.update(products.hypotheses(hyp))
                if {"ch", "~ch"} <= guards:
                    continue
                z = e.evaluate_edge_literals("sum", left + e.arg_literals(g, op.arg2_offset), plan)
                if z is None:
                    raise ValueError("incomplete cardinal sum", x, y)
                result = decode_profile(z, CARDINAL)
                table[x, y] = sum(1 << (th.var[p] - 1) for p in CARDINAL if result[p])
        return table


def infinite_right(c, th, decisions):
    """Use connected infinite-quotient X and arbitrary infinite finite-quotient Y.

    Their absolute sizes can be in either order. If X is disconnected, allow
    the closed-point criterion for invariance instead.
    """
    # Apply the quotient-line theorem with a singleton first factor and
    # the whole left quotient as the infinite connected second factor.
    with OperatorEngine(c, th, only={"kolmogorov-quotient"}) as e:
        op = e.operators["kolmogorov-quotient"]
        with Solver(name="g4", bootstrap_with=op.clauses) as s:
            a = e.arg_literals(
                {"artinian": True, OPEN_FIN: False, "connected": True}, op.arg1_offset
            )
            assert s.solve(assumptions=a)
            assert not s.solve(assumptions=a + [th.var["finite"] + op.result_offset])
            assert not s.solve(assumptions=a + [-th.var["connected"] - op.result_offset])
    m = masks(c, th, larger=True)
    a, combine = tables(th, m)
    check_doubling(c, th, m, larger=True)

    def bit(p):
        return 1 << (th.var[p] - 1)

    var = (m["and"] | m["or"] | m["stab"]) & ~a
    con, d, closed, rigid, stab, empty = map(
        bit, ("connected", "van-douwen-d-space", CLOSED, "rigid", STAB, "empty-space-property")
    )
    finite, q, art = map(bit, ("finite", OPEN_FIN, "artinian"))
    assert m["0"] & (con | bit("t0")) == con | bit("t0")
    assert d & var and closed & var and not m["y"]
    rows = {}
    cols = {}
    for k, (hyp, _) in decisions.items():
        if k & (finite | empty) or not k & art:
            continue
        if k & q:
            cols.setdefault((k & m["size"], hyp), {}).setdefault(k & var, {}).setdefault(k & a, k)
        elif k & con or not k & closed:
            rows.setdefault((k & (m["x"] | m["size"]), hyp), {}).setdefault(
                k & (var | con), {}
            ).setdefault(k & a, k)
    sizes = {s & m["size"] for s, _ in [*rows, *cols]}
    table = cardinal_sums(c, th, sizes)
    out = products.Decisions(th)
    fixed = bit(HFPP)

    def body(variant):
        return tuple((z, frozenset(terms)) for z, terms in sorted(variant.items()))

    jobs = defaultdict(list)
    for (base, hx), variants in rows.items():
        left = body(variants)
        for (size, hy), rhs in cols.items():
            k = table.get((base & m["size"], size))
            if k is None:
                continue
            extra = {hx, hy} - products.hypotheses(out.needed(k))
            if extra and extra not in ({"ch"}, {"~ch"}):
                continue
            common = base & m["x"] | k | m["1"]
            jobs[left, body(rhs)].append((common, hx, hy, variants, rhs))
    # Group pairs by their available geometric and algebraic patterns.
    # Use only witnesses of the specified size in each actual application.
    for (left, right), cases in jobs.items():
        recipes = {}
        tested = set()
        for x, xs in left:
            for y, ys in right:
                if not x & con and not y & d:
                    continue
                assert y & stab and not y & rigid
                z = (x & y & m["and"]) | ((x | y) & m["or"]) | stab
                # Y and Y + Y have nontrivial stabilizers and nonperiodic groups.
                # Only the fixed-point test may change under this replacement.
                allow_copy = bool(x & fixed or not y & fixed)
                test = z, xs, ys, allow_copy
                if test in tested:
                    continue
                tested.add(test)
                for b, (xv, yv, cancel) in combine(xs, ys, allow_copy).items():
                    if not cancel or z | b not in recipes:
                        recipes[z | b] = (x, xv, y, yv, cancel)
        for common, hx, hy, variants, rhs in cases:
            for body_key, (x, xv, y, yv, cancel) in recipes.items():
                key = common | body_key
                if key in decisions or key in out.complete:
                    continue
                wx = decisions[variants[x][xv]][1]
                wy = decisions[rhs[y][yv]][1]
                code = "once-or-twice" if cancel else "sum"
                out.offer(key, f"{code}({wx},{wy})", hx, hy)
    return out.complete
