"""Unconditional, checked inputs shared by profile counting and study selection."""

from __future__ import annotations

from graphlib import TopologicalSorter

from .content import STATUS_RANK, Content, Row, evaluate, parse_expr, space_requirements, space_row
from .recipe_validation import validate_unconditional_recipe
from .reuse_evidence import named_facts, named_support

_LEAN_RANK = STATUS_RANK["lean"]


def _verified_values_ro(row: Row) -> dict[str, bool]:
    if row.contradictions:
        raise ValueError(f"contradictory profile: {row.subject}")
    state = row.__dict__
    cached = state.get("_verified_values")
    if cached is not None:
        return cached
    if "derivations" not in state and "_native" in state:
        given, result, _, _ = state["_native"]
        out = result.status_values(_LEAN_RANK)
        for p, d in given.items():
            if d.status == "lean":
                out[p] = d.value
            elif p in out:
                del out[p]
    else:
        out = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
    state["_verified_values"] = out
    return out


def verified_values(row: Row) -> dict[str, bool]:
    return _verified_values_ro(row).copy()


def supplement(values, prop, truth, name):
    if values.setdefault(prop, truth) != truth:
        raise ValueError(f"signed solution contradicts {name}/{prop}")


def witness_values(c: Content, expression, row: Row, requested) -> dict[str, bool]:
    """Replay and publication use the same signed evidence for a named witness."""
    values = _verified_values_ro(row)
    if isinstance(expression, str):
        missing = [p for p in requested if p not in values]
        if missing:
            extra = named_support(c, expression, set(missing))
            if extra:
                values = values.copy()
                for _, prop, truth in extra:
                    supplement(values, prop, truth, expression)
    return values


def formal_carriers(c: Content) -> set[str]:
    """Named constructions inherit a formal carrier from their operator and arguments."""
    spaces = c.spaces
    operators = c.operators
    formal: set[str] = set()
    pending: list[tuple[str, tuple[str, ...]]] = []
    for sid, sp in spaces.items():
        if not sp.args:
            if sp.lean:
                formal.add(sid)
            else:
                op = operators.get(sp.operator)
                if op and op.lean and not op.stub:
                    formal.add(sid)
        else:
            if sp.lean:
                pending.append((sid, sp.args))
            else:
                op = operators.get(sp.operator)
                if op and op.lean and not op.stub:
                    pending.append((sid, sp.args))
    while pending:
        next_pending: list[tuple[str, tuple[str, ...]]] = []
        progressed = False
        for sid, args in pending:
            if formal.issuperset(args):
                formal.add(sid)
                progressed = True
            else:
                next_pending.append((sid, args))
        if not progressed:
            break
        pending = next_pending
    return formal


def named_rows(c: Content):
    """Named inputs with independently checked answers to named-space questions."""
    from .content import prefetch_space_rows

    by_space = {}
    for sid, prop, truth in named_facts(c):
        by_space.setdefault(sid, []).append((prop, truth))
    carriers = sorted(formal_carriers(c))
    prefetch_space_rows(c, carriers)
    for sid in carriers:
        values = verified_values(space_row(c, sid))
        for prop, truth in by_space.get(sid, ()):
            supplement(values, prop, truth, sid)
        yield sid, not space_requirements(c, sid), values


def compound_rows(c: Content):
    """Replay each distinct unconditional compound recipe on the whole alphabet.

    Standalone solutions are not compounds. For nested solutions, use only
    the proved facts about their carriers, just as in sparse study replay.
    The evaluator assumes the requirements of its leaves, so validate first.
    """
    from .catalogue_recipes import solution_ids, substitute, with_carriers
    from .sparse_studies import load_witnesses_config, solution_id

    recipes = {}
    for study in c.slices.values():
        sparse = study.sparse
        if not sparse or not sparse.witnesses_path:
            continue
        config = sparse.manifest or load_witnesses_config(sparse.witnesses_path, study.properties)
        for witness in config["witnesses"]:
            recipe = witness["recipe"]
            if recipe in recipes or solution_id(recipe) or recipe in c.spaces:
                continue
            recipes[recipe] = solution_ids(recipe)

    ids = {pid for leaves in recipes.values() for pid in leaves}
    carriers = c
    if ids:
        from .reconstruction import catalogue_rows
        carriers = with_carriers(c, catalogue_rows(c), sorted(ids))
    for recipe, leaves in recipes.items():
        content = carriers if leaves else c
        expr = parse_expr(substitute(c, recipe) if leaves else recipe)
        validate_unconditional_recipe(content, expr)
        yield recipe, verified_values(evaluate(content, expr))


def additional_witnesses(c: Content, studies):
    """Offer one deterministic example per missing word, preferring named spaces."""
    pending = {s.id: {} for s in studies}
    for pool in (((name, row) for name, zfc, row in named_rows(c) if zfc), compound_rows(c)):
        for name, row in pool:
            for study in studies:
                if not all(row.get(p) for p in study.ambient) or not row.keys() >= set(study.properties):
                    continue
                pattern = "".join("1" if row[p] else "0" for p in study.properties)
                choices = pending[study.id]
                old = choices.get(pattern)
                if old is None or (name in c.spaces) == (old in c.spaces) and (len(name), name) < (len(old), old):
                    choices[pattern] = name
    for study in studies:
        selected = {w["pattern"] for w in study.sparse.manifest["witnesses"]}
        pending[study.id] = {p: r for p, r in sorted(pending[study.id].items()) if p not in selected}
    return pending
