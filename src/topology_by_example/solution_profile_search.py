"""Search all named profiles and their binary constructions for open existence rows."""

from __future__ import annotations

from collections import defaultdict
from functools import lru_cache
from itertools import product
from typing import Iterable

from .content import Content, Expr, evaluate, expr_str
from .frontier import Node, _Bits, _CandidateEvaluator
from .recipe_validation import ConditionalRecipe, validate_unconditional_recipe


def profile_search(content: Content, goals, *, deeper=48, near_limit=50, min_status="claimed",
                   operators: Iterable[str] = ("product", "sum", "wedge")):
    """Exhaust ordered pairs up to equality of full signed states and conditions.

    The second layer tries selected unary and binary results with every base,
    in both orientations. The selection favours single missing facts shared by
    several goals. A gap is counted only if the opposite is also unknown.
    """
    if min(deeper, near_limit) < 0:
        raise ValueError("limits must be nonnegative")
    bits = _Bits(content)
    evaluator = _CandidateEvaluator(content, (), min_status, bits)
    masks = {}
    opposites = {}
    names = {}
    for pid, literals in goals.items():
        mask = contra = 0
        for prop, sign in literals:
            lit = 1 << (2 * bits.prop[prop] + (not sign))
            mask |= lit
            contra |= 1 << (2 * bits.prop[prop] + sign)
            names[lit] = prop if sign else "~" + prop
        masks[pid] = mask
        opposites[pid] = contra
    ops = [content.operators[k] for k in sorted(set(operators))]
    if any(o.stub or o.arity not in (1, 2) for o in ops):
        raise ValueError("operators must be implemented and have arity one or two")
    states: dict[int, Expr] = {}
    matches: dict[str, Expr] = {}
    near = {}
    pool = defaultdict(list)
    counts = defaultdict(int)

    def checked_state(expr):
        row = evaluate(content, expr)
        if row.contradictions:
            raise ValueError(f"contradictory profile for {expr_str(expr)}")
        return bits.of(content, row.subject, row, min_status)

    # States differing only outside the queries have identical matches and gaps.
    # Keep their full states for deeper compositions and tie-breaking.
    relevant = 0
    for pid, mask in masks.items():
        relevant |= mask | opposites[pid]

    # When no gap ranking is needed, queries on the same properties share a
    # lookup table. The mask tests both signs, so an unknown never matches false.
    exact_tables = defaultdict(dict)
    if not deeper and not near_limit:
        for pid, mask in masks.items():
            support = mask | opposites[pid]
            exact_tables[support].setdefault(mask, []).append(pid)

    @lru_cache(maxsize=8192)
    def projected_gaps(state):
        exact = []
        gaps = defaultdict(list)
        for pid, goal in masks.items():
            if state & opposites[pid]:
                continue
            missing = goal & ~state
            if not missing:
                exact.append(pid)
            elif missing.bit_count() <= 2:
                gaps[missing].append(pid)
        return exact, gaps

    def scan(state, expr, depth):
        if state in states:
            return
        states[state] = expr
        if exact_tables:
            for support, table in exact_tables.items():
                for pid in table.get(state & support, ()):
                    matches.setdefault(pid, expr)
            return
        exact, gaps = projected_gaps(state & relevant)
        for pid in exact:
            matches.setdefault(pid, expr)
        if gaps:
            for missing, ids in gaps.items():
                # Include the depth in the rank to prefer named witnesses on ties.
                near.setdefault((missing, tuple(ids)), (expr, depth))
            if depth == 1:
                best = min(gaps, key=lambda m: (-len(gaps[m]) / m.bit_count(), m))
                group = (best, tuple(gaps[best]))
                pool[group].append((-len(gaps[best]) / best.bit_count(),
                                    -sum(map(len, gaps.values())), state, expr))

    def node(expr, state, depth):
        return Node(expr, None, depth, 0, state, _bits_prop=bits.prop)

    bases = []
    for sid in sorted(content.spaces):
        try:
            validate_unconditional_recipe(content, sid)
        except ConditionalRecipe:
            continue
        state = checked_state(sid)
        counts["named_spaces"] += 1
        if state not in states:
            bases.append(node(sid, state, 0))
            scan(state, sid, 0)

    def try_expression(op, args, depth):
        counts[f"depth_{depth}_{op}"] += 1
        state = evaluator.apply(op, args)
        expr = (op, tuple(n.expr for n in args))
        if state is None:
            counts["full_evaluator_fallbacks"] += 1
            state = checked_state(expr)
        scan(state, expr, depth)

    for op in ops:
        for args in product(bases, repeat=op.arity):
            try_expression(op.id, args, 1)
    # Avoid comparing heterogeneous expression tuples when selecting tied recipes.
    def rank(item):
        return (*item[:2], expr_str(item[3]))

    # Round-robin across distinct gaps before taking a second intermediate
    # from the same group. A single false conjecture can otherwise absorb the cap.
    from itertools import islice, zip_longest
    groups = sorted((sorted(group, key=rank)[:deeper] for group in pool.values()),
                    key=lambda group: rank(group[0])) if deeper else []
    selected = list(islice((i for wave in zip_longest(*groups) for i in wave if i), deeper))
    for _, _, state, expr in selected:
        a = node(expr, state, 1)
        for op in ops:
            if op.arity == 1:
                try_expression(op.id, (a,), 2)
            else:
                for base in bases:
                    try_expression(op.id, (a, base), 2)
                    try_expression(op.id, (base, a), 2)

    for pid, expr in matches.items():
        if masks[pid] & ~checked_state(expr):
            raise ValueError(f"candidate for {pid} failed independent evaluation")
    # Drop already matched problems before ranking gaps and verifying displayed leads.
    ranked = ((m, remaining, e, d) for (m, ids), (e, d) in near.items()
              if (remaining := [pid for pid in ids if pid not in matches]))
    ordered = sorted(ranked, key=lambda t: (-len(t[1]) / t[0].bit_count(), t[3], expr_str(t[2]), t[0]))
    leads = []
    for missing, ids, expr, depth in ordered[:near_limit]:
        actual = checked_state(expr)
        for pid in ids:
            if masks[pid] & ~actual != missing or opposites[pid] & actual:
                raise ValueError(f"gap for {pid} disagrees with ordinary evaluation")
        leads.append({"recipe": expr_str(expr), "missing": [v for b, v in sorted(names.items()) if b & missing],
                      "targets": ids, "depth": depth})
    return {"candidates": {pid: {"recipe": expr_str(expr), "value": True}
                           for pid, expr in matches.items()},
            "distinct_base_profiles": len(bases), "distinct_profiles": len(states),
            "selected_for_deeper_search": len(selected), "evaluations": dict(counts),
            "near_misses": leads, "exhaustive_named_pairs": True, "unverified": True}
