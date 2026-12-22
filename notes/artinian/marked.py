"""Mark an isolated and a closed point of a prescribed finite T0 quotient."""
from __future__ import annotations

from itertools import product

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains

SIZES = tuple(k for k in chains.CELLS if k.finite in (None, 4))
KQ = "kolmogorov-quotient"
MARKED = "marked-indiscrete-fibres"


def guard(k):
    return chains.AXIOM_LITERALS.get(k.condition, k.condition)


def seeds(th, decisions):
    """Inputs must be complete witnesses and satisfy MarkedFibres.realize."""
    required = sum(1 << (th.var[p] - 1) for p in ("finite", "t0", "connected"))
    for key, (hyp, witness) in sorted(decisions.items()):
        if hyp != "zfc" or key & required != required:
            continue
        r = decode_profile(key, th.all_props)
        if not all(r[p] for p in ("finite", "t0", "connected", "has-isolated-point",
                                   "has-closed-point")) or r["has-focal-point"]:
            continue
        for opened, closed in product((True, False), repeat=2):
            if r["has-cut-point"] and not (opened and closed):
                continue
            for k in SIZES:
                # k = 4 in the finite cell gives finite size at least four.
                # For infinite k the total cardinality equals the fibre size.
                f = {
                    **k.facts(),
                    "has-isolated-point": opened,
                    "has-closed-point": closed,
                    "has-cut-point": r["has-cut-point"],
                    "homeomorphism-fixed-point-property": opened or closed,
                    "abelian-homeomorphism-group": False,
                    "collectionwise-hausdorff": True,
                }
                if not k.countable and not closed:
                    f["pseudonormal"] = True
                if k.c_cmp >= 0 and not opened:
                    f["locally-injectively-path-connected"] = True
                label = f"marked({witness},{k.name},{int(opened)},{int(closed)})"
                yield key, k, f, label


def quotient_literals(key, n):
    """Fix a complete quotient or exactly the signs known for a partial quotient."""
    if isinstance(key, int):
        return [n + i + 1 if key >> i & 1 else -(n + i + 1) for i in range(n)]
    assert isinstance(key, tuple) and all(1 <= abs(i) <= n for i in key)
    return [n + i if i > 0 else i - n for i in key]


def solve_quotients(c, th, applications):
    """Infer all source signs by propagation, with a SAT fallback for incomplete probes.

    Every application has an existential Lean theorem for the total space.
    Fully assigned source signs are checked using the same cardinal condition
    test as in the SAT probe. A conflicting or partial propagation is answered
    instead by two exact SAT calls including the blocked full-profile test.
    """
    try:
        from topology_by_example._query import UnitPropagator
    except ImportError:
        return _solve_quotients_sat(c, th, applications)
    from itertools import islice

    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        op = engine.operators[KQ]
        if op.arity != 1 or op.arg1_offset != 0 or op.result_offset != n:
            raise ValueError("unexpected quotient variable layout")
        unit = UnitPropagator(op.clauses)
    if not hasattr(unit, "edge_bits_matrix_indexed"):
        return _solve_quotients_sat(c, th, applications)

    targets = list(range(1, n + 1))
    check = {p: 1 << (th.var[p] - 1) for p in (
        *chains.SIZE, "artinian", "t0", "hereditarily-connected", "toronto", "lindelof"
    )}
    out = {}
    it = iter(applications)
    previous, base = None, None
    pending = []
    while batch := list(islice(it, 2048)):
        if len(pending) >= 8192:
            for z, v in _solve_quotients_sat(c, th, pending).items():
                if out.setdefault(z, v)[0] != v[0]:
                    raise ValueError("conflicting conditions", z)
            pending.clear()
        inputs = []
        for key, k, facts, witness in batch:
            if key != previous:
                base = quotient_literals(key, n)
                previous = key
            inputs.append(base + [th.lit(p, v) for p, v in facts.items()])
        matrix = unit.edge_bits_matrix_indexed([], inputs, [[]], 0, [], targets)
        for app, (z,) in zip(batch, matrix, strict=True):
            if z is None:
                pending.append(app)
                continue
            key, k, _, witness = app
            if z not in out:
                r = {p: bool(z & bit) for p, bit in check.items()}
                if not r["artinian"] or r["t0"] or chains.required_condition(r) != k.condition:
                    raise ValueError("unexpected determined model", witness)
                out[z] = guard(k), witness
            elif out[z][0] != guard(k):
                raise ValueError("conflicting conditions", witness, out[z])
    if pending:
        for z, v in _solve_quotients_sat(c, th, pending).items():
            if out.setdefault(z, v)[0] != v[0]:
                raise ValueError("conflicting conditions", z)
    return out


def _solve_quotients_sat(c, th, applications):
    """Constrain the quotient by an existing witness and solve for the total space.

    Every result is checked for existence of a Boolean completion and for its
    uniqueness over all original properties. The selector is local to a single
    probe. Its negative unit makes the blocking clause inert thereafter.
    """
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        op = engine.operators[KQ]
        if op.arity != 1 or op.arg1_offset != 0 or op.result_offset != n:
            raise ValueError("unexpected quotient variable layout")
        cnf = op.clauses
    if max(abs(i) for row in cnf for i in row) > 2 * n:
        raise ValueError("auxiliary quotient variables need separate selectors")
    out = {}
    skipped = 0
    with Solver(name="g4", bootstrap_with=cnf) as solver:
        previous, base = None, None
        for count, (key, k, facts, witness) in enumerate(applications):
            if key != previous:
                base = quotient_literals(key, n)
                previous = key
            seed = base + [th.lit(p, v) for p, v in facts.items()]
            if not solver.solve(assumptions=seed):
                raise ValueError("inconsistent marked quotient", witness, solver.get_core())
            row = solver.get_model()[:n]
            flag = 2 * n + 1 + count % 1024
            solver.add_clause([-flag] + [-i for i in row])
            if solver.solve(assumptions=seed + [flag]):
                skipped += 1
            else:
                z = sum(1 << i for i, literal in enumerate(row) if literal > 0)
                if z not in out:
                    r = decode_profile(z, th.all_props)
                    if not r["artinian"] or r["t0"] or chains.required_condition(r) != k.condition:
                        raise ValueError("unexpected determined model", witness)
                    out[z] = guard(k), witness
                elif out[z][0] != guard(k):
                    raise ValueError("conflicting conditions", witness, out[z])
            solver.add_clause([-flag])
            if count % 1024 == 1023:
                solver.delete()
                solver.new(name="g4", bootstrap_with=cnf)
    if skipped:
        print(f"Skipped {skipped:,} applications with undetermined signs")
    return out


def marked(c, th, decisions):
    """Return {profile int: (exact guard, construction expression)}."""
    page = c.theorems[MARKED]
    if (page.kind != "general" or page.status != "lean" or page.axioms
            or page.lean != "TopologyByExample.MarkedFibres.realize"):
        raise ValueError("unexpected theorem linkage", MARKED)
    return solve_quotients(c, th, seeds(th, decisions))
