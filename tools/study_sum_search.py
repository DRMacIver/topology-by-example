"""Search finite disjoint sums of known witnesses for exact study profiles."""
from __future__ import annotations

from topology_by_example.content import evaluate, parse_expr
from topology_by_example.recipe_validation import validate_unconditional_recipe


def sum_recipes(known: dict[str, str], targets) -> dict[str, str]:
    """Find a finite sum for each reachable target using iff-all transfers.

    A summand must have every positive bit of the target. Among eligible
    summands it suffices to cover each negative bit with one known failure.
    A question mark can therefore help with some targets but never certifies
    a literal. Greedy selection affects recipe length only.
    """
    facts = {}
    for pattern, recipe in known.items():
        if not pattern or set(pattern) - set("01?"):
            raise ValueError(f"invalid partial pattern {pattern!r}")
        positive = int(pattern.replace("?", "0"), 2)
        negative = int(pattern.replace("?", "1"), 2)
        facts[pattern] = (positive, negative, recipe)
    results = {}
    for target in targets:
        if not target or set(target) - set("01") or any(len(k) != len(target) for k in facts):
            raise ValueError(f"invalid target {target!r}")
        goal = int(target, 2)
        options = [(upper, recipe) for lower, upper, recipe in facts.values()
                   if lower & goal == goal]
        if not options:
            continue
        current = (1 << len(target)) - 1
        terms = []
        while not terms or current != goal:
            bits, term = min(options, key=lambda item: (
                (current & item[0]).bit_count(), len(item[1]), item[1]))
            if current & bits == current and current != goal:
                break
            terms.append(term)
            current &= bits
        if current == goal:
            expr = terms.pop()
            for term in reversed(terms):
                expr = f"sum({term}, {expr})"
            results[target] = expr
    return results


def study_sums(content, study, recipes, targets):
    """Check the transfer assumptions and re-evaluate each suggested sum."""
    manifest = study.sparse.manifest
    properties = manifest["properties"]
    ambient = manifest.get("ambient", ())
    transfers = {t.rule_property for t in content.theorems.values()
                 if t.operator == "sum" and t.status == "lean" and t.rule == "iff-all"
                 and not t.axioms and not t.conditions}
    missing = set(properties).union(ambient) - transfers
    if missing:
        raise ValueError(f"missing unconditional sum equivalences: {sorted(missing)}")
    known = {w["pattern"]: w["recipe"] for w in manifest["witnesses"]}
    known.update(recipes)
    results = {}
    for pattern, recipe in sum_recipes(known, targets).items():
        expr = parse_expr(recipe)
        validate_unconditional_recipe(content, expr)
        row = evaluate(content, expr)
        expected = [(p, True) for p in ambient]
        expected.extend((p, bit == "1") for p, bit in zip(properties, pattern, strict=True))
        if row.contradictions or any(
            (d := row.derivations.get(p)) is None or d.status != "lean" or d.value != sign
            for p, sign in expected
        ):
            raise ValueError(f"sum disagrees with ordinary evaluation: {recipe}")
        results[pattern] = recipe
    return results
