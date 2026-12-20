"""Report the frozen candidates witnessed by a registered space under given axioms."""
import argparse
import csv
from pathlib import Path

from topology_by_example.content import (
    axiom_closure, consistency_covered, load_content, space_requirements, space_row,
)
from topology_by_example.neighborhood import _row_bool_map


def matches(space, axioms):
    content = load_content(study_manifests=False)
    if content.problems:
        raise ValueError(content.problems)
    assumptions = axiom_closure(content, axioms)
    if not set(space_requirements(content, space)) <= assumptions:
        raise ValueError("Missing assumptions required by this space")
    if not consistency_covered(content, axioms):
        raise ValueError("Joint consistency is not recorded for these assumptions")
    row = space_row(content, space, axioms=assumptions)
    if row.contradictions:
        raise ValueError(row.contradictions)
    facts = _row_bool_map(row)
    with Path(__file__).with_name("targets.csv").open() as f:
        for target in csv.DictReader(f):
            signs = target["excluded_conjunction"].split()
            if all(facts.get(s.removeprefix("~")) == (not s.startswith("~")) for s in signs):
                yield int(target["rank"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("space")
    parser.add_argument("axioms", nargs="*")
    args = parser.parse_args()
    print(*matches(args.space, args.axioms))
