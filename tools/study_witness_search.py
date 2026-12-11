"""Heuristic construction search, retaining one representative per study signature.

Discarded representatives can have useful properties outside the study, so this
search cannot certify exhaustion or a fixed point. Every retained construction is
evaluated with the full canonical theory. Its output contains recipes, not facts
to import: re-evaluate them with study_inventory before counting coverage.
"""
from __future__ import annotations

import argparse
import json
from itertools import zip_longest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.content import evaluate, load_content, parse_expr
from topology_by_example.frontier import (
    Node, _Bits, _CandidateEvaluator, _apply, _expr_size, _ordered_candidates,
    symmetric_operator,
)
from topology_by_example.recipe_validation import ConditionalRecipe, validate_unconditional_recipe
from topology_by_example.yaml_load import safe_load_yaml


DEFAULT_AUXILIARY_PROPERTIES = (
    "has-closed-point",
    "compact",
    "hyperconnected",
    "alexandrov",
    "ultraconnected",
    "unique-sequential-limits",
    "kc-space",
    "finite-cantor-bendixson-rank",
)


def parse_property_list(text):
    """Parse a comma-separated list of canonical property identifiers."""
    if not text:
        return ()
    return tuple(token.strip() for token in text.split(",") if token.strip())


def search(content, properties, recipes=(), *, auxiliary_properties=(), rounds=3,
           max_nodes=2000, progress=None, seed_ids=None, operator_ids=None,
           min_status="lean", balance=False):
    """Keep the first witness for each signed partial signature and condition set.

Unknown, true and false are distinct. Full rows (including unselected properties)
are used in every construction, even though the retention key projects them.
Passing ``auxiliary_properties`` extends the retention key beyond the study
coordinates so representatives that differ on key background properties (for
instance ``has-closed-point``, ``compact``, or ``hyperconnected``) are both kept
for downstream operator expansion. Seeds may already be deep constructions;
rounds count expansion steps from seeds, not expression depth. Only unconditional
inputs are used. The optional filters restrict starting spaces and operators.
Exploratory callers can lower min_status for hypothetical rows. With balance,
interleave operators and reserve an equal share of remaining capacity per round.
"""
    if rounds < 0 or max_nodes < 1:
        raise ValueError("rounds must be nonnegative and max_nodes positive")
    if len(set(properties)) != len(properties) or not set(properties) <= content.properties.keys():
        raise ValueError("properties must be distinct canonical ids")
    auxiliary_properties = tuple(auxiliary_properties)
    if (len(set(auxiliary_properties)) != len(auxiliary_properties)
            or not set(auxiliary_properties) <= content.properties.keys()):
        raise ValueError("auxiliary_properties must be distinct canonical ids")
    retention_properties = tuple(dict.fromkeys((*properties, *auxiliary_properties)))
    bits = _Bits(content)
    mask = sum(3 << (2 * bits.prop[p]) for p in retention_properties)
    mask |= sum(1 << b for b in bits.cond.values())
    evaluator = _CandidateEvaluator(content, (), min_status, bits)
    kept = {}
    capped = False
    evaluations = 0

    def retain(expr, row, level):
        if row.contradictions:
            raise ValueError(f"contradictory construction: {row.subject}")
        state = bits.of(content, row.subject, row, min_status)
        key = state & mask
        if key in kept:
            return False
        kept[key] = Node(expr, row, level, _expr_size(expr), state)
        return True

    seeds = []
    for sid in sorted(content.spaces if seed_ids is None else seed_ids):
        try:
            validate_unconditional_recipe(content, sid)
        except ConditionalRecipe:
            continue
        seeds.append(sid)
    # Validate every explicit input before a node cap can stop seed processing.
    for text in sorted(set(recipes), key=lambda s: (len(s), s)):
        expr = parse_expr(text)
        validate_unconditional_recipe(content, expr)
        seeds.append(expr)
    for expr in seeds:
        retain(expr, evaluate(content, expr, ()), 0)
        if len(kept) >= max_nodes:
            capped = True
            break
    ops = sorted((o for o in content.operators.values() if not o.stub and o.arity in (1, 2)
                  and (operator_ids is None or o.id in operator_ids)),
                 key=lambda o: o.id)
    sym = {o.id: o.arity == 2 and symmetric_operator(content, o.id) for o in ops}
    levels = []
    for level in range(1, rounds + 1):
        if capped:
            break
        frontier = [n for n in kept.values() if n.depth == level - 1]
        older = [n for n in kept.values() if n.depth < level - 1]
        limit = max_nodes
        if balance:
            streams = [_ordered_candidates([op], sym, frontier, older)[0] for op in ops]
            candidates = (item for group in zip_longest(*streams) for item in group if item)
            limit = len(kept) + max(1, (max_nodes - len(kept)) // (rounds - level + 1))
        else:
            candidates, _ = _ordered_candidates(ops, sym, frontier, older)
        added = 0
        for op, args in candidates:
            evaluations += 1
            state = evaluator.apply(op, args)
            if state is not None and state & mask in kept:
                continue
            expr = (op, tuple(a.expr for a in args))
            row = _apply(content, op, args, ())
            if state is not None and bits.of(content, row.subject, row, min_status) != state:
                raise RuntimeError(f"compiled and full evaluation disagree: {row.subject}")
            added += retain(expr, row, level)
            if len(kept) >= limit:
                capped = len(kept) >= max_nodes
                break
        info = {"round": level, "added": added, "retained": len(kept),
                "evaluations": evaluations}
        if balance:
            info["limit_reached"] = len(kept) >= limit
        levels.append(info)
        if progress:
            progress(info)
        if not added:
            break
    nodes = list(kept.values())
    return {"heuristic": True, "exhaustive": False, "capped": capped,
            "auxiliary_properties": list(auxiliary_properties),
            "levels": levels, "evaluations": evaluations,
            "retained": len(nodes),
            "recipes": sorted(n.text for n in nodes if not isinstance(n.expr, str))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--rounds", type=int, default=3)
    parser.add_argument("--max-nodes", type=int, default=2000)
    parser.add_argument(
        "--auxiliary-properties",
        help="comma-separated extra canonical property ids included in the retention mask",
    )
    parser.add_argument(
        "--with-default-auxiliary",
        action="store_true",
        help="include the standard background pivot properties in the retention mask",
    )
    args = parser.parse_args()
    spec = safe_load_yaml(args.spec.read_text())
    content = load_content()
    aux = list(parse_property_list(args.auxiliary_properties))
    if args.with_default_auxiliary:
        for prop in DEFAULT_AUXILIARY_PROPERTIES:
            if prop in content.properties and prop not in aux:
                aux.append(prop)
    recipes = []
    if spec.get("witness_file"):
        recipes = [s.strip() for s in (args.spec.parent / spec["witness_file"]).read_text().splitlines()
                   if s.strip() and not s.lstrip().startswith("#")]
    report = search(content, spec["properties"], recipes, auxiliary_properties=aux,
                    rounds=args.rounds, max_nodes=args.max_nodes,
                    progress=lambda x: print(json.dumps(x), flush=True))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps({k: v for k, v in report.items() if k != "recipes"}))


if __name__ == "__main__":
    main()
