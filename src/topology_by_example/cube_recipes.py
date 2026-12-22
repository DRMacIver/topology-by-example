"""Build and independently replay small certificates for full projections."""

from __future__ import annotations

from functools import cache, cached_property
from typing import Any

from .content import established_conditions, parse_expr, prefetch_space_rows, space_requirements, space_row
from .finite_sums import (
    EMPTY, EULER, FG, GROUP_SIZES, GROUPS, HFPP, _finite_clopens, _moves_clopens, forced_rows,
    sum_laws,
)
from .profile_dag import SIDE_CONDITION_LITERAL
from .profile_seeds import formal_carriers, named_rows, supplement, verified_values
from .recipe_validation import validate_unconditional_recipe
from .reuse_evidence import named_facts

COMPACT_OPEN = "compact-open-homeo-group"
# ProjectionGroups and ProjectionGroupSizes give conjunction on finite-clopen
# summands. Only the compact-open law admits the extra repeated summand.
CLOPEN_AXES = GROUPS + GROUP_SIZES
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


def _rational_certificate(engine, name):
    # PrivateExtension.finiteRational transfers the side condition through
    # projection. Ordinary property rows need not imply it in either space.
    if name.startswith("private-extension("):
        name = parse_expr(name)
        while isinstance(name, tuple):
            op, args = name
            if op != "private-extension" or len(args) != 1:
                return False
            name = args[0]
    space = engine.content.spaces.get(name)
    proof = space and space.conditions.get("finite-rational-homology")
    return proof is not None and proof.status == "lean"


def _finite_rational(engine, name, row):
    return (row.get(FG) or row.get(EULER) or row.get("rationally-acyclic")
            or _rational_certificate(engine, name))


def _correction_row(engine, *, signed=False):
    if signed:
        # IndependentProjection.aspherical_corrections gives these hypotheses
        # simultaneously on both connected corrections of characteristics ±1.
        hypotheses = {"compact": True, "cw-complex": True, "path-connected": True,
                      "torsion-free-homology": True, "subsingleton": False,
                      "finitely-many-orbits": True, EULER: False, "aspherical": True,
                      "trivial-first-homology": True, "abelian-fundamental-group": False}
        return next(forced_rows(engine.theory, [hypotheses]))
    # The corrections in MarkedEuler are iterated suspensions of finite sets.
    # Finiteness of the orbit set follows at every suspension, independently
    # of the other CW hypotheses (ProjectionNegative). All three Euler
    # characteristics avoid 0, 1 and the marker's own characteristic.
    hypotheses = {"compact": True, "cw-complex": True, "simply-connected": True,
                  "torsion-free-homology": True, "subsingleton": False,
                  "finitely-many-orbits": True, EULER: False, "rationally-acyclic": False}
    return next(forced_rows(engine.theory, [hypotheses]))


def correction_laws(engine, laws, *, signed=False):
    """Signs forced on both corrections in the chosen marked sum theorem."""
    row = _correction_row(engine, signed=signed)
    return {p: b for p, b in laws.items() if row.get(p) == b}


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
        if len(missing) >= 4:
            prefetch_space_rows(engine.content, missing)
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


def _conditional_extra(engine, op, args, operands):
    """Return extra forced properties from condition-guarded transfers (or empty dict)."""
    rules = getattr(engine, "_cube_conditional", None)
    if rules is None:
        rules = engine._cube_conditional = {}
    compiled = rules.get(op)
    if compiled is None:
        compiled = []
        for t in engine.content.transfers(op):
            if t.status != "lean" or not any(c not in SIDE_CONDITION_LITERAL for _, c in t.conditions):
                continue
            conds = []
            for role, c in t.conditions:
                if c in SIDE_CONDITION_LITERAL:
                    p, v = SIDE_CONDITION_LITERAL[c]
                    conds.append((True, role, p, v))
                else:
                    conds.append((False, role, c, None))
            clauses = []
            for clause in t.clauses:
                outputs = [(p, v) for role, p, v in clause if role == "result"]
                if len(outputs) == 1:
                    premises = tuple((role, p, not v) for role, p, v in clause if role != "result")
                    clauses.append((outputs[0][0], outputs[0][1], premises))
            if clauses:
                compiled.append((t.id, tuple(conds), tuple(clauses)))
        rules[op] = tuple(compiled)
    if not compiled:
        return {}
    est_cache = getattr(engine, "_cube_established_conds", None)
    if est_cache is None:
        est_cache = engine._cube_established_conds = {}
    subjects = {}
    for i, name in enumerate(args, 1):
        if isinstance(name, str):
            hit = est_cache.get(name)
            if hit is None:
                hit = est_cache[name] = established_conditions(engine.content, name)
            subjects[f"arg{i}"] = hit
    known = {f"arg{i}": r for i, r in enumerate(operands, 1)}

    extra = {}
    for tid, conds, clauses in compiled:
        ok = True
        for is_lit, role, key, val in conds:
            if is_lit:
                kr = known.get(role)
                if kr is None or kr.get(key) != val:
                    ok = False
                    break
            else:
                sr = subjects.get(role)
                if sr is None or sr.get(key) != "lean":
                    ok = False
                    break
        if not ok:
            continue
        for out_p, out_v, premises in clauses:
            matched = True
            for role, p, want in premises:
                if known[role].get(p) != want:
                    matched = False
                    break
            if matched:
                supplement(extra, out_p, out_v, tid)
    return extra


def _conditional_result(engine, op, args, operands, row):
    """Apply extra transfers guarded by verified conditions on named inputs.

    The operator SAT instance only sees the property bits. For example the
    sizes of the inseparability classes are evidence about a specific space,
    and must not be inferred for another input with the same profile.
    """
    extra = _conditional_extra(engine, op, args, operands)
    if not extra:
        return row
    combined = row.copy()
    for p, v in extra.items():
        supplement(combined, p, v, op)
    return next(forced_rows(engine.theory, [combined]))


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
    row = _conditional_result(engine, op, args, operands, row)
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
    parsed = [parse_expr(recipe) for recipe in markers]
    _prefetch_expressions(engine, named, parsed)
    rows = {}
    for recipe, expr in zip(markers, parsed, strict=True):
        row = _evaluate(engine, named, expr)[0]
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
    parsed_changes = [(change, recipe, parse_expr(recipe)) for change, recipe in changes.items()]
    _prefetch_expressions(engine, named, [expr for _, _, expr in parsed_changes])
    for change, recipe, expr in parsed_changes:
        row = _evaluate(engine, named, expr)[0]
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

    The orbit and group size laws require finitely many clopens on every
    input. The compact-open group property is conjunctive on sums of spaces
    with finitely many clopens and copies of a single space D satisfying
    D + D ≅ D. See SumGroupAdmissible. An infinite discrete first factor
    certifies this condition on a product.
    """
    if "group_axes" in certificate:
        return _replay_groups(engine, certificate)
    return _replay_sum(engine, certificate, ())[0]


class _Evidence:
    """Facts independent of the chosen axes, scoped to one replay batch."""

    def __init__(self, engine):
        self.engine = engine
        self.laws = {}
        self.inputs = {}

    @cached_property
    def correction(self):
        return _correction_row(self.engine)

    @cached_property
    def signed_correction(self):
        return _correction_row(self.engine, signed=True)

    def sum_laws(self, props):
        missing = set(props) - self.laws.keys()
        if missing:
            self.laws.update(sum_laws(self.engine, sorted(missing)))
        # Restricted group laws are local to each certificate.
        return {p: self.laws[p] for p in props if p in self.laws}

    def prepare(self, recipes):
        missing = list(dict.fromkeys(r for r in recipes if r not in self.inputs))
        if missing:
            named = _inputs(self.engine, missing)
            parsed = [parse_expr(recipe) for recipe in missing]
            _prefetch_expressions(self.engine, named, parsed)
            for recipe, expr in zip(missing, parsed, strict=True):
                self.inputs[recipe] = expr, _evaluate(self.engine, named, expr)


def replay_many(engine, certificates):
    """Replay a batch against one theory, evaluating each sum input once.

    Share the facts about spaces and the unconditional sum laws. Recheck
    all required signs, marker requirements and repeated-factor restrictions
    for every certificate.
    """
    evidence = _Evidence(engine)
    for certificate in certificates:
        if "group_axes" in certificate:
            yield _replay_groups(engine, certificate)
        else:
            yield _replay_sum(engine, certificate, (), evidence)[0]


def _replay_sum(engine, certificate, extras, evidence=None):
    marked = "marker" in certificate
    base = "marker" if marked else "base"
    euler = "euler" in certificate
    signed = certificate.get("euler") == "signed"
    if euler and (not marked or (not signed and certificate["euler"] is not True)
                  or EULER not in engine.theory.var):
        raise ValueError("Euler correction requires a marker and the Euler coordinate")
    if (set(certificate) - {"preserve", "euler"} != {base, "changes"}
            or not isinstance(certificate["changes"], dict)):
        raise ValueError("expected a base or marker and a dictionary of changes")
    if not certificate["changes"]:
        raise ValueError("empty certificate")
    preserve = certificate.get("preserve", [])
    if not isinstance(preserve, list) or set(preserve).intersection(certificate["changes"]):
        raise ValueError("preserved properties must be separate from the changes")
    props = (*certificate["changes"], *preserve)
    if evidence is None:
        evidence = _Evidence(engine)
    laws = evidence.sum_laws(props)
    restricted = set(props).intersection(CLOPEN_AXES) - laws.keys()
    if restricted:
        _operator(engine, "sum")
        laws.update(dict.fromkeys(restricted, True))
    if set(props) != laws.keys():
        raise ValueError("missing disjoint sum law")
    if euler:
        correction = evidence.signed_correction if signed else evidence.correction
        if EULER in props or any(correction.get(p) != v for p, v in laws.items()):
            raise ValueError("Euler corrections must be neutral on every sum coordinate")
    if marked and (HFPP not in engine.theory.var or HFPP in props or
                   any(not engine.content.properties[p].lean_invariant for p in props)):
        raise ValueError("marker needs a separate HFPP coordinate and invariant signs")
    if extras and (not preserve or len(set(preserve)) != len(preserve)):
        raise ValueError("extra suppliers require distinct preserved coordinates")
    evidence.prepare([certificate[base], *certificate["changes"].values(), *extras])

    repeated = None

    def checked_row(recipe, *, marker=False):
        nonlocal repeated
        expr, (row, moves, absorbs_double) = evidence.inputs[recipe]
        if row.get(EMPTY) is not False:
            raise ValueError(f"unconfirmed nonempty input: {recipe}")
        if restricted and not _finite_clopens(row):
            if restricted != {COMPACT_OPEN}:
                raise ValueError(f"missing finite clopen evidence: {recipe}")
            if not absorbs_double or (repeated is not None and expr != repeated):
                raise ValueError(f"missing compact-open sum evidence: {recipe}")
            repeated = expr
        if euler and not _finite_rational(engine, recipe, row):
            raise ValueError(f"missing finite rational homology: {recipe}")
        if marker and signed and not row.get(EULER):
            raise ValueError("signed corrections require an Euler-zero marker")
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
        flips = [p for p in preserve if row.get(p) != laws[p]]
        if len(flips) != 1 or flips[0] not in row:
            raise ValueError(f"{recipe} must switch one preserved coordinate and preserve the rest")
        # An unknown sign is safe only on the changed side. Include the
        # ordinary supplier as well, so it forces that sign on the sum.
        needed = frozenset(p for p in certificate["changes"] if row.get(p) != laws[p])
        costs[recipe] = flips[0], needed
    result = {p: laws[p] for p in certificate["changes"]}
    if marked:
        result[HFPP] = True
    if euler:
        result[EULER] = True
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


def _face_counts(dimension, suppliers):
    """For each set of flipped axes, count the union of ways to supply it.

    We need one supplier per flip. A choice contributes on every row
    containing the union of its required changes. The empty face is the
    entire original cube. Different faces have disjoint projections.
    """
    faces = {(): {frozenset()}}
    for axis, costs in suppliers.items():
        if not costs:
            continue
        faces.update({
            (*flips, axis): {a | b for a in choices for b in costs}
            for flips, choices in faces.items()
        })
    return {flips: _upward_count(dimension, costs) for flips, costs in faces.items()}


def replay_cover(engine, certificate, extras):
    """Count a union over one or more preserved axes.

    Each extra reverses one preserved sign and is neutral on the others.
    Whenever it lacks evidence of neutrality on a free sum axis, also
    include the ordinary singleton supplier for that change. The marker
    and Euler switches, when present, remain free on every face.
    """
    if not extras or "group_axes" in certificate:
        raise ValueError("expected extra suppliers for a sum certificate")
    neutral, costs = _replay_sum(engine, certificate, extras)
    axes = certificate["preserve"]
    suppliers = {p: set() for p in axes}
    for axis, cost in costs.values():
        suppliers[axis].add(cost)
    faces = _face_counts(len(neutral), suppliers)
    covered = sum(faces.values())
    report = {
        "required_changes": {r: sorted(cost) for r, (_, cost) in costs.items()},
        "covered": covered,
        "uncovered": (1 << (len(neutral) + len(axes))) - covered,
    }
    if len(axes) == 1:
        report["axis"] = axes[0]
    else:
        report["axes"] = axes
        report["switches"] = {r: p for r, (p, _) in costs.items()}
        report["faces"] = [{"flipped": list(k), "covered": n} for k, n in faces.items()]
    return neutral, report


def _close(theory, inputs):
    """Deduplicate with provenance before computing the SAT backbone."""
    names = {}
    for name, row in inputs:
        names.setdefault(frozenset(row.items()), name)
    closed = forced_rows(theory, map(dict, names))
    return {n: v for n, v in zip(names.values(), closed, strict=True) if v.get(EMPTY) is False}


def _prefetch_expressions(engine, named, parsed) -> None:
    """Pre-evaluate nested expressions layer-by-layer (bottom-up) so independent SAT backbone
    calls of the same operator run in parallel across threads in Rust."""
    if not hasattr(engine, "prefetch_result_backbones"):
        return
    eval_cache = getattr(engine, "_cube_eval_cache", None)
    if eval_cache is None:
        eval_cache = {}
        engine._cube_eval_cache = eval_cache
    by_depth: dict[int, list] = {}
    seen_expr: set = set()

    def collect(e) -> int:
        if isinstance(e, str):
            return 0
        if e in eval_cache:
            return 0
        d = 1 + max((collect(a) for a in e[1]), default=0)
        if e not in seen_expr:
            seen_expr.add(e)
            by_depth.setdefault(d, []).append(e)
        return d

    for e in parsed:
        collect(e)
    for depth in sorted(by_depth):
        layer = by_depth[depth]
        grouped_exprs: dict[str, list[tuple[Any, list[dict]]]] = {}
        for e in layer:
            op, args = e
            _operator(engine, op)
            ops_args = [
                named[a] if isinstance(a, str) else eval_cache[a][0]
                for a in args
            ]
            grouped_exprs.setdefault(op, []).append((e, ops_args))
        # Batch SAT backbones per operator and collect raw rows directly without re-running
        # arg_literals/forced_result_literals a second and third time.
        raw_rows: dict[Any, tuple[list[dict], dict[str, bool] | None]] = {}
        for op, items in grouped_exprs.items():
            pairs = [(oa[0], oa[1] if len(oa) > 1 else None) for _, oa in items]
            batch_rows = engine.prefetch_result_backbones(op, pairs) if len(pairs) >= 4 else None
            if batch_rows is not None:
                for (e, oa), row in zip(items, batch_rows, strict=True):
                    raw_rows[e] = (oa, row)
            else:
                for e, oa in items:
                    raw_rows[e] = (oa, engine.forced_result_literals(op, *oa, full_sat_backbone=True))
        # Batch conditional-result forced_rows closures across this depth layer, and populate
        # eval_cache[e] directly in one pass.
        cond_exprs: list[tuple[Any, str, list[dict], dict[str, bool]]] = []
        for e in layer:
            op, args = e
            ops_args, row = raw_rows[e]
            if row is None:
                _evaluate(engine, named, e)  # (raises, and says which expression)
            extra = _conditional_extra(engine, op, args, ops_args)
            if extra:
                combined = row.copy()
                for p, v in extra.items():
                    supplement(combined, p, v, op)
                cond_exprs.append((e, op, ops_args, combined))
            else:
                moves = op == "product" and any(_moves_clopens(x) for x in ops_args)
                absorbs_double = (op == "product" and ops_args[0].get("discrete") is True
                                  and ops_args[0].get("finite") is False)
                eval_cache[e] = (row, moves, absorbs_double)
        if cond_exprs:
            # Deduplicate identical combined dicts while mapping every expression back to its closure.
            var = engine.theory.var
            unique_keys: list[frozenset[int]] = []
            unique_rows: list[dict[str, bool]] = []
            key_to_idx: dict[frozenset[int], int] = {}
            expr_key_idx: list[int] = []
            for _e, _op, _oa, combined in cond_exprs:
                k = frozenset(var[p] if v else -var[p] for p, v in combined.items())
                idx = key_to_idx.get(k)
                if idx is None:
                    idx = len(unique_rows)
                    key_to_idx[k] = idx
                    unique_keys.append(k)
                    unique_rows.append(combined)
                expr_key_idx.append(idx)
            closed_list = list(forced_rows(engine.theory, unique_rows))
            for (e, op, ops_args, _combined), idx in zip(cond_exprs, expr_key_idx, strict=True):
                row = closed_list[idx]
                moves = op == "product" and any(_moves_clopens(x) for x in ops_args)
                absorbs_double = (op == "product" and ops_args[0].get("discrete") is True
                                  and ops_args[0].get("finite") is False)
                eval_cache[e] = (row, moves, absorbs_double)


def additional_suppliers(engine, recipes):
    """Replay selected nested expressions before admitting their signs to the index."""
    if recipes:
        named = _inputs(engine, recipes)
        parsed = [parse_expr(name) for name in recipes]
        _prefetch_expressions(engine, named, parsed)
        for name, expr in zip(recipes, parsed, strict=True):
            row, moves, _ = _evaluate(engine, named, expr)
            if row.get(EMPTY) is not False:
                raise ValueError(f"unconfirmed nonempty supplier: {name}")
            yield name, row, moves


def _euler_rows(engine, certificate, *, signed=False):
    """Recover a ternary matrix of marked sums with both independent switches.

    The same marker works at every leaf, including the all-neutral one.
    Each necessary summand supplies at least one change on a retained
    invariant, so the usual marker avoidance argument applies even when
    different leaves observe different coordinates.
    """
    if set(certificate) != {"marker", "axes", "suppliers"}:
        raise ValueError("expected a marker, axes and suppliers")
    _operator(engine, "sum")
    axes = certificate["axes"]
    if (not axes or len(set(axes)) != len(axes) or {EULER, HFPP}.intersection(axes)
            or not {EULER, HFPP} <= engine.theory.var.keys()
            or any(p not in engine.theory.var or not engine.content.properties[p].lean_invariant
                   for p in axes)):
        raise ValueError("expected distinct invariant axes separate from both switches")
    laws = sum_laws(engine, axes)
    laws.update(dict.fromkeys(set(axes).intersection(CLOPEN_AXES) - laws.keys(), True))
    if correction_laws(engine, laws, signed=signed).keys() != set(axes):
        raise ValueError("need sum laws with neutral Euler corrections")
    names = [certificate["marker"], *certificate["suppliers"]]
    rows, labels = matrix(engine, {p: laws[p] for p in axes}, marked=True, expanded=True,
                          euler=True, signed=signed, sources=additional_suppliers(engine, names))
    if not rows or labels[0] != names[0] or rows[0] != "0" * len(axes) + "1":
        raise ValueError("expected a neutral marker with finite rational homology")
    return {r[:-1] for r in rows}, len(rows)


def replay_euler_matrix(engine, certificate):
    """Compress the verified rows after removing the marker eligibility bit."""
    from .finite_sums import _compact

    rows, inputs = _euler_rows(engine, certificate)
    return _compact(rows), inputs


def replay_euler_split(engine, family, cube, factors=()):
    """Extend a family with the suppliers and marker of a cube adding one axis.

    On the neutral side every summand must preserve the extra coordinate.
    On the changed side a singleton change supplies it unconditionally. Other
    summands may have either sign or an unknown there. Drop the coordinate
    only after separating the two sides, so adaptive counting cannot forget
    the distinction between their leaves.
    """
    from .finite_sums import _compact

    if set(cube) != {"marker", "changes", "euler"}:
        raise ValueError("expected a marked Euler cube")
    replay(engine, cube)
    additions = cube["changes"].keys() - set(family["axes"])
    if len(additions) != 1:
        raise ValueError("expected one new sum coordinate")
    axis, = additions
    names = [*cube["changes"].values(), family["marker"], *family["suppliers"]]
    names.extend(f"product({s},{f})" for s in family["suppliers"] for f in factors)
    axes = [*family["axes"], axis]
    rows, inputs = _euler_rows(engine, {"marker": cube["marker"], "axes": axes,
                                       "suppliers": list(dict.fromkeys(names))},
                               signed=cube["euler"] == "signed")
    if "0" * (len(axes) - 1) + "1" not in rows:
        raise ValueError(f"no singleton change of {axis} on the whole family")
    neutral = _compact({r[:-1] for r in rows if r[-1] == "0"})
    changed = _compact({r[:-1] for r in rows})
    return axis, (neutral, changed), inputs


def suppliers(engine, expanded, *, exact=False, extra=()):
    """Short labelled recipes. Optionally compute the full backbone at every step."""
    original = _named(engine)
    # When identical property rows collapse, retain the stronger Euler evidence.
    named = _close(engine.theory, sorted(original.items(),
                   key=lambda item: not _rational_certificate(engine, item[0])))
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
            right = dict(sorted(next(forced_rows(engine.theory, [original[partner]])).items()))
            if right.get(EMPTY) is not False:
                raise ValueError(f"unconfirmed nonempty partner: {partner}")
        # Solver propagation omits level-zero literals. They are common
        # to every nonempty input with this partner.
        fixed = engine.forced_result_literals(op, {EMPTY: False}, right, full_sat_backbone=True)
        if fixed is None:
            raise ValueError(f"inconsistent operator {op}")
        if exact and len(inputs) >= 4 and hasattr(engine, "prefetch_result_backbones"):
            engine.prefetch_result_backbones(op, [(left, right) for left in inputs.values()])
        for name, left in inputs.items():
            row = engine.forced_result_literals(op, left, right, full_sat_backbone=exact)
            if row is None or any(row.get(p, v) != v for p, v in fixed.items()):
                raise ValueError(f"inconsistent {op} for {name}")
            args = name if partner is None else f"{name},{partner}"
            moves = op == "product" and (_moves_clopens(left) or _moves_clopens(right))
            yield f"{op}({args})", row | fixed, moves

    for op, partner in (("open-extension", None), ("closed-extension", None),
                        ("countable-power", None), ("product", "unit-interval"),
                        ("product", "real-line"), ("product", "descending-comb")):
        batch = list(apply(op, named, partner))
        yield from batch
        if op == "countable-power" or partner == "unit-interval":
            prefix = _close(engine.theory, ((name, row) for name, row, _ in batch))
            yield from apply("open-extension", prefix)
    for op, partner in extra:
        yield from apply(op, named, partner)


def relaxed_matrices(engine):
    """Upper bounds only. Give each marker construction every neutral marker for free.

    In the ordinary matrix allow the compact-open column even without
    checking the clopen restrictions, and allow every supplier regardless
    of marker compatibility. HFPP can contribute at most one more axis.
    In the group matrix, selecting any group column requires its positive
    sign on all the connected suppliers. Artificial singleton rows let the
    marker change each group sign independently. No marker from either
    relaxation is evidence for the actual existence of a space.
    """
    laws = sum_laws(engine, sorted(engine.content.counted_properties))
    if HFPP in laws or laws.keys() & GROUP_AXES.keys():
        raise ValueError("review marker bounds after changes to the sum laws")
    width = len(laws)
    ordinary = {"0" * (width + 1)}
    groups = {"0" * (width + len(GROUP_AXES))}
    for i in range(len(GROUP_AXES)):
        groups.add("0" * (width + i) + "1" + "0" * (len(GROUP_AXES) - i - 1))

    def record(row):
        if row.get(EMPTY) is not False:
            return
        bits = "".join("?" if p not in row else "0" if row[p] == v else "1"
                       for p, v in laws.items())
        ordinary.add(bits + ("?" if COMPACT_OPEN not in row else "0" if row[COMPACT_OPEN] else "1"))
        if row.get("connected"):
            groups.add(bits + "".join("0" if row.get(p) else "?" for p in GROUP_AXES))

    for _, row, _ in suppliers(engine, expanded=True, exact=True):
        record(row)
    repeat = "product(discrete-naturals,real-line)"
    record(_evaluate(engine, _inputs(engine, [repeat]), parse_expr(repeat))[0])
    return {
        "ordinary": ((*laws, COMPACT_OPEN), sorted(ordinary)),
        "groups": ((*laws, *GROUP_AXES), sorted(groups)),
    }


def matrix(engine, laws, *, marked, expanded, preserve=None, repeat=None, groups=(), sources=None,
           euler=False, signed=False):
    """Keep the first recipe per row with the requested fixed neutral signs."""
    if euler and (not marked or groups):
        raise ValueError("Euler correction needs the fixed point marker construction")
    if signed and not euler:
        raise ValueError("signed corrections need the Euler switch")

    def eligible():
        restricted = set(CLOPEN_AXES).intersection(laws.keys() | (preserve or {}).keys())
        if repeat:
            if restricted != {COMPACT_OPEN}:
                raise ValueError("a repeated summand needs the compact-open coordinate alone "
                                 "among restricted group laws")
            expr = parse_expr(repeat)
            row, moves, absorbs_double = _evaluate(engine, _inputs(engine, [repeat]), expr)
            if not absorbs_double:
                raise ValueError("expected a product with an infinite discrete first factor")
            yield repeat, row, moves
        for name, row, moves in (suppliers(engine, expanded) if sources is None else sources):
            if not restricted or _finite_clopens(row):
                yield name, row, moves

    # The zero row represents all the group markers, already checked by
    # group_laws. A singleton supplier must preserve every group sign.
    labels = {"0" * len(laws): None} if groups else {}
    law_items = tuple(laws.items())
    preserve_items = tuple(preserve.items()) if preserve else ()
    for name, row, moves in eligible():
        if row.get(EMPTY) is not False or marked and not _usable(row, moves):
            continue
        if euler and not _finite_rational(engine, name, row):
            continue
        if groups and (not row.get("connected") or not all(row.get(p) for p in groups)):
            continue
        if preserve_items and any(row.get(p) != v for p, v in preserve_items):
            continue
        row_get = row.get
        bits = "".join(
            "?" if (rv := row_get(p)) is None else ("0" if rv == v else "1")
            for p, v in law_items
        )
        if marked:
            eligible_marker = _marker(row) and (not signed or row.get(EULER))
            bits += "1" if eligible_marker else "0"
        labels.setdefault(bits, name)
    return tuple(labels), tuple(labels.values())
