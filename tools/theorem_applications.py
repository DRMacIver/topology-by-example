"""Try parameterized theorems on concrete property gaps from recipe-profile search.

The JSON records both successful applications and failed attempts. A result with
the opposite sign rules out this particular witness for the listed rows. Even a
complete set of missing literals requires checking the original row proposition.

Example:
    uv run tools/theorem_applications.py work/frontier.json --exclude work/reserved.txt \
        --probes work/Applications.lean --output work/applications.json

Each application's targets are the rows considering that gap and recipe. Its
wanted_by subset requests exactly its polarity. The methods table groups
successful applications by declaration. complete_gaps joins all successful
declarations on a single recipe, retaining each original list of requirements.

"""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import load_content
from topology_by_example.content_lean import _lit
from topology_by_example.lean_index import parse_lean_file
from topology_by_example.recipe_validation import validate_unconditional_recipe
from topology_by_example.sparse_studies import recipe_type

from problem_implications import check_batch, render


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
                goal = _lit(content, pid, sign, "(" + recipe_type(content, sid) + ")")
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


def probe(goal, name, method, evidence, sign):
    proof = ["open TopologyByExample TopologicalSpace in", f"example : {goal} := by"]
    for i, (prop, term) in enumerate(evidence):
        tactic = "have" if term.startswith("by\n") else "try have"
        proof.append(f"  {tactic} h{i} : {prop} := {term}")
    if method == "iff":
        proof.append(f"  rw [{name}]")
        proof.append("  constructor <;> first | assumption | infer_instance" if sign
                     else "  rintro ⟨hl, hr⟩; contradiction")
    else:
        proof.append(f"  apply {name} <;> first | assumption | infer_instance")
    return "\n".join(proof)


def previous_applications(paths):
    """Index earlier local reports, preferring a successful proof for each declaration."""
    by_fact = defaultdict(dict)
    for path in paths:
        for item in json.loads(path.read_text())["applications"]:
            index = by_fact[item["recipe"], item["literal"]]
            if item["theorem"] not in index or item["checked"]:
                index[item["theorem"]] = item
    return by_fact


def candidates(content, data, excluded, per_sign, paths=None, previous=None):
    previous = previous or {}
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
                goal = _lit(content, pid, sign, "(" + carrier + ")")
                header = f"open TopologyByExample TopologicalSpace in\nexample : {goal} := by\n"
                prior = [item for item in previous.get((recipe, literal), {}).values()
                         if item["code"].startswith(header)]
                if prior:
                    for item in prior:
                        key = recipe, literal, item["theorem"]
                        result = applications.setdefault(key, {**item, "targets": set(),
                                                               "wanted_by": set(), "reused": True})
                        result["targets"].update(targets)
                        if literal == wanted:
                            result["wanted_by"].update(targets)
                    continue
                pool = ranked_rules(index, heads[pid], sign, shape, available, per_sign)
                for _, d, method, evidence in pool:
                    key = (recipe, literal, d.name)
                    if key not in applications:
                        applications[key] = dict(recipe=recipe, literal=literal, theorem=d.name,
                                                 module=d.module, targets=set(), wanted_by=set(),
                                                 code=probe(goal, d.name, method, evidence, sign))
                    applications[key]["targets"].update(targets)
                    if literal == wanted:
                        applications[key]["wanted_by"].update(targets)
    return applications, rows


def certificates(examples, keys):
    """Name the proved facts so the verifier can audit their transitive axioms."""
    result = {}
    for i, key in enumerate(keys):
        name = f"checkedApplication{i}"
        result[key] = (examples[key].replace("example :", f"private theorem {name} :", 1)
                       + f"\nassert_standard_axioms {name}")
    return result


def check_applications(imports, examples, path):
    """Exercise every candidate, then independently typecheck just the passing proofs."""
    guarded = {}
    keys = list(examples)
    for i, key in enumerate(keys):
        header, goal, *tactics = examples[key].splitlines()
        guarded[key] = "\n".join([
            header, "example : True := by", "  first",
            "  | have checked" + goal.removeprefix("example"),
            *("    " + t for t in tactics),
            f'    trace "PROVED_APPLICATION_{i}"', "    trivial", "  | trivial",
        ])
    path.write_text(render(imports, guarded)[0])
    if not guarded:
        return set()
    completed = subprocess.run(["lake", "env", "lean", "-Dlinter.all=false", str(path.resolve())],
                               cwd=ROOT / "lean", capture_output=True, text=True)
    if completed.returncode:
        raise RuntimeError((completed.stdout + completed.stderr)[-3000:])
    successful = {keys[int(i)] for i in re.findall(r"^PROVED_APPLICATION_(\d+)$",
                                                  completed.stdout, re.MULTILINE)}
    return check_batch(ROOT, imports, certificates(examples, [k for k in keys if k in successful]))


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


def dependent_probes(content, progress, applications, paths):
    """Use a proved missing conjunct as a premise for a second missing conjunct."""
    unresolved = [r for r in progress if r["found"] and r["remaining"] and not r["refuted"]]
    if not unresolved:
        return {}
    heads = {pid: p.lean.split()[0].split(".")[-1] for pid, p in content.properties.items()
             if p.lean and re.fullmatch(r"[\w.]+ X", p.lean)}
    needed = {p.lstrip("~") for r in unresolved for p in r["remaining"]}
    index = harvest({heads[p] for p in needed if p in heads}, paths)
    probes = {}
    for row in unresolved:
        recipe = row["recipe"]
        expr = parse_recipe(recipe)
        ty = recipe_type(content, expr)
        shape = carrier_shape(ty if isinstance(expr, str) else content.operators[expr[0]].lean)
        for premise, declarations in row["found"].items():
            previous = [applications[recipe, premise, d] for d in declarations if " then " not in d]
            if not previous:
                continue
            source = min(previous, key=lambda a: len(a["code"]))
            first_goal = _lit(content, premise.lstrip("~"), not premise.startswith("~"), "(" + ty + ")")
            first_term = "by\n" + "\n".join("  " + l for l in source["code"].splitlines()[2:])
            for wanted in row["remaining"]:
                for literal in (wanted, toggle(wanted)):
                    pid, sign = literal.lstrip("~"), not literal.startswith("~")
                    if pid not in heads:
                        continue
                    for form in dict.fromkeys([shape, "*"]):
                        for d, method in index[heads[pid], sign, form]:
                            hints = " ".join((*d.context_variables, d.hypotheses_text))
                            if not re.search(r"\b" + re.escape(heads[premise.lstrip("~")]) + r"\b", hints):
                                continue
                            chain = source["theorem"] + " then " + d.name
                            key = recipe, literal, chain
                            if key in applications or key in probes:
                                continue
                            goal = _lit(content, pid, sign, "(" + ty + ")")
                            code = probe(goal, d.name, method, [(first_goal, first_term)], sign)
                            probes[key] = dict(recipe=recipe, literal=literal, theorem=chain, code=code,
                                               module=d.module, premise_module=source["module"],
                                               targets=set(), wanted_by=set())
    for (recipe, literal, _), app in probes.items():
        for row in progress:
            if row["recipe"] != recipe:
                continue
            requirements = set(row["found"]) | set(row["remaining"])
            if literal in requirements or toggle(literal) in requirements:
                app["targets"].update(row["targets"])
            if literal in requirements:
                app["wanted_by"].update(row["targets"])
    return probes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--exclude", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--probes", type=Path, required=True)
    parser.add_argument("--no-chains", action="store_true", help="try only direct theorem applications")
    parser.add_argument("--previous", type=Path, action="append", default=[],
                        help="reuse attempts from a previous local report; recheck every reused proof")
    parser.add_argument("--sources", type=Path,
                        help="restrict harvesting to a newline-delimited list of repository Lean paths")
    parser.add_argument("--certificates", type=Path,
                        help="write a standalone Lean file with only the successful applications")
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
                                    excluded, args.per_sign, paths, previous_applications(args.previous))
    imports = {"TopologyByExample", "TopologyByExample.Crosswalk.AssertDecl",
               *(a["module"] for a in applications.values())}
    imports.update(a["premise_module"] for a in applications.values() if "premise_module" in a)
    examples = {k: a["code"] for k, a in applications.items()}
    fresh = {k: examples[k] for k, a in applications.items() if not a.get("reused")}
    previous_successes = [k for k, a in applications.items() if a.get("reused") and a["checked"]]
    print(f"Checking {len(fresh)} new applications and {len(previous_successes)} previous proofs "
          f"on {len(rows)} near misses", flush=True)
    checked = check_applications(imports, fresh, args.probes)
    replayed = check_batch(ROOT, imports, certificates(examples, previous_successes))
    checked.update(replayed)
    chains = {} if args.no_chains else dependent_probes(
        content, coverage(rows, checked), applications, paths)
    if chains:
        chain_examples = {k: a["code"] for k, a in chains.items()}
        imports.update(a["module"] for a in chains.values())
        imports.update(a["premise_module"] for a in chains.values())
        chain_path = args.probes.with_stem(args.probes.stem + "-chains")
        checked.update(check_applications(imports, chain_examples, chain_path))
        applications.update(chains)
        examples.update(chain_examples)
    if args.certificates:
        clean = certificates(examples, [k for k in examples if k in checked])
        args.certificates.write_text(render(imports, clean)[0])
    methods = defaultdict(lambda: {"recipes": set(), "targets": set(), "wanted_by": set()})
    for key, a in applications.items():
        a["checked"] = key in checked
        for field in ("targets", "wanted_by"):
            a[field] = sorted(a[field])
        if a["checked"]:
            m = methods[a["theorem"]]
            m["recipes"].add(a["recipe"])
            for field in ("targets", "wanted_by"):
                m[field].update(a[field])
    progress = coverage(rows, checked)
    complete = [{"recipe": r["recipe"], "targets": r["targets"]} for r in progress
                if not r["remaining"] and not r["refuted"]]
    methods = [{"theorem": m, **{k: sorted(v) for k, v in vals.items()}}
               for m, vals in sorted(methods.items(), key=lambda e: (-len(e[1]["targets"]), e[0]))]
    report = dict(new_probes=len(fresh), new_signed_pairs=len({k[:2] for k in fresh}),
                  chain_probes=len(chains), prior_attempts=len(examples) - len(fresh) - len(chains),
                  rechecked_successes=len(replayed),
                  applications=list(applications.values()), methods=methods,
                  row_progress=progress, complete_gaps=complete)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(f"{len(checked)} compiled, {len(complete)} recipes have all missing literals")


if __name__ == "__main__":
    main()
