"""Explore a study by projected SAT enumeration, without visiting all 2**n rows.

This is a research inventory, not a published study or a Lean certificate. Source
claims stay explicitly separate from verified witnesses. Run with --help.
"""
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from itertools import combinations, product
from pathlib import Path

from pysat.solvers import Solver

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.content import (
    established_conditions, induced_implications, load_content, space_row,
    evaluate, parse_expr, expr_str,
)
from topology_by_example.enumerate import Theory
from topology_by_example.frontier import Theory as CanonicalTheory, closure, load_sources
from topology_by_example.pibase import Atom
from topology_by_example.recipe_validation import ConditionalRecipe, validate_unconditional_recipe
from topology_by_example.yaml_load import safe_load_yaml


def projected_models(solver: Solver, literals: list[int], activation: int,
                     limit: int = 10000, assumptions: list[int] = ()) -> list[tuple[bool, ...]]:
    """Enumerate distinct signed-coordinate patterns; retire all blockers afterwards.

    ``activation`` must be a fresh variable, distinct from all solver variables.
    The limit raises rather than returning a misleading truncated inventory.
    """
    if limit < 1:
        raise ValueError("model limit must be positive")
    if len({abs(q) for q in literals}) != len(literals):
        raise ValueError("coordinates must have distinct variables")
    if activation <= max([solver.nof_vars(), *(abs(q) for q in literals),
                          *(abs(q) for q in assumptions)], default=0):
        raise ValueError("activation must be a fresh variable")
    found = []
    base_assumptions = [activation, *assumptions]
    try:
        # Mention unconstrained coordinates so they occur in the returned model.
        for q in literals:
            solver.add_clause([q, -q])
        solver.add_clause([activation, -activation])
        while solver.solve(assumptions=base_assumptions):
            model = set(solver.get_model())
            pattern = tuple(q in model for q in literals)
            if len(found) == limit:
                raise ValueError(f"more than {limit} projected models; increase --limit")
            found.append(pattern)
            solver.add_clause([-activation] + [-q if b else q for q, b in zip(literals, pattern)])
    finally:
        solver.add_clause([-activation])
    return sorted(found)


class CombinedTheory:
    """Canonical ZFC implications plus the pinned source theory, with shared cross-ids."""

    def __init__(self, content, source):
        self.content = content
        self.theory = Theory(source.theorem_list())
        self.own_theorems = []
        for th in list(content.theorems.values()) + induced_implications(content, ()):
            if th.kind != "implication" or th.status != "lean" or th.axioms:
                continue
            self.theory.solver.add_clause(
                [self.literal(p, v) for p, v in th.implication_clause()]
                + [-self.theory.var("condition:" + cid) for _, cid in th.conditions])
            self.own_theorems.append(th.id)
        for cond in content.conditions.values():
            for p, v in cond.implied_by:
                self.theory.solver.add_clause(
                    [-self.literal(p, v), self.theory.var("condition:" + cond.id)])
        for selector in self.theory.selectors:
            self.theory.solver.add_clause([selector])
        self.theory.selectors = []
        if not self.theory.solver.solve():
            raise ValueError("combined theory is inconsistent")

    def literal(self, prop, value=True):
        mapping = self.content.properties[prop].pibase_literal
        q = self.theory.lit(Atom(*mapping)) if mapping else self.theory.var("own:" + prop)
        return q if value else -q

    def solve(self, given):
        return self.theory.solver.solve(assumptions=given)

    def values(self, given, properties):
        if not self.solve(given):
            raise ValueError("inconsistent witness assumptions")
        out = {}
        for p in properties:
            q = self.literal(p)
            if not self.solve(given + [-q]):
                out[p] = True
            elif not self.solve(given + [q]):
                out[p] = False
        return out

    def patterns(self, properties, limit, ambient=()):
        coords = [self.literal(p) for p in properties]
        amb_lits = [self.literal(p, True) for p in ambient]
        activation = self.theory.var("inventory-activation")
        return projected_models(self.theory.solver, coords, activation, limit,
                                assumptions=amb_lits)


def canonical_patterns(content, properties, limit, ambient=()):
    """Enumerate using verified canonical implications, without source exclusions."""
    theory = CanonicalTheory(content)
    try:
        coords = [theory.var[p] for p in properties]
        amb_lits = [theory.var[p] for p in ambient]
        return projected_models(theory.solver, coords, max(theory.var.values()) + 1, limit,
                                assumptions=amb_lits)
    finally:
        theory.close()


def minimal_frontier(properties, models, witnesses, max_size):
    """Exact minimal unwitnessed combinations relative to the supplied evidence.

Models are complete projected assignments; witness dictionaries may be partial.
A missing witness value supports neither sign. Immediate proper subsets suffice
for minimality, since witnessing is downward closed. No claim is made that the
supplied construction search has exhausted possible examples.
"""
    models, witnesses = list(models), list(witnesses)
    if max_size < 0:
        raise ValueError("frontier size must be nonnegative")
    if not models:
        return []
    if not witnesses:
        return [[]]
    literals = [(p, v) for p in properties for v in (False, True)]
    model_support = {lit: 0 for lit in literals}
    witness_support = {lit: 0 for lit in literals}
    for i, model in enumerate(models):
        for p, v in zip(properties, model):
            model_support[p, v] |= 1 << i
    for i, witness in enumerate(witnesses):
        for p, v in witness.items():
            if p in properties:
                witness_support[p, v] |= 1 << i

    def support(combo, index, size):
        result = (1 << size) - 1
        for lit in combo:
            result &= index[lit]
        return result

    result = []
    for size in range(1, min(max_size, len(properties)) + 1):
        for props in combinations(properties, size):
            for values in product((False, True), repeat=size):
                combo = tuple(zip(props, values))
                if not support(combo, model_support, len(models)):
                    continue
                if support(combo, witness_support, len(witnesses)):
                    continue
                if all(support(combo[:j] + combo[j + 1:], witness_support, len(witnesses))
                       for j in range(size)):
                    result.append([p if v else "~" + p for p, v in combo])
    return result


def inventory(content, source, properties, excluded, limit, max_depth=0, max_nodes=20000,
              witness_recipes=(), frontier_size=0, ambient=()):
    ambient = list(ambient)
    canonical = canonical_patterns(content, properties, limit, ambient=ambient)
    combined = CombinedTheory(content, source)
    try:
        patterns = combined.patterns(properties, limit, ambient=ambient)
        pattern_set = set(patterns)
        verified = {}
        supported = {}
        excluded_claims = []
        skipped = []
        own_assumptions = {}
        aliases = {pid: sid for sid, sp in content.spaces.items() for pid in sp.pibase_ids}
        eval_props = list(dict.fromkeys([*properties, *ambient]))
        for sid, sp in content.spaces.items():
            try:
                validate_unconditional_recipe(content, sid)
            except ConditionalRecipe:
                skipped.append({"space": sid, "reason": "requires additional axioms"})
                continue
            row = space_row(content, sid)
            if row.contradictions:
                raise ValueError(f"contradictory canonical row: {sid}")
            vals = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
            if all(vals.get(p) is True for p in ambient):
                verified[sid] = {p: v for p, v in vals.items() if p in properties}
            given = [combined.literal(p, v) for p, v in vals.items()]
            given += [combined.theory.var("condition:" + cid)
                      for cid, status in established_conditions(content, sid).items() if status == "lean"]
            own_assumptions[sid] = given
            sup = combined.values(given, eval_props)
            if all(sup.get(p) is True for p in ambient):
                supported[sid] = {p: v for p, v in sup.items() if p in properties}
        for sid in sorted(source.spaces):
            if sid in excluded:
                skipped.append({"space": sid, "reason": excluded[sid]})
                continue
            given = list(own_assumptions.get(aliases.get(sid), ()))
            # Check asserted claims against the authoritative row. Re-deduce from
            # retained assertions so consequences of a rejected claim do not leak in.
            for p, v in sorted(source.asserted(sid).items()):
                q = combined.theory.lit(Atom(p, v))
                if combined.solve(given + [q]):
                    given.append(q)
                else:
                    excluded_claims.append({"space": sid, "property": p, "value": v})
            sup = combined.values(given, eval_props)
            if all(sup.get(p) is True for p in ambient):
                supported[sid] = {p: v for p, v in sup.items() if p in properties}
        def complete_index(rows):
            out = {}
            for sid, vals in rows.items():
                if all(p in vals for p in properties):
                    out.setdefault(tuple(vals[p] for p in properties), []).append(sid)
            return out
        named_vi, named_si = complete_index(verified), complete_index(supported)
        def add_construction(name, row):
            validate_unconditional_recipe(content, parse_expr(name))
            if row.contradictions:
                raise ValueError(f"contradictory construction: {name}")
            vals = {p: d.value for p, d in row.derivations.items() if d.status == "lean"}
            if not all(vals.get(p) is True for p in ambient):
                return
            verified[name] = {p: v for p, v in vals.items() if p in properties}
            given = [combined.literal(p, v) for p, v in vals.items()]
            given += [combined.theory.var("condition:" + cid)
                      for cid, status in established_conditions(content, name).items()
                      if status == "lean"]
            sup = combined.values(given, eval_props)
            if all(sup.get(p) is True for p in ambient):
                supported[name] = {p: v for p, v in sup.items() if p in properties}

        recipes = sorted({expr_str(parse_expr(text)) for text in witness_recipes})
        for name in recipes:
            validate_unconditional_recipe(content, parse_expr(name))
            add_construction(name, evaluate(content, parse_expr(name), ()))
        construction_stats = None
        if max_depth:
            cl = closure(content, "lean", (), max_depth, max_nodes, 1)
            if cl.contradictions:
                raise ValueError(f"contradictory constructions: {cl.contradictions}")
            for node in cl.witnesses:
                if node.depth == 0:
                    continue
                add_construction(node.text, node.row)
            construction_stats = {"levels": cl.levels, "fixpoint": cl.fixpoint,
                                  "capped": cl.capped, "evaluations": cl.evaluations,
                                  "witnesses": len(cl.witnesses)}
        vi, si = complete_index(verified), complete_index(supported)
        rows = [{"pattern": "".join("1" if b else "0" for b in pat),
                 "verified_witnesses": sorted(vi.get(pat, [])),
                 "source_supported_witnesses": sorted(si.get(pat, []))} for pat in patterns]
        canonical_frontier = (minimal_frontier(properties, canonical, verified.values(), frontier_size)
                              if frontier_size else None)
        frontier_evidence = []
        for combo in canonical_frontier or []:
            literals = [(s.lstrip("~"), not s.startswith("~")) for s in combo]
            indices = [(properties.index(p), v) for p, v in literals]
            frontier_evidence.append({
                "literals": combo,
                "source_refuted": not any(all(pat[i] == v for i, v in indices) for pat in patterns),
                "source_supported_witnesses": sorted(
                    name for name, values in supported.items()
                    if all(values.get(p) == v for p, v in literals)),
            })
        result = {
            "properties": properties, "candidate_count": len(rows),
            "canonical_candidate_count": len(canonical),
            "source_refuted_rows": ["".join("1" if b else "0" for b in pat)
                                    for pat in canonical if pat not in pattern_set],
            "verified_named_patterns": len(named_vi),
            "source_supported_named_patterns": len(named_si),
            "verified_patterns": sum(bool(r["verified_witnesses"]) for r in rows),
            "source_supported_patterns": sum(bool(r["source_supported_witnesses"]) for r in rows),
            "construction_search": construction_stats, "witness_recipes": recipes,
            "frontier_max_size": frontier_size,
            "canonical_frontier": canonical_frontier,
            "canonical_frontier_evidence": frontier_evidence if frontier_size else None,
            "source_supported_frontier": minimal_frontier(properties, patterns, supported.values(), frontier_size)
                if frontier_size else None,
            "canonical_implications": combined.own_theorems,
            "source_theorem_count": len(source.theorems),
            "excluded_source_claims": excluded_claims, "excluded_spaces": skipped,
            "incomplete_witnesses": {s: [p for p in properties if p not in vals]
                                     for s, vals in sorted(supported.items()) if len(vals) < len(properties)},
            "rows": rows,
        }
        if ambient:
            result["ambient"] = ambient
        return result
    finally:
        combined.theory.solver.delete()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spec", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--limit", type=int, default=10000)
    parser.add_argument("--max-depth", type=int, default=0,
                        help="verified operator-construction depth (default: named spaces only)")
    parser.add_argument("--max-nodes", type=int, default=20000)
    parser.add_argument("--frontier-size", type=int, default=0,
                        help="minimal unresolved combinations up to this size, using partial witnesses")
    args = parser.parse_args()
    spec = safe_load_yaml(args.spec.read_text())
    c = load_content()
    props = spec["properties"]
    ambient = list(spec.get("ambient") or ())
    if len(set(props)) != len(props) or any(p not in c.properties for p in props):
        parser.error("properties must be distinct canonical property ids")
    if len(set(ambient)) != len(ambient) or any(p not in c.properties for p in ambient):
        parser.error("ambient must be distinct canonical property ids")
    source = load_sources().pibase
    if args.max_depth < 0 or args.max_nodes < 1 or args.frontier_size < 0:
        parser.error("construction depth and frontier size must be nonnegative, and node limit positive")
    recipes = []
    if spec.get("witness_file"):
        recipe_path = args.spec.parent / spec["witness_file"]
        recipes = [line.strip() for line in recipe_path.read_text().splitlines()
                   if line.strip() and not line.lstrip().startswith("#")]
    report = inventory(c, source, props, spec.get("excluded_source_spaces", {}), args.limit,
                       args.max_depth, args.max_nodes, recipes, args.frontier_size,
                       ambient=ambient)
    report["study"] = spec["id"]
    report["provenance"] = {
        "head": subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip(),
        "main": subprocess.check_output(["git", "rev-parse", "main"], text=True).strip(),
        "dirty": bool(subprocess.check_output(["git", "status", "--porcelain"], text=True)),
        "source_commit": source.snapshot.commit,
        "theory": "canonical ZFC implications and pinned pi-Base; not Lean-certified as a whole",
        "witness_search": f"named spaces, {len(recipes)} saved recipes and verified constructions to depth {args.max_depth}; no extra axioms",
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n")
    print(json.dumps({k: report[k] for k in ["canonical_candidate_count", "candidate_count",
                     "verified_named_patterns", "source_supported_named_patterns",
                     "verified_patterns", "source_supported_patterns", "construction_search"]}))


if __name__ == "__main__":
    main()
