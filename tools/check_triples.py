"""Replay the recipes for assignments to three forced properties.

See notes/full-cubes/forced-triples.md.
"""

import argparse
from itertools import combinations, product
import json
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.cube_recipes import additional_suppliers
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf

CERTIFICATE = Path(__file__).resolve().parents[1] / "notes/full-cubes/forced-triples.json"


def check(engine, certificate):
    """Return the assignments which the recipes do not realise, or raise on a bad list."""
    names = set(certificate["properties"])
    entries = {entry["recipe"]: entry["assignments"] for entry in certificate["recipes"]}
    if len(entries) != len(certificate["recipes"]):
        raise ValueError("repeated recipe")
    listed = [frozenset(a.items()) for rows in [*entries.values(), certificate["missing"]]
              for a in rows]
    valid = {frozenset(zip(props, signs, strict=True)) for props in combinations(sorted(names), 3)
             for signs in product((False, True), repeat=3)}
    if len(set(listed)) != len(listed) or not set(listed) <= valid:
        raise ValueError("the listed assignments are repeated or do not use three properties")
    return [(recipe, assignment)
            for recipe, row, _ in additional_suppliers(engine, list(entries))
            for assignment in entries[recipe]
            if any(row.get(p) is not sign for p, sign in assignment.items())]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path, nargs="?", default=CERTIFICATE)
    certificate = json.loads(parser.parse_args().certificate.read_text())
    content = load_content(study_manifests=False)
    with OperatorEngine(content, extract_theory_cnf(content)) as engine:
        failures = check(engine, certificate)
    for recipe, assignment in failures:
        print("not established:", recipe, assignment)
    if failures:
        raise SystemExit(1)
    count = sum(len(entry["assignments"]) for entry in certificate["recipes"])
    print(f"{count} assignments realised by {len(certificate['recipes'])} recipes; "
          f"{len(certificate['missing'])} listed as missing")


if __name__ == "__main__":
    main()
