"""Rank candidate theorem applications for manual investigation."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import load_content
from topology_by_example.lean_index import parse_lean_file
from topology_by_example.recipe_validation import validate_unconditional_recipe
from topology_by_example.sparse_studies import recipe_type




def toggle(literal):
    return literal[1:] if literal.startswith("~") else "~" + literal


def carrier_shape(term):
    term = term.strip()
    depth = 0
    enclosing = term.startswith("(") and term.endswith(")")
    for i, char in enumerate(term):
        depth += (char == "(") - (char == ")")
        if depth == 0 and i != len(term) - 1:
            enclosing = False
    if enclosing:
        return carrier_shape(term[1:-1])
    for i, char in enumerate(term):
        depth += (char == "(") - (char == ")")
        if depth == 0 and char in {"×", "⊕", "→"}:
            return {"×": "Prod", "⊕": "Sum", "→": "Function"}[char]
    head = term.split()[0].split(".")[-1] if term else ""
    return head if not re.fullmatch(r"[A-Zα-ω](?:['₀-₉0-9]*)", head) else "*"


def harvest(heads, paths=None):
    library = ROOT / "lean/TopologyByExample"
    matches = defaultdict(list)
    if paths is None:
        folders = ("Theorems", "Operators", "Spaces", "OpenProblems/Solutions")
        paths = (p for folder in folders for p in sorted((library / folder).rglob("*.lean")))
    for path in paths:
        for d in parse_lean_file(path).decls:
            if (d.kind not in {"theorem", "lemma"} or d.visibility != "public" or d.has_sorry
                    or not (d.hypotheses_text or d.context_variables)):
                continue
            left, iff, right = " ".join(d.conclusion_text.split()).partition(" ↔ ")
            m = re.fullmatch(r"(¬)?\s*([\w.]+)\s+([^↔∧∨]+)", left)
            if not m or m[2].split(".")[-1] not in heads:
                continue
            shape = carrier_shape(m[3])
            head = m[2].split(".")[-1]
            if iff:
                if m[1] or shape == "*" or " ∧ " not in right:
                    continue
                for sign in (True, False):
                    matches[(head, sign, shape)].append((d, "iff"))
            else:
                matches[(head, not bool(m[1]), shape)].append((d, "apply"))
    return matches


def leaves(expression):
    if isinstance(expression, str):
        yield expression
    else:
        for arg in expression[1]:
            yield from leaves(arg)


def facts(content, data, expression, heads):
    proof_facts = []
    for sid in sorted(set(leaves(expression))):
        space = content.spaces[sid]
        terms = {p: (v.value == "true", v.lean) for p, v in space.values.items()
                 if v.status == "lean" and v.value in {"true", "false"} and v.lean}
        terms.update({p: (v["value"], v["source"]) for p, v in data.get("evidence", {}).get(sid, {}).items()})
        for pid, (sign, proof) in terms.items():
            if (pid in heads and isinstance(proof, str) and
                    (proof in {"instance", "inferInstance"} or
                     re.fullmatch(r"(?:\w+\.)+\w+", proof))):
                goal = (sid, pid, sign)
                proof_facts.append((heads[pid], goal, "inferInstance" if proof == "instance" else proof))
    return proof_facts


def ranked_rules(index, head, sign, shape, available, per_sign):
    pool = []
    for form in dict.fromkeys([shape, "*"]):
        for d, method in index[(head, sign, form)]:
            hints = " ".join((*d.context_variables, d.hypotheses_text,
                              d.conclusion_text if method == "iff" else ""))
            evidence = [(goal, proof) for premise, goal, proof in available
                        if re.search(r"\b" + re.escape(premise) + r"\b", hints)]
            score = (form == "*", not evidence, "Solutions." not in d.module, len(hints), d.name)
            pool.append((score, d, method, evidence))
    return sorted(pool, key=lambda x: x[0])[:per_sign]


def candidates(content, data, excluded, per_sign, paths=None):
    heads = {pid: p.lean.split()[0].split(".")[-1] for pid, p in content.properties.items()
             if p.lean and re.fullmatch(r"[\w.]+ X", p.lean)}
    requested = {p.lstrip("~") for item in data["near_misses"] for p in item["missing"]}
    index = harvest({heads[p] for p in requested if p in heads}, paths)
    applications, rows = {}, []
    for item in data["near_misses"]:
        targets = sorted(set(item["targets"]) - excluded)
        if not targets:
            continue
        recipe = item["recipe"]
        try:
            expr = parse_recipe(recipe)
            validate_unconditional_recipe(content, expr)
            carrier = recipe_type(content, expr)
        except ValueError:
            continue
        rows.append((recipe, tuple(item["missing"]), targets))
        shape = carrier_shape(carrier) if isinstance(expr, str) else carrier_shape(content.operators[expr[0]].lean)
        available = facts(content, data, expr, heads)
        for wanted in item["missing"]:
            for literal in (wanted, toggle(wanted)):
                pid, sign = literal.lstrip("~"), not literal.startswith("~")
                if pid not in heads:
                    continue
                pool = ranked_rules(index, heads[pid], sign, shape, available, per_sign)
                for _, d, method, evidence in pool:
                    key = (recipe, literal, d.name)
                    if key not in applications:
                        applications[key] = dict(recipe=recipe, literal=literal, theorem=d.name,
                                                 module=d.module, targets=set(), wanted_by=set(),
                                                 method=method, evidence=evidence)
                    applications[key]["targets"].update(targets)
                    if literal == wanted:
                        applications[key]["wanted_by"].update(targets)
    return applications, rows


def coverage(rows, checked):
    """Join signed facts on a concrete recipe before measuring progress on any row."""
    methods = defaultdict(list)
    for recipe, literal, name in sorted(checked):
        methods[recipe, literal].append(name)
    progress = []
    for recipe, missing, targets in rows:
        found = {p: methods[recipe, p] for p in missing if (recipe, p) in methods}
        refuted = {p: methods[recipe, toggle(p)] for p in missing if (recipe, toggle(p)) in methods}
        remaining = [p for p in missing if p not in found]
        progress.append(dict(recipe=recipe, targets=targets, found=found,
                             refuted=refuted, remaining=remaining))
    return progress


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--exclude", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--sources", type=Path,
                        help="restrict harvesting to a newline-delimited list of repository Lean paths")
    parser.add_argument("--per-sign", type=int, default=3)
    args = parser.parse_args()
    if args.per_sign < 1:
        parser.error("--per-sign must be positive")
    excluded = {p.stem for p in (ROOT / "data/open-problems/solutions").glob("*.yaml")}
    if args.exclude:
        excluded.update(args.exclude.read_text().split())
    paths = [ROOT / line for line in args.sources.read_text().splitlines() if line] if args.sources else None
    content = load_content()
    applications, rows = candidates(content, json.loads(args.input.read_text()),
                                    excluded, args.per_sign, paths)
    for a in applications.values():
        a["checked"] = False
        for field in ("targets", "wanted_by"):
            a[field] = sorted(a[field])
    report = dict(applications=list(applications.values()), rows=rows)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(f"{len(applications)} candidate applications on {len(rows)} near misses")


if __name__ == "__main__":
    main()
