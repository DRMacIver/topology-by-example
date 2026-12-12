"""Find candidate FrontierMined proofs using previously solved space cells.

Run with uv run tools/solution_witness_search.py --rounds 2 --max-nodes 500.
Only named spaces with matching Lean types are mined. A local, hypothetical copy
of the content includes auxiliary theorem signatures and solved cells. Never
publish its results without checking the proposed construction in Lean.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import replace
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tools"))

from profile_conditions import probe_conditions
from study_witness_search import search
from topology_by_example.content import Value, evaluate, load_content, parse_expr
from topology_by_example.expand_open_problems import (
    MINED_SUPPLEMENTS, synthesize_existence_prop, synthesize_space_property_prop,
)
from topology_by_example.lean_index import parse_lean_file, _strip_comments_preserve_lines
from topology_by_example.recipe_validation import ConditionalRecipe, validate_unconditional_recipe
from topology_by_example.solution_profile_search import profile_search
from topology_by_example.yaml_load import safe_load_yaml

LEAN = ROOT / "lean/TopologyByExample/OpenProblems"
CELL = re.compile(r"Partial-match space cell \(([\w-]+) / ([\w-]+)\)")
EXISTS = "∃ (X : Type) (_ : TopologicalSpace X), "


def compact(text):
    return " ".join(text.split())


def targets(content, problems, source):
    """Match whole generated propositions, including ambient study hypotheses."""
    bodies = {name: compact(body) for name, body in re.findall(
        r"^def (\w+) : Prop :=\s*(.*?)(?=\n\s*\n|\Z)", source, re.M | re.S)}
    literals = {}
    for pid, prop in content.properties.items():
        if prop.lean:
            for sign in (True, False):
                lit = compact(synthesize_existence_prop(content, [(pid, sign)]))
                literals[lit.removeprefix(EXISTS)] = (pid, sign)
    # The ccc predicate itself contains a conjunction. Consume entire generated
    # literals instead of splitting those predicates at their internal connective.
    token = re.compile("(" + "|".join(map(re.escape, sorted(literals, key=len, reverse=True)))
                       + r")(?= ∧ |$)")
    rows, cells, skipped = {}, {}, []
    for item in problems:
        name = item["lean_name"].split(".")[-1]
        pid, body = item["id"], bodies.get(name, "")
        if match := CELL.fullmatch(item["locator"]):
            sid, prop = match.groups()
            if sid in content.spaces and prop in content.properties and body and body == compact(
                    synthesize_space_property_prop(content, sid, prop) or ""):
                cells[pid] = (sid, prop)
                continue
        elif "RowMUA" in name or name.startswith(("CompactProfile", "HomeomorphismProfile", "DomainProfile")):
            parts = token.findall(body)
            if parts and body == EXISTS + " ∧ ".join(parts):
                rows[pid] = [literals[p] for p in parts]
                continue
        else:
            continue
        skipped.append(pid)
    return rows, cells, skipped


def catalogue_targets(content, problems, directory=LEAN):
    """Read generated problems in their own modules so short names cannot collide."""
    rows, cells, skipped = {}, {}, []
    for module in ("FrontierMined", *MINED_SUPPLEMENTS):
        subset = [p for p in problems if p["lean_module"] == f"TopologyByExample.OpenProblems.{module}"]
        if subset:
            found, named, rest = targets(content, subset, (directory / f"{module}.lean").read_text())
            rows.update(found)
            cells.update(named)
            skipped.extend(rest)
    return rows, cells, skipped


def simple(text):
    return re.sub(r"\b(?:TopologyByExample|TopologicalSpace)\.", "", compact(text))


def named_types(content):
    """Index full names and unique short names, ignoring compound types."""
    types = defaultdict(list)
    for sid, space in content.spaces.items():
        ty = (space.lean or {}).get("type", "")
        if re.fullmatch(r"[\w.]+", ty):
            types[simple(ty)].append(sid)
            if "." in simple(ty):
                types[ty.split(".")[-1]].append(sid)
    return {key: ids[0] for key, ids in types.items() if len(ids) == 1}


def witness_seeds(content, sources):
    """Recognise explicit named witnesses in solution tuples. Never infer facts from them."""
    types = named_types(content)
    hits = defaultdict(set)
    for path, text in sources:
        code, _, _ = _strip_comments_preserve_lines(text)
        for ty in re.findall(r"⟨\s*([\w.]+),\s*inferInstance\s*,", code):
            sid = types.get(simple(ty))
            if sid:
                try:
                    validate_unconditional_recipe(content, sid)
                except ConditionalRecipe:
                    continue
                hits[sid].add(str(path))
    return {sid: sorted(paths) for sid, paths in hits.items()}


def auxiliary(content, declarations, *, allow_short=False):
    """Only unambiguous, concrete unary signatures with no binders or parameters."""
    # A short name can denote an unrelated local definition even when unique
    # in content (for instance, several Lean namespaces define `carrier`).
    named = named_types(content)
    types = {(space.lean or {}).get("type", ""): sid for sid, space in content.spaces.items()
             if re.fullmatch(r"[\w.]+", (space.lean or {}).get("type", "")) and
             named.get(simple(space.lean["type"])) == sid}
    if allow_short:
        types.update(named)
    props = {simple(p.lean)[:-2]: pid for pid, p in content.properties.items()
             if p.lean and re.fullmatch(r"[\w.]+ X", p.lean)}
    for d in declarations:
        if (d.kind not in ("theorem", "lemma") or d.visibility != "public" or d.has_sorry
                or d.context_variables or d.hypotheses_text or not d.conclusion_text):
            continue
        m = re.fullmatch(r"(¬)?\s*([\w.]+) ([\w.]+)", compact(d.conclusion_text))
        if m and simple(m[2]) in props and m[3] in types:
            yield types[m[3]], props[simple(m[2])], not m[1], d.name


def checked_auxiliary(content, paths):
    """Try short type names, accepting only exact Lean terms at the canonical type."""
    from problem_implications import check_batch

    imports, examples, facts = set(), {}, {}
    for path in paths:
        for sid, prop, sign, decl in auxiliary(content, parse_lean_file(path).decls,
                                                allow_short=True):
            ty = synthesize_space_property_prop(content, sid, prop)
            if not ty:
                continue
            key = (sid, prop, decl)
            imports.add(".".join(path.relative_to(ROOT / "lean").with_suffix("").parts))
            examples[key] = f"example : {ty if sign else '¬ (' + ty + ')'} := {decl}"
            facts[key] = (sid, prop, sign, decl)
    kept = check_batch(ROOT, imports, examples)
    return [facts[k] for k in sorted(kept)], {"tried": len(examples), "accepted": len(kept)}


def complementary_cells(content, cells, omitted):
    """Find checked branches on opposite sides of a single set-theoretic assumption.

    The caller must separately transport a forcing certificate before recording
    independence. A conditional witness alone gives no decision in ZFC.
    """
    leads = {}
    for pid, (sid, prop) in cells.items():
        if pid in omitted:
            continue
        try:
            validate_unconditional_recipe(content, sid)
        except ConditionalRecipe:
            continue
        val = content.spaces[sid].values.get(prop)
        if not val or val.value != "independent":
            continue
        branches = {b.axioms[0]: b for b in val.cases if b.status == "lean"
                    and len(b.axioms) == 1 and b.lean}
        for key, pos in sorted(branches.items()):
            neg = branches.get("~" + key)
            if neg and pos.value != neg.value:
                leads[pid] = {"axiom": key, "value_under_axiom": pos.value,
                              "positive_branch": pos.lean, "negative_branch": neg.lean}
                break
    return leads


def enrich(content, facts):
    """Isolate assumptions from the canonical values and all cached deductions."""
    spaces = dict(content.spaces)
    overlay = replace(content, spaces=spaces)
    evidence = defaultdict(dict)
    for sid, prop, sign, source in sorted(facts):
        try:
            validate_unconditional_recipe(content, sid)
        except ConditionalRecipe:
            continue
        base = evaluate(content, sid)
        if base.get(prop) is not None:
            if base.get(prop) != sign:
                raise ValueError(f"conflicting signature for {sid}/{prop}: {source}")
            evidence[sid].setdefault(prop, {"value": sign, "source": source})
            continue
        prev = evidence[sid].get(prop)
        if prev and prev["value"] != sign:
            raise ValueError(f"conflicting signatures for {sid}/{prop}")
        evidence[sid][prop] = {"value": sign, "source": source}
        space = spaces[sid]
        value = Value(sid, prop, str(sign).lower(), (), "claimed", None, None, (), "", space.path)
        spaces[sid] = replace(space, values={**space.values, prop: value})
    return overlay, dict(evidence)


def run(content, rows, cells, solved, facts, rounds, max_nodes, extra=(), *, all_pairs=False,
        excluded=(), deeper=48, near_limit=50):
    facts = list(facts)
    for pid, (sid, prop) in cells.items():
        record = solved.get(pid, {})
        if record.get("resolution") in ("proved", "disproved"):
            facts.append((sid, prop, record["resolution"] == "proved", record["lean_declaration"]))
    overlay, evidence = enrich(content, facts)
    for sid in extra:
        validate_unconditional_recipe(overlay, sid)
    seeds = sorted(set(evidence).union(extra))
    goals = {pid: lits for pid, lits in rows.items() if pid not in solved and pid not in excluded}
    properties = sorted({p for lits in goals.values() for p, _ in lits})
    aux = ("has-closed-point",) if "has-closed-point" in content.properties else ()
    if all_pairs:
        ops = [o.id for o in content.operators.values()
               if not o.stub and (o.arity == 1 or o.id in {"sum", "wedge", "product"})]
        report = profile_search(overlay, goals, deeper=deeper, near_limit=near_limit, operators=ops)
    else:
        report = search(overlay, properties, seed_ids=seeds, operator_ids={"sum", "product", "wedge"},
                        auxiliary_properties=aux, rounds=rounds, balance=True,
                        max_nodes=max_nodes, min_status="claimed")
    matches = report.pop("candidates", {})
    for pid, (sid, prop) in cells.items():
        if pid in solved or pid in excluded:
            continue
        try:
            validate_unconditional_recipe(overlay, sid)
        except ConditionalRecipe:
            continue
        row = evaluate(overlay, sid)
        if row.contradictions:
            raise ValueError(f"contradiction at {sid}")
        if row.get(prop) is not None:
            matches[pid] = {"recipe": sid, "value": row.get(prop)}
    for text in ([] if all_pairs else seeds + sorted(report.pop("recipes"), key=lambda t: (len(t), t))):
        expr = parse_expr(text)
        try:
            validate_unconditional_recipe(overlay, expr)
        except ConditionalRecipe:
            continue
        row = evaluate(overlay, expr)
        if row.contradictions:
            raise ValueError(f"contradiction at {text}")
        for pid, lits in goals.items():
            if pid not in matches and all(row.get(p) == sign for p, sign in lits):
                matches[pid] = {"recipe": text, "value": True}
    return {**report, "unverified": True, "seeds": seeds, "evidence": evidence,
            "open_rows": len(goals), "candidates": matches,
            "independence_leads": complementary_cells(content, cells, set(solved) | set(excluded))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rounds", type=int, default=2)
    parser.add_argument("--max-nodes", type=int, default=500)
    parser.add_argument("--seed", action="append", default=[], help="Additional canonical space ID")
    parser.add_argument("--all-pairs", action="store_true",
                        help="Try all named profiles and ordered binary pairs, plus unary operations")
    parser.add_argument("--deeper", type=int, default=48, help="Intermediate profiles to extend after all pairs")
    parser.add_argument("--near-limit", type=int, default=50, help="Maximum number of missing-fact leads to report")
    parser.add_argument("--check-signatures", action="store_true",
                        help="Elaborate auxiliary lemmas against canonical types, trying short names too")
    parser.add_argument("--probe-instances", action="store_true",
                        help="Ask Lean for missing nonempty and nontrivial named-space conditions")
    parser.add_argument("--exclude-ids", type=Path, help="Text file of reserved problem IDs, one per line")
    args = parser.parse_args()
    excluded = set(args.exclude_ids.read_text().split()) if args.exclude_ids else set()
    if any(not re.fullmatch(r"TBE-OP-\d{4}", pid) for pid in excluded):
        parser.error("invalid problem ID in --exclude-ids")
    content = load_content()
    condition_evidence = {}
    if args.probe_instances:
        content, condition_evidence = probe_conditions(content, ROOT / "lean")
    problems = json.loads((ROOT / "notes/open-problems-survey/catalogue.json").read_text())
    rows, cells, skipped = catalogue_targets(content, problems["problems"])
    solved = {p.stem: safe_load_yaml(p.read_text())
              for p in (ROOT / "data/open-problems/solutions").glob("*.yaml")}
    paths = sorted((LEAN / "Solutions").rglob("*.lean"))
    witnesses = witness_seeds(content, ((p.relative_to(ROOT), p.read_text()) for p in paths))
    signature_counts = None
    if args.check_signatures:
        facts, signature_counts = checked_auxiliary(content, paths)
    else:
        facts = auxiliary(content, (d for path in paths for d in parse_lean_file(path).decls))
    result = run(content, rows, cells, solved, facts,
                 args.rounds, args.max_nodes, [*args.seed, *witnesses],
                 all_pairs=args.all_pairs, excluded=excluded, deeper=args.deeper, near_limit=args.near_limit)
    print(json.dumps({**result, "skipped": skipped, "witness_sources": witnesses,
                      "instance_evidence": condition_evidence, "checked_signatures": signature_counts},
                     indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
