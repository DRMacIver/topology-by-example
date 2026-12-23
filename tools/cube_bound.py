"""Bound full cubes using every sign pattern. See notes/full-cubes/growth.md."""

import argparse
from dataclasses import replace
import json
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.cube_bound import Projections, denied_regime
from topology_by_example.full_cubes import contexts
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import extract_theory_cnf


def names(order, mask):
    return [p for i, p in enumerate(order) if mask >> i & 1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--state", type=Path,
                        help="bound each untried prefix of a tools/grow_cubes.py checkpoint")
    parser.add_argument("--above", type=int, default=0, help="stop once a branch cannot exceed this")
    parser.add_argument("--below", type=int, help="try sizes smaller than this")
    parser.add_argument("--common", action="store_true",
                        help="also intersect all selections of the maximum size")
    parser.add_argument("--warm", type=int, default=0, metavar="N",
                        help="first learn from N selections of size BELOW - 2")
    parser.add_argument("--limit", type=int, help="selections to try in each branch")
    parser.add_argument("--deny", action="append", default=[], metavar="PATTERN",
                        help="assume a model of ZFC without this pattern, e.g. '+t0 -radial'; "
                             "several patterns share one model")
    parser.add_argument("--seed", type=int, default=0)
    args = parser.parse_args()
    if args.warm and args.below is None:
        parser.error("--warm needs --below")
    content = load_content(study_manifests=False)
    theory = extract_theory_cnf(content)
    theory = replace(theory, zfc_clauses=irredundant_prefix(theory.zfc_clauses))
    # The other properties stay in the theory and are never selected.
    counted = sorted(content.counted_properties)
    branches = [([], counted)]
    if args.state:
        state = json.loads(args.state.read_text())
        if set(state["order"]) != set(counted):
            parser.error("the checkpoint has different properties")
        branches = [(names(state["order"], mask), names(state["order"], rest))
                    for mask, rest in state["stack"]]
    report = []
    regimes = list(contexts(content, theory))
    if args.deny:
        try:
            regimes.append(denied_regime(theory, args.deny))
        except ValueError as error:
            parser.error(str(error))
    with Projections(theory, regimes) as search:
        if args.warm:
            search.maximum(below=args.below - 1, limit=args.warm, common=True, seed=args.seed)
        for prefix, allowed in branches:
            r = search.maximum(prefix=prefix, allowed=allowed, above=args.above, below=args.below,
                               common=args.common, limit=args.limit, seed=args.seed)
            entry = {"prefix": prefix, "allowed": len(allowed), "upper": r.upper,
                     "proved": r.proved, "complete": r.complete, "full": r.full}
            if args.common and r.full:
                entry["common"] = sorted(set(r.full[0]).intersection(*r.full))
            report.append(entry)
        print(json.dumps({"properties": len(counted), "regimes": len(search.regimes),
                          "denied": args.deny, "rows": len(search.rows), "branches": report}, indent=2))


if __name__ == "__main__":
    main()
