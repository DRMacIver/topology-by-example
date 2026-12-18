"""Find transfers between generated existence questions using the canonical property theory.

    uv run tools/row_transfers.py

Each suggested transfer still needs a Lean proof. A positive source supplies a witness
to every weaker row. A negative source excludes every stronger row.
"""
from pathlib import Path
import json
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from solution_witness_search import catalogue_targets
from topology_by_example.content import load_content
from topology_by_example.frontier import Theory
from topology_by_example.yaml_load import safe_load_yaml


def row_catalogue(content):
    catalogue = ROOT / "notes/open-problems-survey/catalogue.json"
    directory = ROOT / "data/open-problems/solutions"
    rows, _, _ = catalogue_targets(content, json.loads(catalogue.read_text())["problems"])
    records = {pid: _resolution(safe_load_yaml(path.read_text())) for pid in rows
               if (path := directory / f"{pid}.yaml").exists()}
    return rows, records


def _resolution(record):
    """The resolution of a solution record, with or without a list of `awards`."""
    if "resolution" in record:
        return record["resolution"]
    kinds = [a.get("resolution") for a in record.get("awards", [])]
    for kind in ("proved", "disproved"):
        if kind in kinds:
            return kind
    return kinds[-1] if kinds else None


def recorded_profiles(content, rows, records):
    """Expand the signed properties of each proved witness, including anonymous witnesses."""
    theory = Theory(content)
    try:
        for pid in sorted(records):
            if records[pid] != "proved":
                continue
            facts = rows[pid]
            if not theory.consistent(facts):
                raise ValueError(f"Canonical theory contradicts recorded witness {pid}")
            yield pid, {(p, v) for p in content.properties for v in (True, False)
                        if theory.entails(facts, [(p, v)])}
    finally:
        theory.close()


def transfers(content, rows, records):
    goals = {pid: set(facts) for pid, facts in rows.items() if pid not in records}
    positives = dict(recorded_profiles(content, rows, records))
    suggestions = [{"source": a, "target": b, "resolution": "proved"}
                   for a, facts in positives.items() for b, wanted in goals.items() if wanted <= facts]
    theory = Theory(content)
    try:
        for b, wanted in goals.items():
            if not theory.consistent(wanted):
                suggestions.append({"source": "canonical theory", "target": b, "resolution": "disproved"})
            else:
                for a, status in records.items():
                    if status == "disproved" and theory.entails(wanted, rows[a]):
                        suggestions.append({"source": a, "target": b, "resolution": "disproved"})
    finally:
        theory.close()
    return {"unverified": True, "proved_sources": len(positives),
            "disproved_sources": sum(v == "disproved" for v in records.values()),
            "open_rows": len(goals), "transfers": suggestions}


if __name__ == "__main__":
    content = load_content()
    print(json.dumps(transfers(content, *row_catalogue(content)), indent=2))
