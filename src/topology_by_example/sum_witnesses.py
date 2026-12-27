"""Bounded recipes for finite-sum witnesses, including a separate conditional pool."""

from __future__ import annotations

from dataclasses import replace
from itertools import chain

from pysat.solvers import Solver

from .content import axiom_closure, consistency_covered, space_requirements, space_row
from .finite_sums import EMPTY, _product_batches, _row_key, forced_rows
from .profile_clauses import irredundant_prefix
from .profile_dag import OperatorEngine
from .profile_seeds import verified_values

POWER = "countable-power"
EXTENSIONS = ("open-extension", "closed-extension")
CH_CONTEXT = ("ch", "diamond", "vidnyanszky-coanalytic-induction")
SMALL = "cardinality-at-most-c"
COUNTABLE = "countable"


def _available(engine, name, arity):
    if name not in engine.operators:
        return False
    op = engine.content.operators[name]
    return op.arity == arity and op.lean and not op.stub


def _outputs(engine, op, inputs, fixed, partner=None):
    """Apply one step, retaining only certified nonempty outputs.

    propagate() omits level-zero assignments. Recover facts common to all
    nonempty inputs by a single backbone query per unary operator. Its
    hypothesis must be checked again on *every* intermediate input.
    """
    for row in inputs:
        if row.get(EMPTY) is not False:
            continue
        result = engine.forced_result_literals(op, row, partner)
        if result is None or any(result.get(p, v) != v for p, v in fixed.items()):
            raise ValueError(f"inconsistent {op} on finite-sum inputs")
        result.update(fixed)
        if result.get(EMPTY) is False:
            yield result


def construction_batches(engine, eligible, partners, *, named=(), indiscrete=None, share=None,
                         code=None):
    """One product and power layer on the full pool, deeper recipes on named inputs.

    For the latter, apply two distinct unary operators, optionally ending
    after either extension with a product by the indiscrete pair. Retain
    prefixes and deduplicate after each step to bound the search.

    For several processes, share (k, n) has every nth product batch from the
    kth on, and share "unary" the rest. With a RowCode, the products come as one
    set of coded rows instead of batches.
    """
    if share != "unary":
        yield from _product_batches(engine, eligible, partners, share=share, code=code)
        if share is not None:
            return
    theory = replace(engine.theory, zfc_clauses=irredundant_prefix(engine.theory.zfc_clauses))
    unary = [op for op in (*EXTENSIONS, POWER) if _available(engine, op, 1)]
    if not unary:
        return
    multiply = indiscrete is not None and _available(engine, "product", 2)
    with OperatorEngine(engine.content, theory, only={*unary, "product"}) as ops:
        fixed = {}
        for op in unary:
            common = ops.forced_result_literals(op, {EMPTY: False}, full_sat_backbone=True)
            if common is None:
                raise ValueError(f"inconsistent {op} on nonempty spaces")
            fixed[op] = common
        if POWER in fixed:
            yield list(_outputs(ops, POWER, eligible, fixed[POWER])), set()
        if not named:
            return

        def close(op, rows):
            partner = indiscrete if op == "product" else None
            results = _outputs(ops, op, rows, fixed.get(op, {}), partner)
            return list(forced_rows(theory, results))

        for first in unary:
            prefix = close(first, named)
            yield prefix, set()
            if multiply:
                yield close("product", prefix), set()
            for second in unary:
                if first == second:
                    continue
                pair = close(second, prefix)
                yield pair, set()
                if multiply and second in EXTENSIONS:
                    yield close("product", pair), set()


def extension_product_batches(engine, inputs, named):
    """Use products on both sides of extensions and iterate two-pole extensions.

    Every step starts with a certified nonempty input. For a fixed second
    factor the common consequences of taking a product can depend on that
    factor, so compute them afresh for each one.
    """
    if not inputs:
        return
    factors = ("indiscrete-pair", "indiscrete-reals", "indiscrete-power-set-reals",
               "rationals", "unit-interval")
    rows = {sid: row for sid, zfc, row in named if zfc and sid in factors}
    theory = replace(engine.theory, zfc_clauses=irredundant_prefix(engine.theory.zfc_clauses))
    unary = (*EXTENSIONS, "finite-support-extension", "two-pole-extension", "uniform-cone",
             "cofinite-point", "cofinite-layer")
    with OperatorEngine(engine.content, theory, only={*unary, "product"}) as ops:
        fixed = {}

        def close(op, source, partner=None):
            if not source or not _available(engine, op, 2 if partner is not None else 1):
                return []
            key = op, _row_key(partner or {}, theory.var)
            if key not in fixed:
                common = ops.forced_result_literals(op, {EMPTY: False}, partner,
                                                    full_sat_backbone=True)
                if common is None:
                    raise ValueError(f"inconsistent {op} on nonempty spaces")
                fixed[key] = common
            return list(forced_rows(theory, _outputs(ops, op, source, fixed[key], partner)))

        opened, closed = EXTENSIONS
        # The two extensions vary compactness and the Baire property in
        # the lift-hull family. Their transfers apply to other inputs too.
        point = close("cofinite-point", inputs)
        yield point, set()
        yield close("cofinite-layer", inputs), set()
        yield close("cofinite-layer", point), set()
        poles = close("two-pole-extension", inputs)
        yield poles, set()
        yield close("two-pole-extension", poles), set()
        cone = close("uniform-cone", inputs)
        yield cone, set()
        yield close(opened, cone), set()
        supported = close(closed, close("finite-support-extension", inputs))
        yield supported, set()
        if not rows or not _available(engine, "product", 2):
            return
        extensions = [close(op, inputs) for op in EXTENSIONS]
        for sid in factors:
            if sid not in rows:
                continue
            partner = next(forced_rows(theory, [rows[sid]]))
            if partner.get(EMPTY) is not False:
                continue
            product = close("product", inputs, partner)
            yield close(opened, product), set()
            for prefix in (poles, supported, *extensions):
                yield close("product", prefix, partner), set()


def _context_theory(engine, axioms):
    """Add only implications whose full guard is available in this context."""
    c, th = engine.content, engine.theory
    if not consistency_covered(c, axioms):
        return None
    reach = axiom_closure(c, axioms)
    extra = tuple(clause for guard, group in th.conditional_clauses.items()
                  if set(guard) <= reach for clause in group)
    return replace(th, zfc_clauses=th.zfc_clauses + extra)


def guarded_rows(engine, space_rows, eligible, theory):
    """Strengthen ZFC seeds and add compatible named seeds in one certified model."""
    c = engine.content
    reach = axiom_closure(c, CH_CONTEXT)
    known = {_row_key(row, theory.var) for row in eligible}

    def additions():
        yield from eligible
        for sid, zfc, values in space_rows:
            if not zfc and not set(space_requirements(c, sid)) <= reach:
                continue
            extra = verified_values(space_row(c, sid, CH_CONTEXT))
            if any(values.get(p, v) != v for p, v in extra.items()):
                raise ValueError(f"contradictory conditional facts for {sid}")
            if not zfc or extra.keys() - values.keys():
                yield values | extra

    return [r for r in forced_rows(theory, additions()) if _row_key(r, theory.var) not in known]


def guarded_batches(engine, rows, partners, theory, *, share=None, code=None):
    """The guarded rows, with share "unary", and their constructions in the same model."""
    if share in (None, "unary"):
        yield rows, set()
    with OperatorEngine(engine.content, theory, only={"product", POWER}) as guarded:
        yield from construction_batches(guarded, rows, partners, share=share, code=code)


def disjoint_under_not_ch(engine, theory, target, keep, laws):
    """Can we add uncountable outputs of size at most c under failure of CH?

    Only the target coordinates must agree across the two contexts. Give
    hidden properties independent variables so a difference outside the
    scoring set cannot make the two pools look disjoint.
    """
    if not all(p in keep and laws[p] for p in (COUNTABLE, SMALL)):
        return False
    other = _context_theory(engine, ("~ch",))
    if other is None:
        return False
    units = [theory.lit(COUNTABLE, False), theory.lit(SMALL, True)]
    hidden = set(theory.all_props).difference(target)
    right = other.zfc_clauses
    if hidden:
        rename = {}
        for i, p in enumerate(sorted(hidden), theory.nvars + 1):
            v = theory.var[p]
            rename[v], rename[-v] = i, -i
        right = ([rename.get(lit, lit) for lit in clause] for clause in right)
    with Solver(name="g4", bootstrap_with=chain(theory.zfc_clauses, right)) as solver:
        return not solver.solve(assumptions=units)


def require_uncountable(matrix, keep, marker):
    """Restrict every supplier to size ≤ c and mandate an uncountable one."""
    small, countable = keep.index(SMALL), keep.index(COUNTABLE)
    # Keep the HFPP marker (if present) mandatory too.
    restricted = {s[:countable] + s[countable+1:] + s[countable]
                  for s in matrix if s[small] == "0"}
    return restricted, 1 + int(marker)
