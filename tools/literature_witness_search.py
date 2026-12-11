"""Test existing counterexamples against one-space literature questions in Lean.

Run with a populated Lean cache:
  python tools/literature_witness_search.py --reserved work/reserved.txt --out work/literature

Add --controls to replay the source answers, including a constructed group.
The JSON report distinguishes a proof of the whole proposition (or its negation)
from a specialization to a witness. A specialization still needs a refutation
of its conclusion. A CONDITIONAL result names an additional unproved premise on
the extracted group. Hits are replayed as standalone signed declarations with
#print axioms. Printed-source fidelity and axiom review remain separate checks.
"""
import argparse
from collections import Counter
from dataclasses import dataclass
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
SOL = "TopologyByExample.OpenProblems.Solutions."
DOMAINS = {"cp-theory-function-spaces": "cp", "topological-groups": "group",
           "continua-dimension": "continuum"}


@dataclass(frozen=True)
class Witness:
    label: str
    domain: str
    module: str
    space: str
    terms: tuple[str, ...]
    refuters: tuple[str, ...]
    anchors: tuple[str, ...]
    setup: str = ""
    extra_premise: str = ""


CONTROLS = {"TBE-OP-4956": "countable-support-extension", "TBE-OP-0627": "sakai", "TBE-OP-3193": "ordinal-compactification",
            "TBE-OP-4576": "interval-group", "TBE-OP-1173": "plane-motion",
            "TBE-OP-1205": "double-sine", "TBE-OP-4204": "spiral-disc"}


WITNESSES = (
    Witness("sakai", "cp", "TbeOp0627", "(SakaiOrdinal.X φ)",
            ("SakaiOrdinal.realcompact φ", "TbeOp0627.lindelof_cp φ",
             "SakaiOrdinal.not_lindelof φ hφ"), ("exact SakaiOrdinal.not_lindelof φ hφ hc",),
            ("Lindelof", "Realcompact", "Metacompact"), "obtain ⟨φ, hφ⟩ := SakaiOrdinal.exists_height"),
    Witness("ordinal-compactification", "cp", "TbeOp3193", "(OnePoint OmegaOne)",
            ("CpOrdinal.isSigmaMetacompact_cpSpace", "CpOrdinal.isSigmaMetacompact_cpSpace_subset",
             "CpOrdinal.not_lindelofSpace_cpSpace"), ("exact CpOrdinal.not_lindelofSpace_cpSpace hc",),
            ("Lindelof", "Metacompact", "CpSpace", "AreTEquivalent")),
    Witness("countable-support-extension", "group", "CountableSupportExtension", "G",
            ("hgroup", "ht2", "hsep", "hfactor", "hext", "hnL"),
            ("apply hnL; let _ := hc; infer_instance", "exact hnL hc"),
            ("IsTopologicalGroup", "SeparableSpace", "topExtent", "Lindelof", "RFactorizableGroup"),
            "obtain ⟨G, instGroup, instTopology, hgroup, ht2, hsep, hfactor, hext, hnL⟩ := "
            "CountableSupportExtension.op4956; let _ := instGroup; let _ := instTopology; "
            "let _ := hgroup; let _ := ht2; let _ := hsep", "NormalSpace G"),
    Witness("plane-motion", "group", "TbeOp1173", "TbeOp1173.PlaneMotion",
            ("TbeOp1173.PlaneMotion.isTotallyMinimalGroup", "TbeOp1173.PlaneMotion.isMetabelianGroup",
             "TbeOp1173.PlaneMotion.isSolvableGroup", "TbeOp1173.PlaneMotion.not_isPrecompactGroup"),
            ("exact TbeOp1173.PlaneMotion.not_isPrecompactGroup hc",),
            ("IsTopologicalGroup", "IsPrecompactGroup", "IsSolvableGroup", "MinimalGroup")),
    Witness("double-sine", "continuum", "TbeOp1205", "(↥TbeOp1205.doubleSine)",
            ("TbeOp1205.isChainableContinuum", "TbeOp1205.isChainableContinuum.1",
             "TbeOp1205.isChainableContinuum.1.1"),
            ("apply TbeOp1205.not_exists_connected_nbhd; apply hc TbeOp1205.nearDiag "
             "<;> first | exact TbeOp1205.isOpen_nearDiag | exact TbeOp1205.diag_subset_nearDiag",),
            ("IsMetricContinuum", "IsContinuum", "Chainable", "Diagonal")),
    Witness("interval-group", "group", "TbeOp4576", "TbeOp4576.IntervalGroup",
            ("TbeOp4576.isBoundedGroup", "TbeOp4576.not_isBoundedFSINGroup"),
            ("exact TbeOp4576.not_isBoundedFSINGroup hc",), ("IsBounded", "IsTopologicalGroup", "FSIN")),
    Witness("spiral-disc", "continuum", "TbeOp4204", "TbeOp4204.X",
            ("TbeOp4204.isMetricContinuum_X", "TbeOp4204.isMetricContinuum_X.1",
             "⟨TbeOp4204.freeArc, TbeOp4204.isEmbedding_freeArc, TbeOp4204.freeArc_image_open⟩",
             "TbeOp4204.fixedSetProperty", "TbeOp4204.not_nonempty_homeomorph_circle"),
            ("exact TbeOp4204.not_nonempty_homeomorph_circle hc",),
            ("IsMetricContinuum", "IsContinuum", "FreeArc", "Circle", "IsMonotoneMap")),
)


def outer_parts(text, token):
    """Split top-level connectives, keeping nested functions and binders intact."""
    depth = 0
    start = 0
    for i, c in enumerate(text):
        if not depth and text.startswith(token, i):
            yield text[start:i].strip()
            start = i + len(token)
        if c in "([{⟨":
            depth += 1
        elif c in ")]}⟩":
            depth -= 1
    yield text[start:].strip()


def shape(body):
    """Recognise one explicit carrier and only inferred group/topology structures."""
    head, sep, rest = body.partition(",")
    m = re.fullmatch(r"([∀∃])\s*\((\w+) : Type\)\s*(.*)", head)
    if not sep or not m:
        return None
    quantifier, x, binders = m.groups()
    classes = rf"(?:Group|CommGroup|TopologicalSpace|MetricSpace) {x}"
    structures = rf"\[(?:\w+ : )?{classes}\]" if quantifier == "∀" else rf"\(_ : {classes}\)"
    if not re.fullmatch(rf"(?:{structures}\s*)+", binders):
        return None
    if quantifier == "∃":
        return "exists", binders.count("(")
    premises = 0
    for part in list(outer_parts(rest, "→"))[:-1]:
        if part.startswith(("∀", "∃", "let ", "fun ")):
            break
        premises += 1
    return "forall", premises


def catalogue_queries(problems, excluded, root):
    sources = {}
    scope = Counter()
    queries = []
    for item in problems:
        domain = DOMAINS.get(item["domain"])
        if not domain or item["id"] in excluded or item["provenance"] != "literature":
            continue
        scope[domain, "remaining_literature"] += 1
        if item["logical_type"] != "Type A (ZFC)":
            continue
        scope[domain, "zfc"] += 1
        path = root / item["lean_file"]
        if path not in sources:
            sources[path] = dict(re.findall(
                r"^def (\w+) : Prop :=\s*(.+?)(?=\n\s*\n|\Z)", path.read_text(), re.S | re.M))
        body = " ".join(sources[path].get(item["lean_name"].split(".")[-1], "").split())
        signature = shape(body)
        if not signature:
            continue
        scope[domain, "one_carrier"] += 1
        matching = [w for w in WITNESSES if w.domain == domain and any(a in body for a in w.anchors)]
        if matching:
            scope[domain, "matched"] += 1
        for w in matching:
            queries.append((item, w, signature))
    return queries, scope


def solver(w):
    terms = " | ".join("exact " + term for term in w.terms)
    return "first | infer_instance | " + terms


def existential_steps(witness, arity):
    parts = [witness.space] + ["inferInstance"] * arity + ["?_"]
    return ["refine ⟨" + ", ".join(parts) + "⟩",
            "repeat' first | (" + solver(witness) + ") | apply And.intro", "done"]


def specialize_step(witness, arity):
    return "have hc := h " + witness.space + (" (by " + solver(witness) + ")") * arity


def refutation(witness):
    return " | ".join("(" + tactic + ")" for tactic in witness.refuters)


def probe(item, witness, signature):
    pid, name = item["id"], item["lean_name"]
    direction, arity = signature
    tag = f"{pid} {witness.label}"
    setup = [witness.setup] if witness.setup else []
    if direction == "exists":
        steps = "".join("      " + line + "\n" for line in existential_steps(witness, arity))
        code = "example : True := by\n  classical\n" + "".join("  " + line + "\n" for line in setup)
        code += f'  first\n  | have _proof : {name} := by\n{steps}    trace "PROVED {tag}"\n    trivial\n'
        if witness.extra_premise:
            code += (f"  | have _conditional : {witness.extra_premise} → {name} := by\n"
                     f'      intro extra\n      let _ := extra\n{steps}    trace "CONDITIONAL {tag}"\n    trivial\n')
        return code + "  | trivial\n"
    # Each supplied argument is checked against the dependent type inferred for
    # this particular declaration, including its actual instance arguments.
    checks = refutation(witness)
    body = "".join("    " + line + "\n" for line in [*setup, specialize_step(witness, arity)])
    return (f"example (h : {name}) : True := by\n  classical\n  first\n  |\n" + body +
            f'    first\n    | have _refuted : False := by first | {checks}\n'
            f'      trace "REFUTED {tag}"\n      trivial\n'
            f'    | trace "SPECIALIZED {tag}"\n      trivial\n  | trivial\n')


def certificate(item, witness, signature):
    """Replay a hit as a declaration of the exact signed catalogue proposition."""
    direction, arity = signature
    name = f"checked{item['id'][-4:]}{witness.label.replace('-', '')}"
    goal = item["lean_name"]
    steps = [witness.setup] if witness.setup else []
    if direction == "exists":
        steps.extend(existential_steps(witness, arity))
    else:
        goal = "¬ " + goal
        steps.insert(0, "intro h")
        steps.extend([specialize_step(witness, arity), "first | " + refutation(witness)])
    return f"theorem {name} : {goal} := by\n  classical\n" + "".join(
        f"  {step}\n" for step in steps) + f"#print axioms {name}\n"


def check_file(path):
    run = subprocess.run(["lake", "env", "lean", str(path.resolve())], cwd=ROOT / "lean",
                         text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    path.with_suffix(".log").write_text(run.stdout)
    if run.returncode or "sorryAx" in run.stdout or "declaration uses 'sorry'" in run.stdout:
        raise RuntimeError(f"Lean failed; see {path.with_suffix('.log')}")
    return run.stdout


def run_batch(domain, queries, out):
    imports = {item["lean_module"] for item, _, _ in queries}
    imports.update(SOL + w.module for _, w, _ in queries)
    code = "".join(f"import {mod}\n" for mod in sorted(imports))
    code += "open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions\n"
    code += "set_option linter.unusedVariables false\n"
    code += "set_option linter.unreachableTactic false\nset_option linter.unusedTactic false\n"
    path = out / f"{domain}.lean"
    path.write_text(code + "\n".join(probe(*q) for q in queries))
    output = check_file(path)
    outcomes = [{"status": s, "id": i, "witness": w} for s, i, w in re.findall(
        r"^(PROVED|REFUTED|SPECIALIZED|CONDITIONAL) (TBE-OP-\d+) ([\w-]+)$", output, re.M)]
    hits = {(r["id"], r["witness"]) for r in outcomes if r["status"] in ("PROVED", "REFUTED")}
    if hits:
        replay = out / f"{domain}_certificates.lean"
        replay.write_text(code + "\n".join(certificate(item, w, sig) for item, w, sig in queries
                                          if (item["id"], w.label) in hits))
        check_file(replay)
    for row in outcomes:
        if row["status"] == "CONDITIONAL":
            row["additional_premise"] = next(w.extra_premise for w in WITNESSES if w.label == row["witness"])
    return outcomes


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reserved", type=Path, help="one pending problem ID per line")
    parser.add_argument("--controls", action="store_true", help="also verify the source answers")
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--domain", action="append", choices=list(DOMAINS.values()),
                        help="only check this domain (repeatable)")
    parser.add_argument("--limit", type=int, help="maximum witness probes per domain")
    args = parser.parse_args()
    if args.limit is not None and args.limit < 0:
        parser.error("--limit must be nonnegative")
    domains = list(dict.fromkeys(args.domain or DOMAINS.values()))
    args.out.mkdir(parents=True, exist_ok=True)
    records = json.loads((ROOT / "notes/open-problems-survey/catalogue.json").read_text())["problems"]
    excluded = {p.stem for p in (ROOT / "data/open-problems/solutions").glob("*.yaml")}
    if args.reserved:
        excluded.update(args.reserved.read_text().splitlines())
    records = [r for r in records if DOMAINS.get(r["domain"]) in domains]
    if args.controls:
        controls, _ = catalogue_queries([r for r in records if r["id"] in CONTROLS], set(), ROOT)
        results = run_batch("controls", controls, args.out)
        signed = {(p["id"], w.label): "PROVED" if shape[0] == "exists" else "REFUTED"
                  for p, w, shape in controls}
        found = {(r["id"], r["witness"]) for r in results
                 if r["status"] == signed[r["id"], r["witness"]]}
        expected = {(i, w) for i, w in CONTROLS.items() if any(r["id"] == i for r in records)}
        if missing := expected - found:
            raise RuntimeError(f"Failed calibration: {sorted(missing)}")
        print(f"Replayed {len(expected)} known answers", flush=True)
    queries, scope = catalogue_queries(records, excluded, ROOT)
    report = {}
    for domain in domains:
        batch = [q for q in queries if q[1].domain == domain][:args.limit]
        outcomes = run_batch(domain, batch, args.out) if batch else []
        counts = {k: n for (d, k), n in scope.items() if d == domain}
        counts.update(attempted=len(batch), **Counter(row["status"] for row in outcomes))
        report[domain] = {"counts": counts, "outcomes": outcomes,
                          "attempts": [(p["id"], w.label, *s) for p, w, s in batch]}
        print(domain, counts, flush=True)
    (args.out / "report.json").write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
