"""Search for full ZFC projections or replay a short certificate. See notes/full-cubes."""

import argparse
from dataclasses import replace
from itertools import chain
import json
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.cube_recipes import (
    COMPACT_OPEN, additional_suppliers, correction_laws, group_laws, matrix, replay, replay_cover,
    replay_euler_matrix, replay_euler_split, suppliers,
)
from topology_by_example.finite_sums import HFPP, count_matrices, sum_laws
from topology_by_example.full_cubes import Frontier, Pool, contexts
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    action = parser.add_mutually_exclusive_group()
    action.add_argument("--replay", type=Path, help="verify a certificate without search")
    action.add_argument("--count-euler", type=Path, help="count a family of marked Euler sums")
    parser.add_argument("--split-with", type=Path, help="use a cube adding one axis to the family")
    parser.add_argument("--factor", action="append", default=[],
                        help="also try products of the original suppliers with this factor")
    parser.add_argument("--cover", nargs="+", metavar="RECIPE",
                        help="use extra summands to cover faces on preserved axes")
    parser.add_argument("--save", type=Path,
                        help="save a construction certificate, or the matrix with --count-euler")
    parser.add_argument("--expanded", action="store_true", help="include short compositions")
    parser.add_argument("--supplier", action="append", default=[], help="also replay this summand")
    parser.add_argument("--marked", action="store_true", help="also switch HFPP")
    parser.add_argument("--euler", action="store_true", help="with --marked, also switch Euler zero")
    parser.add_argument("--signed", action="store_true",
                        help="with --euler, use aspherical corrections and an Euler-zero marker")
    parser.add_argument("--group-base", type=Path,
                        help="reuse the group axes and markers of this certificate")
    parser.add_argument("--within", nargs="+", help="limit search to these sum coordinates")
    parser.add_argument("--require", nargs="+", default=[], help="grow this set of sum properties")
    parser.add_argument("--preserve", nargs="+", default=[], help="hold these sum properties neutral")
    parser.add_argument("--repeat", help="one product with an infinite discrete first factor "
                                         "for a compact-open group search")
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--restarts", type=int, default=16)
    parser.add_argument("--swaps", type=int, default=100)
    parser.add_argument("--nodes", type=int, default=0, help="branch-and-bound node budget")
    parser.add_argument("--grow", action="store_true",
                        help="grow witnessed prefixes with conflict pruning (default unlimited nodes)")
    parser.add_argument("--frontier", action="store_true", help="classify all possible additions")
    parser.add_argument("--pairs", action="store_true", help="bound extensions using pair conflicts")
    parser.add_argument("--exact-bound", action="store_true",
                        help="maximise the full SAT projection through this cube (can be exponential)")
    parser.add_argument("--samples", type=int, default=64, help="extra random rows per sign")
    parser.add_argument("--defer", type=Path, help="JSON list of property sets to park in the frontier")
    args = parser.parse_args()
    if args.euler and not args.marked:
        parser.error("--euler needs --marked")
    if args.signed and not args.euler:
        parser.error("--signed needs --euler")
    if args.count_euler and (args.frontier or args.cover):
        parser.error("--count-euler counts a family without selecting a particular cube")
    if (args.split_with and not args.count_euler) or (args.factor and not args.split_with):
        parser.error("--factor requires --split-with, which requires --count-euler")
    if (args.replay or args.count_euler) and (
            args.require or args.preserve or args.marked or args.expanded or args.supplier
            or args.repeat or args.within or args.group_base or args.grow):
        parser.error("replay takes its coordinates and recipes from the certificate")
    if args.group_base and (args.repeat or args.preserve or args.marked):
        parser.error("group markers use connected suppliers and their own neutral signs")
    if args.samples < 0 or (args.defer or args.pairs or args.exact_bound) and not args.frontier:
        parser.error("use nonnegative samples and --frontier for --defer, --pairs or --exact-bound")
    c = load_content(study_manifests=False)
    if c.problems:
        raise ValueError(c.problems)
    theory = extract_theory_cnf(c)
    theory = replace(theory, zfc_clauses=irredundant_prefix(theory.zfc_clauses))
    report = {}
    pool = None
    with OperatorEngine(c, theory) as engine:
        if args.count_euler:
            family = json.loads(args.count_euler.read_text())
            if args.split_with:
                cube = json.loads(args.split_with.read_text())
                axis, cases, inputs = replay_euler_split(engine, family, cube, args.factor)
                report["split"] = axis
            else:
                terms, inputs = replay_euler_matrix(engine, family)
                cases = (terms,)
            width = len(family["axes"])
            if args.save:
                args.save.write_text("".join(
                    f"{width} {len(rows)} 0\n" + "".join(row + "\n" for row in sorted(rows))
                    for rows in cases))
            counts = count_matrices([(rows, 0) for rows in cases], adaptive=True)
            print(json.dumps({**report, "sum_coordinates": width + bool(args.split_with),
                              "inputs": inputs, "terms": [len(r) for r in cases] if args.split_with
                              else len(cases[0]), "profiles": 4 * sum(counts)}, indent=2))
            return
        if args.replay:
            certificate = json.loads(args.replay.read_text())
        else:
            properties = args.within or sorted(c.counted_properties)
            if set(properties) - theory.var.keys():
                parser.error("unknown search property")
            groups = ()
            if args.group_base:
                template = json.loads(args.group_base.read_text())
                laws = group_laws(engine, template, properties)
                groups = template["group_axes"]
            else:
                laws = sum_laws(engine, properties)
                if COMPACT_OPEN in args.require + args.preserve and COMPACT_OPEN in properties:
                    laws[COMPACT_OPEN] = True
                elif args.repeat:
                    parser.error("--repeat needs --require or --preserve compact-open-homeo-group")
            if args.marked:
                laws = {p: v for p, v in laws.items() if p != HFPP and c.properties[p].lean_invariant}
            if args.euler:
                laws = correction_laws(engine, laws, signed=args.signed)
            if set(args.require + args.preserve) - laws.keys():
                parser.error("required and preserved properties must have the selected sum laws")
            if set(args.require).intersection(args.preserve):
                parser.error("a coordinate cannot be both required and preserved")
            preserve = {p: laws.pop(p) for p in dict.fromkeys(args.preserve)}
            sources = chain(suppliers(engine, args.expanded), additional_suppliers(engine, args.supplier))
            rows, labels = matrix(engine, laws, marked=args.marked, expanded=args.expanded,
                                  preserve=preserve, repeat=args.repeat, groups=groups, sources=sources,
                                  euler=args.euler, signed=args.signed)
            pool = Pool(tuple(laws), rows, marked=args.marked)
            search = pool.grow if args.grow else pool.search
            cube, visited, complete = search(required=args.require, seed=args.seed,
                                             restarts=args.restarts, swaps=args.swaps,
                                             nodes=None if args.grow and not args.nodes else args.nodes)
            certificate = cube.certificate(labels, marked=args.marked)
            if args.euler:
                certificate["euler"] = "signed" if args.signed else True
            if groups:
                certificate = dict(group_axes=groups, markers=template["markers"],
                                   changes=certificate["changes"])
            if preserve:
                certificate["preserve"] = list(preserve)
            report.update(columns=len(laws), inputs=len(rows), nodes=visited,
                          exhaustive_in_pool=complete)
        if args.cover:
            neutral, report["cover"] = replay_cover(engine, certificate, args.cover)
        else:
            neutral = replay(engine, certificate)
        report.update(dimension=len(neutral), profiles=1 << len(neutral),
                      neutral=neutral, certificate=certificate)
        if args.frontier:
            deferred = json.loads(args.defer.read_text()) if args.defer else []
            if not isinstance(deferred, list) or any(
                not isinstance(row, list) or not row or not set(row) <= theory.var.keys()
                for row in deferred
            ):
                parser.error("expected a list of nonempty lists of known properties")
            with Frontier(theory, contexts(c, theory)) as sat:
                if pool is not None:
                    report["sums"] = sat.extensions(pool, cube, laws, deferred)
                report["frontier"] = sat.probe(neutral, samples=args.samples, seed=args.seed,
                                               pairs=args.pairs, exact=args.exact_bound,
                                               properties=c.counted_properties)
                pending = report["frontier"]["pending"]
                parked = [p for p in pending if any(set(d) <= neutral.keys() | {p} for d in deferred)]
                report["frontier"]["deferred"] = parked
                report["frontier"]["pending"] = [p for p in pending if p not in parked]
    if args.save:
        args.save.write_text(json.dumps(certificate, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
