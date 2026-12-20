"""Build and independently replay small certificates for full projections."""

from __future__ import annotations

from functools import cache

from .content import parse_expr, space_requirements, space_row
from .finite_sums import EMPTY, HFPP, _finite_clopens, _moves_clopens, forced_rows, sum_laws
from .profile_seeds import formal_carriers, named_rows, supplement, verified_values
from .recipe_validation import validate_unconditional_recipe
from .reuse_evidence import named_facts

COMPACT_OPEN = "compact-open-homeo-group"
GROUP_AXES = {
    "finite-homeomorphism-group": "finite",
    "countable-homeomorphism-group": "countable",
    "torsion-homeomorphism-group": "torsion",
    "abelian-homeomorphism-group": "abelian",
    COMPACT_OPEN: "compactOpen",
    "finitely-many-orbits": "orbits",
}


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


def _inputs(engine, recipes):
    """Close only the referenced leaves in one solver, preserving names with identical rows
    and caching closed leaf rows across replays on the same engine."""
    def leaves(expr):
        if isinstance(expr, str):
            yield expr
        else:
            for arg in expr[1]:
                yield from leaves(arg)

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
    leaf_cache = getattr(engine, "_cube_leaf_forced", None)
    if leaf_cache is None:
        leaf_cache = {}
        engine._cube_leaf_forced = leaf_cache

    wanted: list[str] = []
    seen_wanted: set[str] = set()
    for recipe in recipes:
        expr = parse_expr(recipe)
        validate_unconditional_recipe(engine.content, expr)
        for name in leaves(expr):
            if name not in seen_wanted:
                if name not in carriers or space_requirements(engine.content, name):
                    raise ValueError(f"no unconditional formal carrier for {name}")
                seen_wanted.add(name)
                wanted.append(name)

    missing = [n for n in wanted if n not in leaf_cache]
    if missing:
        row_to_names: dict[frozenset[tuple[str, bool]], list[str]] = {}
        unique_rows: list[dict[str, bool]] = []
        unique_keys: list[frozenset[tuple[str, bool]]] = []
        for n in missing:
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
    return {name: leaf_cache[name] for name in wanted}


def _operator(engine, name):
    op = engine.content.operators[name]
    if not op.lean or op.stub or name not in engine.operators:
        raise ValueError(f"no verified transfer for {name}")


def _evaluate(engine, named, expr):
    if isinstance(expr, str):
        return named[expr], False, False
    eval_cache = getattr(engine, "_cube_eval_cache", None)
    if eval_cache is None:
        eval_cache = {}
        engine._cube_eval_cache = eval_cache
    hit = eval_cache.get(expr)
    if hit is not None:
        return hit
    op, args = expr
    _operator(engine, op)
    operands = [_evaluate(engine, named, a)[0] for a in args]
    row = engine.forced_result_literals(op, *operands, full_sat_backbone=True)
    if row is None:
        raise ValueError(f"inconsistent transfer for {expr}")
    moves = op == "product" and any(_moves_clopens(x) for x in operands)
    absorbs_double = (op == "product" and operands[0].get("discrete") is True
                      and operands[0].get("finite") is False)
    res = (row, moves, absorbs_double)
    eval_cache[expr] = res
    return res


def _group_markers(engine, axes, markers):
    """One connected starting space per assignment on the selected group axes."""
    if (not isinstance(axes, list) or not axes or len(set(axes)) != len(axes)
            or not set(axes) <= GROUP_AXES.keys()):
        raise ValueError("expected distinct homeomorphism group axes")
    if not isinstance(markers, list) or len(markers) != 1 << len(axes):
        raise ValueError("expected one marker per group assignment")
    named = _inputs(engine, markers)
    rows = {}
    for recipe in markers:
        row = _evaluate(engine, named, parse_expr(recipe))[0]
        if (row.get(EMPTY) is not False or not row.get("connected")
                or any(p not in row for p in axes)):
            raise ValueError(f"missing group marker evidence: {recipe}")
        bits = tuple(row[p] for p in axes)
        if bits in rows:
            raise ValueError(f"duplicate group assignment: {recipe}")
        rows[bits] = row
    return rows.values()


def group_laws(engine, template, properties):
    """Sum coordinates on which all the group markers are neutral."""
    axes = template["group_axes"]
    rows = _group_markers(engine, axes, template["markers"])
    return {p: b for p, b in sum_laws(engine, properties).items()
            if p not in axes and engine.content.properties[p].lean_invariant
            and all(row.get(p) == b for row in rows)}


def _replay_groups(engine, certificate):
    """Apply SumCoordinates.realise_group_profile, without doubling."""
    if set(certificate) != {"group_axes", "markers", "changes"}:
        raise ValueError("expected group axes, markers and changes")
    axes, changes = certificate["group_axes"], certificate["changes"]
    markers = _group_markers(engine, axes, certificate["markers"])
    if not isinstance(changes, dict) or set(axes).intersection(changes):
        raise ValueError("group axes must be separate from the changes")
    laws = sum_laws(engine, changes)
    if (laws.keys() != changes.keys()
            or any(not engine.content.properties[p].lean_invariant for p in changes)):
        raise ValueError("group suppliers require invariant sum coordinates")
    if any(r.get(p) != b for r in markers for p, b in laws.items()):
        raise ValueError("non-neutral group marker")
    named = _inputs(engine, changes.values())
    for change, recipe in changes.items():
        row = _evaluate(engine, named, parse_expr(recipe))[0]
        if (row.get(EMPTY) is not False or not row.get("connected")
                or not all(row.get(p) for p in axes)):
            raise ValueError(f"missing group supplier evidence: {recipe}")
        for p, neutral in laws.items():
            if row.get(p) != (neutral != (p == change)):
                raise ValueError(f"missing or incorrect sign for {p} in {recipe}")
    return laws | dict.fromkeys(axes, True)


def replay(engine, certificate):
    """Recompute all required signs from named ZFC inputs, without the search index.

    With a marker, every change has a supplier avoiding clopen copies
    of the marker. For a connected supplier the changed sign separates
    the two spaces. For a product we can also use a factor moving clopens.

    The compact-open group property is conjunctive on sums of spaces
    with finitely many clopens and copies of a single space D satisfying
    D + D ≅ D. See SumGroupAdmissible. An infinite discrete first factor
    certifies this condition on a product.
    """
    if "group_axes" in certificate:
        return _replay_groups(engine, certificate)
    return _replay_sum(engine, certificate, ())[0]


def _replay_sum(engine, certificate, extras):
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
    restricted = COMPACT_OPEN in props and COMPACT_OPEN not in laws
    if restricted:
        _operator(engine, "sum")
        laws[COMPACT_OPEN] = True
    if set(props) != laws.keys():
        raise ValueError("missing disjoint sum law")
    if marked and (HFPP not in engine.theory.var or HFPP in props or
                   any(not engine.content.properties[p].lean_invariant for p in props)):
        raise ValueError("marker needs a separate HFPP coordinate and invariant signs")
    if extras and len(preserve) != 1:
        raise ValueError("extra suppliers require exactly one preserved coordinate")
    named = _inputs(engine, [certificate[base], *certificate["changes"].values(), *extras])

    repeated = None

    def checked_row(recipe, *, marker=False):
        nonlocal repeated
        expr = parse_expr(recipe)
        row, moves, absorbs_double = _evaluate(engine, named, expr)
        if row.get(EMPTY) is not False:
            raise ValueError(f"unconfirmed nonempty input: {recipe}")
        if restricted and not _finite_clopens(row):
            if not absorbs_double or (repeated is not None and expr != repeated):
                raise ValueError(f"missing compact-open sum evidence: {recipe}")
            repeated = expr
        if marked and not (_marker(row) if marker else _usable(row, moves)):
            raise ValueError(f"missing marker evidence: {recipe}")
        return row

    for change, recipe in [(None, certificate[base]), *certificate["changes"].items()]:
        row = checked_row(recipe, marker=change is None)
        for p, neutral in laws.items():
            if row.get(p) != (neutral != (p == change)):
                raise ValueError(f"missing or incorrect sign for {p} in {recipe}")
    costs = {}
    for recipe in extras:
        row = checked_row(recipe)
        if not laws.keys() <= row.keys():
            raise ValueError(f"incomplete signs for {recipe}")
        axis = preserve[0]
        if row[axis] == laws[axis]:
            raise ValueError(f"{recipe} does not change {axis}")
        costs[recipe] = frozenset(p for p in certificate["changes"] if row[p] != laws[p])
    result = {p: laws[p] for p in certificate["changes"]}
    if marked:
        result[HFPP] = True
    return result, costs


def _upward_count(dimension, costs):
    """Count subsets containing at least one required set, splitting only on its support."""
    @cache
    def visit(n, family):
        if not family:
            return 0
        if frozenset() in family:
            return 1 << n
        p = next(iter(next(iter(family))))
        return (visit(n - 1, frozenset(s for s in family if p not in s))
                + visit(n - 1, frozenset(s - {p} for s in family)))

    return visit(dimension, frozenset(costs))


def replay_cover(engine, certificate, extras):
    """Check the part of the opposite face reached by extra summands.

    Each extra changes the preserved sign. Its other changes are compulsory,
    and the original singleton suppliers add any further changes. Taking
    multiple extras cannot reach anything beyond this union. HFPP, when
    present, remains free by the same marker argument on both faces.
    """
    if not extras or "group_axes" in certificate:
        raise ValueError("expected extra suppliers for a sum certificate")
    neutral, costs = _replay_sum(engine, certificate, extras)
    size = 1 << len(neutral)
    gain = _upward_count(len(neutral), costs.values())
    return neutral, {
        "axis": certificate["preserve"][0],
        "required_changes": {recipe: sorted(cost) for recipe, cost in costs.items()},
        "covered": size + gain,
        "uncovered": size - gain,
    }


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


def matrix(engine, laws, *, marked, expanded, preserve=None, repeat=None, groups=()):
    """Keep the first recipe per row with the requested fixed neutral signs."""
    def eligible():
        restricted = COMPACT_OPEN in laws or COMPACT_OPEN in (preserve or {})
        if repeat:
            if not restricted:
                raise ValueError("a repeated summand needs the compact-open coordinate")
            expr = parse_expr(repeat)
            row, moves, absorbs_double = _evaluate(engine, _inputs(engine, [repeat]), expr)
            if not absorbs_double:
                raise ValueError("expected a product with an infinite discrete first factor")
            yield repeat, row, moves
        for name, row, moves in suppliers(engine, expanded):
            if not restricted or _finite_clopens(row):
                yield name, row, moves

    # The zero row represents all the group markers, already checked by
    # group_laws. A singleton supplier must preserve every group sign.
    labels = {"0" * len(laws): None} if groups else {}
    for name, row, moves in eligible():
        if row.get(EMPTY) is not False or marked and not _usable(row, moves):
            continue
        if groups and (not row.get("connected") or not all(row.get(p) for p in groups)):
            continue
        if preserve and any(row.get(p) != v for p, v in preserve.items()):
            continue
        bits = "".join("?" if p not in row else "0" if row[p] == v else "1"
                       for p, v in laws.items())
        if marked:
            bits += "1" if _marker(row) else "0"
        labels.setdefault(bits, name)
    return tuple(labels), tuple(labels.values())
