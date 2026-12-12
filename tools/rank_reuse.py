"""Rank theorem candidates by distinct catalogue questions reached across witness recipes.

    uv run tools/rank_reuse.py work/profile-search.json > work/rule-payoff.json

Reads the output of solution_witness_search --all-pairs. An optional application report
adds concrete Lean-checked uses of named lemmas. The other rules are conjectures from
the existing implication and transfer miners. Counts apply to the supplied near misses.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass, replace
from functools import lru_cache
from itertools import product
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tools"))
from solution_witness_search import enrich
from row_transfers import recorded_profiles, row_catalogue
from topology_by_example.content import (
    SpaceCondition, established_conditions, evaluate, expr_str, load_content, parse_expr,
)
from topology_by_example.frontier import Theory
from topology_by_example.mine_conjectures import mine_implication_conjectures, mine_transfer_conjectures
from topology_by_example.neighborhood import _row_bool_map


def signed(prop, truth):
    return prop if truth else "~" + prop


def opposite(literal):
    return literal[1:] if literal.startswith("~") else "~" + literal


@dataclass(frozen=True)
class Rule:
    operator: str | None
    premises: tuple[tuple[str, str], ...]
    conditions: tuple[tuple[str, str], ...]
    conclusion: str

    def applies(self, operator, roles, conditions):
        return ((self.operator is None or self.operator == operator)
                and all(lit in roles.get(role, ()) for role, lit in self.premises)
                and all(cid in conditions.get(role, ()) for role, cid in self.conditions))

    def label(self):
        left = [f"{r}.{lit}" for r, lit in self.premises] + [f"{r}.{c}" for r, c in self.conditions]
        prefix = self.operator + " " if self.operator else ""
        return prefix + (" & ".join(left) or "True") + " => result." + self.conclusion


def possible_rules(content, leads):
    properties = sorted({p.lstrip("~") for lead in leads for p in lead["missing"]})
    if not properties:
        return []
    implications = mine_implication_conjectures(
        content, properties=sorted(content.properties), max_premises=1,
        include_negated_premises=True, limit=4 * len(content.properties) ** 2)
    rules = {Rule(None, tuple(("result", signed(*lit)) for lit in r["hypotheses"]),
                  (), signed(*r["conclusion"]))
             for r in implications["candidates"] if r["conclusion"][0] in properties}
    ops = {expr[0] for lead in leads if isinstance(expr := parse_expr(lead["recipe"]), tuple)}
    if ops:
        transfers = mine_transfer_conjectures(content, properties=properties, operators=sorted(ops),
                                              same_property_only=True, limit_per_operator=20 * len(properties))
        for op, report in transfers["by_operator"].items():
            for r in report["conjectures"]:
                role, prop, truth = r["conclusion"]
                if role == "result":
                    rules.add(Rule(op, tuple((r, signed(p, v)) for r, p, v in r["premises"]),
                                   tuple(map(tuple, r["assumed_conditions"])), signed(prop, truth)))
    return sorted(rules, key=Rule.label)


def overlay_from_report(content, report):
    spaces = dict(content.spaces)
    for sid, proofs in report.get("instance_evidence", {}).items():
        space = spaces[sid]
        extra = {cid: SpaceCondition(cid, "lean", "instance") for cid in proofs}
        spaces[sid] = replace(space, conditions={**space.conditions, **extra})
    facts = [(sid, prop, item["value"], item["source"])
             for sid, constraints in report.get("evidence", {}).items()
             for prop, item in constraints.items()]
    return enrich(replace(content, spaces=spaces), facts)[0]


def score(leads, applications, limit):
    """Credit a target only when one recipe supplies every missing literal.

    Each application maps a (recipe, signed literal) to rules that can supply it.
    For pairs, count only improvements over the union of their individual reach.
    """
    partial = defaultdict(lambda: (set(), set()))
    single = defaultdict(dict)
    joint = defaultdict(dict)
    for lead in leads:
        if not lead["targets"]:
            continue
        recipe = lead["recipe"]
        options = [applications.get((recipe, p), ()) for p in lead["missing"]]
        for rules in options:
            for rule in rules:
                recipes, targets = partial[rule]
                recipes.add(recipe)
                targets.update(lead["targets"])
        for choice in product(*options):
            keys = tuple(sorted(set(choice)))
            if len(keys) not in (1, 2):
                continue
            group = single[keys[0]] if len(keys) == 1 else joint[keys]
            for pid in lead["targets"]:
                group.setdefault(pid, recipe)
    def ranked(groups):
        return sorted(groups, key=lambda k: (-len(groups[k]), k))[:limit]
    singles = [{"rule": k, "distinct_targets": len(single[k]), "witnesses": single[k]}
               for k in ranked(single)]
    pairs = {}
    for (a, b), hits in joint.items():
        synergy = {k: v for k, v in hits.items() if k not in single.get(a, {}) and k not in single.get(b, {})}
        if synergy:
            pairs[a, b] = synergy
    doubles = [{"rules": [a, b], "additional_targets": len(pairs[a, b]), "witnesses": pairs[a, b],
                "total_distinct_targets": len(single.get(a, {}).keys() | single.get(b, {}).keys()
                                              | pairs[a, b].keys())}
               for a, b in ranked(pairs)]
    contributors = sorted(partial, key=lambda r: (-len(partial[r][1]), -len(partial[r][0]), r))
    return {"single_rules": singles, "complementary_pairs": doubles,
            "partial_progress": [{"rule": r, "recipes": len(partial[r][0]),
                                  "affected_targets": sorted(partial[r][1])}
                                 for r in contributors[:limit]]}


def rank_report(content, report, checked, limit):
    content = overlay_from_report(content, report)
    @lru_cache(maxsize=None)
    def profile(expr):
        row = evaluate(content, expr)
        if row.contradictions:
            raise ValueError(f"Contradictory profile for {expr_str(expr)}")
        return {signed(p, v) for p, v in _row_bool_map(row, min_status="claimed").items()}
    @lru_cache(maxsize=None)
    def observation(recipe):
        expr = parse_expr(recipe)
        roles = {"result": expr}
        operator = None
        if isinstance(expr, tuple):
            operator, args = expr
            roles.update({f"arg{i}": a for i, a in enumerate(args, 1)})
        return (operator, {r: profile(e) for r, e in roles.items()},
                {r: established_conditions(content, expr_str(e)) for r, e in roles.items()})

    proved = defaultdict(set)
    for item in checked.get("applications", []):
        if item["checked"]:
            proved[item["recipe"], item["literal"]].add(item["theorem"])
    leads = []
    excluded = []
    theory = Theory(content)
    try:
        for lead in report["near_misses"]:
            recipe = lead["recipe"]
            _, roles, conditions = observation(recipe)
            known = roles["result"] | set(lead["missing"])
            assumptions = [(p.lstrip("~"), not p.startswith("~")) for p in known]
            assumptions.extend(("?" + cid, True) for cid in conditions["result"])
            if (any(proved.get((recipe, opposite(p))) for p in lead["missing"])
                    or not theory.consistent(assumptions)):
                excluded.append(lead)
            else:
                leads.append(lead)
    finally:
        theory.close()

    rules = possible_rules(content, leads)
    observations = {lead["recipe"]: observation(lead["recipe"]) for lead in report["near_misses"]}
    refuted = {}
    applications = defaultdict(set)
    rows, records = row_catalogue(content)
    recorded = [(pid, {signed(*fact) for fact in facts})
                for pid, facts in recorded_profiles(content, rows, records)]
    for rule in rules:
        label = rule.label()
        if rule.operator is None:
            counterexample = next((pid for pid, facts in recorded if opposite(rule.conclusion) in facts
                                   and rule.applies(None, {"result": facts}, {})), None)
            if counterexample:
                refuted[label] = counterexample
                continue
        for recipe, obs in observations.items():
            if rule.applies(*obs) and (opposite(rule.conclusion) in obs[1]["result"]
                                       or proved.get((recipe, opposite(rule.conclusion)))):
                refuted[label] = recipe
                break
        if label in refuted:
            continue
        for lead in leads:
            recipe = lead["recipe"]
            if rule.conclusion in lead["missing"] and rule.applies(*observations[recipe]):
                applications[recipe, rule.conclusion].add(label)
    # Discharge proved facts before ranking work still to do. When a different
    # witness already fills a target, further leads for that target have no payoff.
    complete = {}
    partial = []
    for lead in leads:
        unsupplied = [p for p in lead["missing"] if not proved.get((lead["recipe"], p))]
        if unsupplied:
            partial.append({**lead, "missing": unsupplied})
        else:
            for pid in lead["targets"]:
                complete.setdefault(pid, lead["recipe"])
    remaining = [{**lead, "targets": [pid for pid in lead["targets"] if pid not in complete]}
                 for lead in partial]
    return {"input_leads": len(report["near_misses"]), "inconsistent_leads": excluded,
            "candidate_rules": len(rules), "refuted_rules": refuted,
            "checked_applications": score(leads, proved, limit),
            "complete_candidate_witnesses": complete,
            "hypothetical": score(leads, applications, limit),
            "after_checked_facts": score(remaining, applications, limit)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("--applications", type=Path)
    parser.add_argument("--limit", type=int, default=40)
    args = parser.parse_args()
    if args.limit < 1:
        parser.error("--limit must be positive")
    report = json.loads(args.report.read_text())
    checked = json.loads(args.applications.read_text()) if args.applications else {}
    print(json.dumps(rank_report(load_content(), report, checked, args.limit), indent=2))


if __name__ == "__main__":
    main()
