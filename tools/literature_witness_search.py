"""Rank possible witnesses by the form of the catalogue statement."""
import argparse
from collections import Counter
from dataclasses import dataclass
import json
from pathlib import Path
import re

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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reserved", type=Path, help="one pending problem ID per line")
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
    queries, scope = catalogue_queries(records, excluded, ROOT)
    report = {}
    for domain in domains:
        batch = [q for q in queries if q[1].domain == domain][:args.limit]
        counts = {k: n for (d, k), n in scope.items() if d == domain}
        counts.update(candidates=len(batch))
        report[domain] = {"counts": counts, "checked": False,
                          "attempts": [(p["id"], w.label, *s) for p, w, s in batch]}
        print(domain, counts, flush=True)
    (args.out / "report.json").write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
