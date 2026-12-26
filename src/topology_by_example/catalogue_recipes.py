"""Use existentially specified spaces as arguments of checked study constructions."""

from dataclasses import replace
import functools
from pathlib import Path
import re

from .content import Space, SpaceCondition, Value, _OverlayRowCache, evaluate, expr_str, parse_expr

_SOLUTION_ID_RE = re.compile(r"solution\((tbe-op-[0-9]{4,})\)")
_WS_RE = re.compile(r"\s+")


@functools.lru_cache(maxsize=4096)
def solution_id(recipe: str) -> str | None:
    """Return the ID only when the entire recipe is a single existence proof."""
    match = _SOLUTION_ID_RE.fullmatch(recipe)
    if match:
        return match[1].upper()
    if recipe.startswith("solution("):
        raise ValueError(f"invalid solution recipe: {recipe}")
    return None


@functools.lru_cache(maxsize=8192)
def solution_ids(recipe: str) -> tuple[str, ...]:
    """Collect the distinct proof leaves, checking their syntax before use."""
    if "solution" not in recipe:
        return ()
    try:
        expr = parse_expr(recipe)
    except (ValueError, IndexError) as exc:
        raise ValueError(f"invalid solution recipe: {recipe}") from exc
    if expr_str(expr).replace(" ", "") != _WS_RE.sub("", recipe):
        raise ValueError(f"invalid solution recipe: {recipe}")

    def leaves(e):
        if isinstance(e, str):
            return
        if e[0] == "solution":
            yield solution_id(expr_str(e))
        else:
            for arg in e[1]:
                yield from leaves(arg)

    return tuple(dict.fromkeys(leaves(expr)))


def _key(pid):
    return "existential-" + pid.lower()


def substitute(content, recipe):
    """Use a separate name per proof. Ordinary leaves must exist in the original content."""
    def visit(e):
        if isinstance(e, str):
            if e not in content.spaces:
                raise ValueError(f"unknown space: {e}")
            return e
        op, args = e
        if op == "solution":
            return _key(solution_id(expr_str(e)))
        return op, tuple(visit(a) for a in args)

    return expr_str(visit(parse_expr(recipe)))


def with_carriers(content, catalogue, problem_ids, *, key_for=_key):
    """Instantiate one abstract carrier for each proved single-space existence statement.

    Keep the original content and its caches untouched. Only the conjuncts of the
    statement are given as facts. The source study's ambient class and unrelated
    solutions supply no extra signs.
    """
    from .reconstruction import _solution

    spaces = {}
    for pid in problem_ids:
        key = key_for(pid)
        if key in content.spaces:
            raise ValueError(f"catalogue witness name collision: {key}")
        facts, _ = _solution(content, pid, catalogue)
        space = Space(key, pid, (), {}, None, (), (), None, "", Path(pid))
        for prop, sign in facts:
            value = "true" if sign else "false"
            if prop in space.values and space.values[prop].value != value:
                raise ValueError(f"contradictory solution: {pid}")
            space.values[prop] = Value(key, prop, value, (), "lean", None, None, (), "", space.path)
        spaces[key] = space

    # Use only the condition implications checked by the original-claim verifier.
    # Evaluate before adding the conditions so the argument cannot be circular.
    initial = replace(content, spaces={**content.spaces, **spaces})
    # Theorems, properties, operators, conditions, axioms, and characterisation spaces are
    # identical. Only share the compiled TheoryTable when `induced` is already installed on it
    # (so `set_induced` is never called on a table whose groundings live in `content`).
    key = ("table", len(content.theorems), len(content.properties))
    shared_entry = content._combine_cache.get(key)
    if (content._induced is not None and shared_entry is not None
            and shared_entry[2] is content._induced):
        initial._induced = content._induced
        initial._combine_cache[key] = shared_entry
        if "groundings" in content._combine_cache:
            initial._combine_cache["groundings"] = dict(content._combine_cache["groundings"])
    if content._rows:
        initial._rows = _OverlayRowCache(content._rows)
    any_cond_added = False
    for key_sp, space in spaces.items():
        row = evaluate(initial, key_sp)
        if row.contradictions:
            raise ValueError(f"contradictory solution: {space.name}")
        for cid, rule in content.conditions.items():
            if rule.implied_by_proof and any(
                (k := row.known(p)) is not None and k[1] == "lean" and k[0] == v
                for p, v in rule.implied_by
            ):
                space.conditions[cid] = SpaceCondition(cid, "lean")
                any_cond_added = True
    if any_cond_added:
        if isinstance(initial._rows, _OverlayRowCache):
            initial._rows.clear_local()
        else:
            initial._rows.clear()
            if content._rows:
                initial._rows = _OverlayRowCache(content._rows)
    return initial
