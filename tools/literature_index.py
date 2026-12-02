# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Validate and search unformalised textbook claims without admitting them as facts."""
from __future__ import annotations

import argparse
from collections import Counter
import json
from pathlib import Path
import re
import sys
import unicodedata

import yaml

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_INDEX = ROOT / "notes/literature-index/entries"
DEFAULT_PLAN = ROOT / "notes/literature-index/coverage-plan.json"
KINDS = {"existence", "implication", "nonexistence", "equivalence", "construction",
         "independence", "open-question"}
FORMAT = "topology-literature-index-parcel-v1"


def vocabulary(path=None):
    records = yaml.safe_load((path or ROOT / "data/sources/pi-base/properties.yaml").read_text())
    return {record["uid"]: record for record in records}


def normalize(name):
    return re.sub(r"[^a-z0-9]", "", unicodedata.normalize("NFKD", name).encode(
        "ascii", "ignore").decode().lower())


def parse_query(text, properties):
    aliases = {}
    for pid, prop in properties.items():
        for name in [pid, prop["name"], *prop.get("aliases", [])]:
            aliases.setdefault(normalize(name), set()).add(pid)
    answer = set()
    for token in filter(None, (s.strip() for s in text.split(","))):
        negative = token.startswith(("~", "!"))
        name = token[1:].strip() if negative else token
        if re.fullmatch(r"[Pp]\d+", name):
            name = "P" + name[1:].zfill(6)
        choices = aliases.get(normalize(name), set())
        if len(choices) != 1:
            reason = "ambiguous: " + ", ".join(sorted(choices)) if choices else "unknown"
            raise ValueError(f"property {token!r} is {reason}; use an exact π-Base ID")
        answer.add(("~" if negative else "") + next(iter(choices)))
    if any(opposite(x) in answer for x in answer):
        raise ValueError("query contains both signs of a property")
    return answer


def opposite(literal):
    return literal[1:] if literal.startswith("~") else "~" + literal


def valid_page_range(value):
    return (isinstance(value, list) and len(value) == 2
            and all(type(x) is int and x > 0 for x in value) and value[0] <= value[1])


def validate_parcel(data, properties):
    errors = []
    if not isinstance(data, dict) or data.get("format") != FORMAT:
        return ["invalid parcel format"]
    if not all(isinstance(data.get(k), str) and data[k] for k in ("task", "source")):
        errors.append("task and source must be nonempty strings")
    coverage = data.get("coverage")
    if not isinstance(coverage, list) or not coverage:
        errors.append("coverage must contain the inspected units")
        coverage = []
    units, page_ranges = set(), {}
    for unit in coverage:
        if not isinstance(unit, dict):
            errors.append("invalid coverage record")
            continue
        name = unit.get("unit")
        if not isinstance(name, str) or not name or name in units:
            errors.append("missing or duplicate coverage unit")
        units.add(name)
        if unit.get("status") not in {"read", "screened", "unavailable"}:
            errors.append(f"{name}: invalid coverage status")
        for key in ("title", "locator", "notes"):
            if not isinstance(unit.get(key), str):
                errors.append(f"{name}: missing coverage {key}")
        if "pdf_pages" in unit:
            if not valid_page_range(unit["pdf_pages"]):
                errors.append(f"{name}: invalid coverage PDF range")
            else:
                page_ranges[name] = unit["pdf_pages"]
    entries = data.get("entries")
    if not isinstance(entries, list):
        errors.append("entries must be a list")
        entries = []
    ids = set()
    for entry in entries:
        if not isinstance(entry, dict):
            errors.append("invalid entry")
            continue
        eid = entry.get("id", "<missing>")
        if not isinstance(eid, str) or not eid or eid in ids:
            errors.append("missing or duplicate entry id")
        ids.add(eid)
        for key in ("unit", "locator", "title", "statement", "mapping_notes", "evidence_notes"):
            if not isinstance(entry.get(key), str) or (key in {"locator", "title", "statement"}
                                                       and not entry[key].strip()):
                errors.append(f"{eid}: missing {key}")
        if entry.get("unit") not in units:
            errors.append(f"{eid}: unit absent from coverage")
        if entry.get("source") != data.get("source"):
            errors.append(f"{eid}: source differs from parcel")
        if entry.get("kind") not in KINDS:
            errors.append(f"{eid}: invalid kind")
        for key in ("properties", "requires", "ensures"):
            values = entry.get(key)
            if not isinstance(values, list) or not all(isinstance(x, str) for x in values):
                errors.append(f"{eid}: {key} must be a literal list")
                continue
            if len(set(values)) != len(values):
                errors.append(f"{eid}: duplicate {key} literal")
            for literal in values:
                if literal.removeprefix("~") not in properties:
                    errors.append(f"{eid}: unknown literal {literal}")
                if opposite(literal) in values:
                    errors.append(f"{eid}: contradictory {key}")
        if entry.get("kind") == "construction" and any(
                entry.get(key) for key in ("properties", "requires", "ensures")):
            errors.append(f"{eid}: multi-space construction logic must remain in prose")
        for key in ("assumptions", "conditions", "primary_references"):
            if not isinstance(entry.get(key), list) or not all(
                    isinstance(x, str) for x in entry[key]):
                errors.append(f"{eid}: {key} must be a string list")
        if entry.get("mapping") not in {"complete", "partial", "unmapped"}:
            errors.append(f"{eid}: invalid mapping status")
        if entry.get("source_treatment") not in {"proved", "stated", "cited", "exercise", "historical-open"}:
            errors.append(f"{eid}: invalid source treatment")
        if entry.get("evidence") not in {"text-checked", "image-checked", "needs-check"}:
            errors.append(f"{eid}: invalid evidence")
        if entry.get("review") not in {"unreviewed", "checked", "corrected", "needs-review"}:
            errors.append(f"{eid}: invalid review status")
        if entry.get("review") != "unreviewed" and not entry.get("review_notes"):
            errors.append(f"{eid}: reviewed entries need review notes")
        if entry.get("evidence") == "needs-check" and not entry.get("evidence_notes"):
            errors.append(f"{eid}: uncertain evidence needs an explanation")
        if "pdf_pages" in entry:
            if not valid_page_range(entry["pdf_pages"]):
                errors.append(f"{eid}: invalid PDF range")
            elif entry.get("unit") in page_ranges:
                first, last = page_ranges[entry["unit"]]
                if (not first <= entry["pdf_pages"][0] <= entry["pdf_pages"][1] <= last
                        and not entry.get("locator_notes")):
                    errors.append(f"{eid}: PDF range outside covered unit")
    if re.search(r"(?:references/|work/refs/|file://)", json.dumps(data)):
        errors.append("local reference paths must not appear in the index")
    return errors


def load_index(directory, properties):
    parcels, entries, ids, units = [], [], set(), set()
    paths = [directory] if directory.is_file() else sorted(directory.glob("*.json"))
    if not paths:
        raise ValueError("no index parcels found")
    for path in paths:
        data = json.loads(path.read_text())
        errors = validate_parcel(data, properties)
        if errors:
            raise ValueError(f"{path.name}: " + "; ".join(errors))
        for entry in data["entries"]:
            if entry["id"] in ids:
                raise ValueError(f"duplicate global entry id {entry['id']}")
            ids.add(entry["id"])
            entries.append(entry)
        for unit in data["coverage"]:
            key = data["source"], unit["unit"]
            if key in units:
                raise ValueError(f"duplicate coverage for {key}")
            units.add(key)
        parcels.append(data)
    return parcels, entries


def match(entry, query, *, expanded_properties=None):
    """Retrieve single-source leads; never chain claims or assert a decision."""
    properties = set(entry["properties"] if expanded_properties is None else expanded_properties)
    requires, ensures = set(entry["requires"]), set(entry["ensures"])
    mentioned = properties | requires | ensures
    overlap = len(query & mentioned)
    kind = entry["kind"]
    relation, rank = "related", 3
    if kind == "existence":
        if any(opposite(x) in properties for x in query):
            return None
        if query and query <= properties:
            relation, rank = "witness-lead", 0
    elif kind == "nonexistence":
        if properties and properties <= query:
            relation, rank = "obstruction-lead", 0
    elif kind in {"implication", "equivalence"}:
        directions = [(requires, ensures)]
        if kind == "equivalence":
            directions.append((ensures, requires))
        for premises, conclusions in directions:
            # An empty mapped antecedent may stand for an entirely unmapped
            # condition, rather than a statement about every space.
            if not premises and entry["mapping"] != "complete":
                continue
            if conclusions and premises <= query:
                if any(opposite(x) in query for x in conclusions):
                    relation, rank = "obstruction-lead", 0
                    break
                if premises or query & conclusions:
                    relation, rank = "consequence-lead", min(rank, 1)
    elif kind == "open-question" and overlap:
        relation, rank = "historical-question", 2
    elif kind == "independence" and query and query <= properties:
        relation, rank = "independence-reference", 1
    if query and not overlap and rank == 3:
        return None
    if (relation in {"obstruction-lead", "consequence-lead"}
            and kind in {"implication", "equivalence"}
            and (entry["conditions"] or entry["mapping"] != "complete")):
        relation, rank = "qualified-" + relation, max(rank, 1)
    if entry["review"] == "needs-review" or entry["evidence"] == "needs-check":
        relation, rank = "uncertain-reference", max(rank, 2)
    return {"relation": relation, "rank": rank, "matching_literals": sorted(query & mentioned),
            "missing_query_literals": sorted(query - mentioned),
            "qualifications": {
                "assumptions": entry["assumptions"], "conditions": entry["conditions"],
                "mapping": entry["mapping"], "evidence": entry["evidence"], "review": entry["review"]},
            "entry": entry}


def search(entries, query, *, text="", source=None, expand_witness=None):
    found = []
    for entry in entries:
        if source and entry["source"] != source:
            continue
        if text and text.casefold() not in json.dumps(entry, ensure_ascii=False).casefold():
            continue
        expanded, inferences = None, []
        if expand_witness is not None and entry["kind"] == "existence":
            expanded, inferences = expand_witness(entry["properties"])
        result = match(entry, query, expanded_properties=expanded)
        if result is not None:
            result["retrieval_inferences"] = inferences
            found.append(result)
    return sorted(found, key=lambda r: (r["rank"], -len(r["matching_literals"]),
                                       r["entry"]["source"], r["entry"]["id"]))


def witness_expander():
    """Use the attributed snapshot only to retrieve weaker witness signatures.

    A conflicting snapshot deduction does not erase an entry or change its source
    claim. All introduced literals retain their source theorem IDs.
    """
    sys.path.insert(0, str(ROOT / "src"))
    from topology_by_example.pibase import load_pibase
    layer = load_pibase(ROOT / "data/sources/pi-base")
    cache = {}

    def expand(literals):
        key = tuple(sorted(literals))
        if key not in cache:
            given = {x.removeprefix("~"): not x.startswith("~") for x in literals}
            from topology_by_example.pibase import deduce
            deduction = deduce(layer.theorem_list(), given)
            if not deduction.ok:
                cache[key] = (set(literals), [{"warning": "signature conflicts with the π-Base snapshot; no retrieval expansion applied"}])
            else:
                expanded = {(str("" if value else "~") + prop) for prop, value in deduction.values.items()}
                added = [{"literal": literal, "source": "pi-base", "theorems": list(
                    deduction.proof([literal.removeprefix("~")]).theorems)}
                    for literal in sorted(expanded - set(literals))]
                cache[key] = (expanded, added)
        return cache[key]
    return expand


def statistics(parcels, entries):
    return {"entries": len(entries), "sources": dict(Counter(e["source"] for e in entries)),
            "mapped_properties": len({literal.removeprefix("~") for e in entries
                                      for key in ("properties", "requires", "ensures")
                                      for literal in e[key]}),
            "conditional_entries": sum(bool(e["assumptions"]) for e in entries),
            "kinds": dict(Counter(e["kind"] for e in entries)),
            "coverage": dict(Counter(u["status"] for p in parcels for u in p["coverage"])),
            "reviews": dict(Counter(e["review"] for e in entries)),
            "uncertain_entries": sum(e["evidence"] == "needs-check" for e in entries),
            "formal_status": "unformalised source claims; no verified results are added"}


def coverage_report(parcels, plan):
    """Compare inspected units with the declared scope, retaining unavailable units."""
    expected = {(source, unit["unit"]): unit["task"]
                for source, units in plan["sources"].items() for unit in units}
    actual = {(parcel["source"], unit["unit"]): (parcel["task"], unit["status"])
              for parcel in parcels for unit in parcel["coverage"]}
    unexpected = [list(key) for key in actual if key not in expected]
    wrong_task = [list(key) for key, (task, _) in actual.items()
                  if key in expected and expected[key] != task]
    sources = {}
    for source in plan["sources"]:
        units = {unit for src, unit in expected if src == source}
        completed = {unit for (src, unit), (_, status) in actual.items()
                     if src == source and status in {"read", "screened"}} & units
        sources[source] = {"expected": len(units), "screened_or_read": len(completed),
                           "remaining": sorted(units - completed)}
    return {"sources": sources, "unexpected_units": unexpected, "wrong_task": wrong_task,
            "complete": not unexpected and not wrong_task and all(
                not item["remaining"] for item in sources.values())}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=["check", "stats", "coverage", "find"])
    parser.add_argument("--index", type=Path, default=DEFAULT_INDEX)
    parser.add_argument("--query", default="", help="comma-separated signed π-Base IDs or names")
    parser.add_argument("--text", default="", help="substring in statement, citation or other metadata")
    parser.add_argument("--source")
    parser.add_argument("--plan", type=Path, default=DEFAULT_PLAN)
    parser.add_argument("--complete", action="store_true", help="require all planned units to have been screened or read")
    parser.add_argument("--direct", action="store_true", help="match only recorded literals; omit π-Base witness-signature expansion")
    parser.add_argument("--limit", type=int, default=20)
    parser.add_argument("--format", choices=["text", "json"], default="text")
    args = parser.parse_args(argv)
    try:
        if args.limit < 1:
            raise ValueError("limit must be positive")
        properties = vocabulary()
        parcels, entries = load_index(args.index, properties)
        if args.command == "coverage" or args.complete:
            coverage = coverage_report(parcels, json.loads(args.plan.read_text()))
            if args.complete and not coverage["complete"]:
                raise ValueError("coverage is incomplete or differs from the plan; run coverage for details")
            if args.command == "coverage":
                print(json.dumps(coverage, indent=2, ensure_ascii=False))
                return 0
        if args.command != "find":
            print(json.dumps(statistics(parcels, entries), indent=2, ensure_ascii=False))
            return 0
        query = parse_query(args.query, properties)
        results = search(entries, query, text=args.text, source=args.source,
                         expand_witness=witness_expander() if query and not args.direct else None)
        if args.format == "json":
            print(json.dumps({"status": "unformalised-reference-leads", "query": sorted(query),
                              "total": len(results), "results": results[:args.limit]}, indent=2, ensure_ascii=False))
        else:
            print(f"{len(results)} unformalised reference leads; showing {min(len(results), args.limit)}.")
            print("Check every cited source and qualification; this is not a mathematical decision.")
            for result in results[:args.limit]:
                entry = result["entry"]
                print(f"\n[{result['relation']}] {entry['id']}: {entry['title']}")
                print(f"  {entry['source']}, {entry['unit']}, {entry['locator']}")
                print("  " + entry["statement"])
                print("  Assumptions: " + ("; ".join(entry["assumptions"]) or "none recorded (ZFC claim)"))
                if entry["conditions"]:
                    print("  Other hypotheses: " + "; ".join(entry["conditions"]))
                if result["retrieval_inferences"]:
                    for inference in result["retrieval_inferences"]:
                        if "warning" in inference:
                            print("  Retrieval warning: " + inference["warning"])
                        elif inference["literal"] in query:
                            print(f"  Retrieval: {inference['literal']} via unformalised π-Base "
                                  + ", ".join(inference["theorems"]) + " (disable with --direct).")
                print("  Source treatment: " + entry["source_treatment"])
                print(f"  Mapping: {entry['mapping']}; evidence: {entry['evidence']}; review: {entry['review']}")
                for key, label in (("mapping_notes", "Mapping notes"),
                                   ("evidence_notes", "Evidence notes"), ("review_notes", "Review notes")):
                    if entry.get(key):
                        print(f"  {label}: {entry[key]}")
        return 0
    except (OSError, ValueError, KeyError, TypeError, yaml.YAMLError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    sys.exit(main())
