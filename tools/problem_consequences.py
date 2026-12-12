"""Find the consequences of either answer to a catalogue problem along checked relationships.

    uv run tools/problem_consequences.py work/relations.json

Implications, incompatibilities and exhaustive alternatives are binary clauses. The two
directions of each clause act on signed answers. Paths in the resulting graph explain every
reported consequence, including consequences reached by contraposition.
"""
from __future__ import annotations

import argparse
from topology_by_example.problem_links import consequences
import json
from pathlib import Path

from topology_by_example.yaml_load import safe_load_yaml

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("--records", type=Path, default=ROOT / "data/open-problems/solutions")
    args = parser.parse_args()
    records = {p.stem: safe_load_yaml(p.read_text())["resolution"] for p in args.records.glob("*.yaml")}
    print(json.dumps(consequences(json.loads(args.report.read_text()), records), indent=2))


if __name__ == "__main__":
    main()
