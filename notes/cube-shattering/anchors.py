"""Find a largest strong cube through each supplied model of the ZFC theory."""

import argparse
import json
from pathlib import Path

from pysat.examples.rc2 import RC2
from pysat.formula import WCNF

from search import check, describe
from topology_by_example.content import load_content
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import extract_theory_cnf


def largest_through(model, clauses):
    """Minimise fixed coordinates, using only the anchor's sign on each."""
    witnesses = {tuple(abs(x) for x in clause if x in model) for clause in clauses}
    if () in witnesses:
        raise ValueError("The assignment violates a clause")
    # A clause with only one true literal forces that literal into every
    # solution. Typically this leaves very few decisions for MaxSAT.
    fixed = {c[0] for c in witnesses if len(c) == 1}
    choices = sorted(c for c in witnesses if fixed.isdisjoint(c))
    if choices:
        w = WCNF()
        for c in choices:
            w.append(list(c))
        for i in sorted(set().union(*choices)):
            w.append([-i], weight=1)
        with RC2(w) as solver:
            fixed.update(x for x in solver.compute() if x > 0)
    return {x for x in model if abs(x) in fixed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("models", type=Path, help="one JSON object per line with true and free lists")
    args = parser.parse_args()
    theory = extract_theory_cnf(load_content(study_manifests=False))
    names = theory.all_props
    properties = set(names)
    clauses = irredundant_prefix(theory.zfc_clauses)
    with args.models.open(encoding="utf-8") as rows:
        for number, line in enumerate(rows, 1):
            row = json.loads(line)
            true = set(row["true"])
            if row["free"] or not true <= properties or (
                "false" in row and set(row["false"]) != properties - true
            ):
                raise ValueError(f"Expected a complete assignment on line {number}")
            model = {i if p in true else -i for i, p in enumerate(names, 1)}
            fixed = largest_through(model, clauses)
            check(len(names), theory.zfc_clauses, fixed)
            print(json.dumps(describe(names, fixed)))


if __name__ == "__main__":
    main()
