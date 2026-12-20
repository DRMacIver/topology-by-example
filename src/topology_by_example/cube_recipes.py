"""Build and independently replay small certificates for full projections."""

from __future__ import annotations

from .content import parse_expr, space_requirements, space_row
from .finite_sums import EMPTY, HFPP, _moves_clopens, forced_rows, sum_laws
from .profile_seeds import formal_carriers, named_rows, supplement, verified_values
from .recipe_validation import validate_unconditional_recipe
from .reuse_evidence import named_facts


def _marker(row):
    return bool(row.get("connected") and row.get("subsingleton") is False and row.get(HFPP))


def _usable(row, moves):
    return moves or row.get("connected") or row.get("totally-disconnected")


def _named(engine):
    cached = getattr(engine, "_cube_named_rows", None)
    if cached is None:
        cached = {n: r for n, zfc, r in named_rows(engine.content) if zfc}
        engine._cube_named_rows = cached
    return cached


def _operator(engine, name):
    op = engine.content.operators[name]
    if not op.lean or op.stub or name not in engine.operators:
        raise ValueError(f"no verified transfer for {name}")


def replay(engine, certificate):
    """Recompute all required signs from named ZFC inputs, without the search index.

    With a marker, every change has a supplier avoiding clopen copies
    of the marker. For a connected supplier the changed sign separates
    the two spaces. For a product we can also use a factor moving clopens.
    """
    marked = "marker" in certificate
    base = "marker" if marked else "base"
    if set(certificate) - {"preserve"} != {base, "changes"} or not isinstance(certificate["changes"], dict):
        raise ValueError("expected a base or marker and a dictionary of changes")
    if not certificate["changes"]:
        raise ValueError("empty certificate")
    preserve = certificate.get("preserve", [])
    if not isinstance(preserve, list) or set(preserve).intersection(certificate["changes"]):
        raise ValueError("preserved properties must be separate from the changes")
    props = (*certificate["changes"], *preserve)
    laws = sum_laws(engine, props)
    if set(props) != laws.keys():
        raise ValueError("missing disjoint sum law")
    if marked and (HFPP not in engine.theory.var or HFPP in props or
                   any(not engine.content.properties[p].lean_invariant for p in props)):
        raise ValueError("marker needs a separate HFPP coordinate and invariant signs")
    # Parse all recipes up front, collect unique leaf spaces, and compute rows ONLY for the
    # referenced leaves (avoiding deriving all 2,500+ named spaces during a 25-leaf replay).
    items = [(change, recipe, parse_expr(recipe))
             for change, recipe in [(None, certificate[base]), *certificate["changes"].items()]]
    for _, _, expr in items:
        validate_unconditional_recipe(engine.content, expr)

    carriers = getattr(engine, "_cube_formal_carriers", None)
    if carriers is None:
        carriers = formal_carriers(engine.content)
        engine._cube_formal_carriers = carriers
    facts_by_space = getattr(engine, "_cube_named_facts", None)
    if facts_by_space is None:
        facts_by_space = {}
        for sid, prop, truth in named_facts(engine.content):
            facts_by_space.setdefault(sid, []).append((prop, truth))
        engine._cube_named_facts = facts_by_space

    leaves: list[str] = []
    seen_leaves: set[str] = set()

    def collect_leaves(expr):
        if isinstance(expr, str):
            if expr not in seen_leaves:
                if expr not in carriers or space_requirements(engine.content, expr):
                    raise ValueError(f"no unconditional formal carrier for {expr}")
                seen_leaves.add(expr)
                leaves.append(expr)
            return
        op, args = expr
        _operator(engine, op)
        for a in args:
            collect_leaves(a)

    for _, _, expr in items:
        collect_leaves(expr)

    # Deduplicate leaves with identical named rows so forced_rows yields once per distinct row.
    leaf_cache = getattr(engine, "_cube_leaf_forced", None)
    if leaf_cache is None:
        leaf_cache = {}
        engine._cube_leaf_forced = leaf_cache
    missing_leaves = [n for n in leaves if n not in leaf_cache]
    if missing_leaves:
        row_to_names: dict[frozenset[tuple[str, bool]], list[str]] = {}
        unique_rows: list[dict[str, bool]] = []
        unique_keys: list[frozenset[tuple[str, bool]]] = []
        for n in missing_leaves:
            r = verified_values(space_row(engine.content, n))
            for prop, truth in facts_by_space.get(n, ()):
                supplement(r, prop, truth, n)
            rk = frozenset(r.items())
            if rk not in row_to_names:
                row_to_names[rk] = [n]
                unique_rows.append(r)
                unique_keys.append(rk)
            else:
                row_to_names[rk].append(n)
        for rk, closed in zip(unique_keys, forced_rows(engine.theory, unique_rows), strict=True):
            for n in row_to_names[rk]:
                leaf_cache[n] = closed

    eval_cache = getattr(engine, "_cube_eval_cache", None)
    if eval_cache is None:
        eval_cache = {}
        engine._cube_eval_cache = eval_cache

    def evaluate(expr):
        if isinstance(expr, str):
            return leaf_cache[expr], False
        hit = eval_cache.get(expr)
        if hit is not None:
            return hit
        op, args = expr
        _operator(engine, op)
        operands = [evaluate(a)[0] for a in args]
        row = engine.forced_result_literals(op, *operands, full_sat_backbone=True)
        if row is None:
            raise ValueError(f"inconsistent transfer for {expr}")
        moves = op == "product" and any(_moves_clopens(x) for x in operands)
        res = (row, moves)
        eval_cache[expr] = res
        return res

    for change, recipe, expr in items:
        row, moves = evaluate(expr)
        if row.get(EMPTY) is not False:
            raise ValueError(f"unconfirmed nonempty input: {recipe}")
        if marked and not (_marker(row) if change is None else _usable(row, moves)):
            raise ValueError(f"missing marker evidence: {recipe}")
        for p, neutral in laws.items():
            if row.get(p) != (neutral != (p == change)):
                raise ValueError(f"missing or incorrect sign for {p} in {recipe}")
    result = {p: laws[p] for p in certificate["changes"]}
    if marked:
        result[HFPP] = True
    return result


def _close(theory, inputs):
    """Deduplicate with provenance before computing the SAT backbone."""
    names = {}
    for name, row in inputs:
        names.setdefault(frozenset(row.items()), name)
    closed = forced_rows(theory, map(dict, names))
    return {n: v for n, v in zip(names.values(), closed, strict=True) if v.get(EMPTY) is False}


def suppliers(engine, expanded):
    """Short labelled recipes. Preserve the operator order and each fixed factor."""
    original = _named(engine)
    named = _close(engine.theory, original.items())
    for name, row in named.items():
        yield name, row, False
    if not expanded:
        return

    def apply(op, inputs, partner=None):
        _operator(engine, op)
        # A named partner may share a profile with an earlier seed and
        # therefore have been removed by _close.
        right = None
        if partner:
            right = next(forced_rows(engine.theory, [original[partner]]))
            if right.get(EMPTY) is not False:
                raise ValueError(f"unconfirmed nonempty partner: {partner}")
        # Solver propagation omits level-zero literals. They are common
        # to every nonempty input with this partner.
        fixed = engine.forced_result_literals(op, {EMPTY: False}, right, full_sat_backbone=True)
        if fixed is None:
            raise ValueError(f"inconsistent operator {op}")
        for name, left in inputs.items():
            row = engine.forced_result_literals(op, left, right)
            if row is None or any(row.get(p, v) != v for p, v in fixed.items()):
                raise ValueError(f"inconsistent {op} for {name}")
            args = name if partner is None else f"{name},{partner}"
            moves = partner is not None and (_moves_clopens(left) or _moves_clopens(right))
            yield f"{op}({args})", row | fixed, moves

    for op, partner in (("open-extension", None), ("closed-extension", None),
                        ("countable-power", None), ("product", "unit-interval"),
                        ("product", "real-line"), ("product", "descending-comb")):
        batch = list(apply(op, named, partner))
        yield from batch
        if op == "countable-power" or partner == "unit-interval":
            prefix = _close(engine.theory, ((name, row) for name, row, _ in batch))
            yield from apply("open-extension", prefix)


def matrix(engine, laws, *, marked, expanded, preserve=None):
    """Keep the first recipe per row with the requested fixed neutral signs."""
    labels = {}
    for name, row, moves in suppliers(engine, expanded):
        if row.get(EMPTY) is not False or marked and not _usable(row, moves):
            continue
        if preserve and any(row.get(p) != v for p, v in preserve.items()):
            continue
        bits = "".join("?" if p not in row else "0" if row[p] == v else "1"
                       for p, v in laws.items())
        if marked:
            bits += "1" if _marker(row) else "0"
        labels.setdefault(bits, name)
    return tuple(labels), tuple(labels.values())
