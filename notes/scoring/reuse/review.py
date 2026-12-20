"""Reproduce the reuse review from the repository root. No Lean or catalogue writes."""

import argparse
import ast
import csv
from dataclasses import replace
import json
from pathlib import Path
import re

from pysat.solvers import Solver

from topology_by_example.content import (
    axiom_closure, evaluate, load_content, parse_expr, space_row,
)
from topology_by_example.profile_dag import (
    OperatorEngine, discover_symbolic_reductions, exact_model_count, extract_theory_cnf,
    has_pyganak, precompute_space_rows,
)
from topology_by_example.reconstruction import catalogue_targets
from topology_by_example.scoring import load_bounds_history
from topology_by_example.study_replay import replay


def sum_laws(engine, theory):
    """Map each nonconstant AND/OR column to its neutral value, assuming nonempty inputs."""
    op = engine.operators["sum"]
    solver = engine._solver("sum")
    empty = theory.var["empty-space-property"]
    guard = [-op.var_for(role, empty) for role in ("arg1", "arg2")]

    def possible(*lits):
        return solver.solve(assumptions=guard + list(lits))

    assert possible() and not possible(op.var_for("result", empty))
    laws = {}
    for prop, var in theory.var.items():
        a, b, z = (op.var_for(role, var) for role in ("arg1", "arg2", "result"))
        if possible(z) and possible(-z):
            for d in (1, -1):
                if (not possible(d*a, d*b, -d*z) and not possible(-d*a, d*z)
                        and not possible(-d*b, d*z)):
                    assert prop not in laws
                    laws[prop] = d == 1
    return laws


def recipes(content):
    extra = {}
    replays = {}
    for key, study in content.slices.items():
        if not study.sparse or not study.sparse.witnesses_path:
            continue
        # Checks transitive space requirements, operator arities and all selected patterns.
        r = replays[key] = replay(content, study)
        print(key, len(r.candidates), len(r.unconditional), len(r.conditional), len(r.missing))
        for witness in study.sparse.manifest["witnesses"]:
            recipe = witness["recipe"]
            if "(" in recipe and recipe not in extra:
                row = evaluate(content, parse_expr(recipe))
                assert not row.contradictions
                assert all(d.status == "lean" for d in row.derivations.values())
                extra[recipe] = dict(row.values)
    return extra, replays


def complete_forced_values(theory, pool):
    """For each distinct partial assignment, add only literals true in all its models."""
    cache = {}
    result = {}
    added = 0
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as solver:
        for name, row in pool.items():
            key = tuple(sorted(theory.lit(*a) for a in row.items()))
            if key not in cache:
                assumptions = list(key)
                assert solver.solve(assumptions=assumptions)
                model = solver.get_model()
                rest = {model[v-1] for p, v in theory.var.items() if p not in row}
                new = dict(row)
                while rest:
                    lit = rest.pop()
                    if solver.solve(assumptions=assumptions + [-lit]):
                        # Every other literal reversed by this model is undetermined too.
                        rest.intersection_update(solver.get_model())
                    else:
                        new[theory.all_props[abs(lit)-1]] = lit > 0
                        assumptions.append(lit)
                        added += 1
                cache[key] = new
            result[name] = cache[key]
    print("Distinct rows and additional forced literals", len(cache), added)
    return result


def matrices(out, laws, named, extra, theory):
    keep = next(s.all_props.semilattice_keep for s in load_bounds_history(
        "data/bounds-history/snapshots.yaml") if s.commit == "5fac2c6ac")
    joint = [p for p in laws if p not in ("h-space", "cardinality-less-than-c")]
    combined = named | extra
    print("Eligible named spaces and complete cases",
          sum(v.get("empty-space-property") is False for v in named.values()),
          sum(v.get("empty-space-property") is False and v.keys() >= set(keep)
              for v in named.values()))

    def write(name, pool, props, *, marker=False, complete=False):
        vectors = set()
        for row in pool.values():
            if row.get("empty-space-property") is not False:
                continue
            if marker and not (row.get("connected") or row.get("totally-disconnected")):
                continue
            v = "".join("?" if p not in row else "0" if row[p] == laws[p] else "1"
                        for p in props)
            if complete and "?" in v:
                continue
            if marker:
                good = (row.get("connected") and row.get("subsingleton") is False
                        and row.get("homeomorphism-fixed-point-property"))
                v += "1" if good else "0"
            vectors.add(v)
        print(name, len(props), len(vectors))
        with (out / (name + ".input")).open("w") as stream:
            print(len(props) + int(marker), len(vectors), int(marker), file=stream)
            print(*sorted(vectors), sep="\n", file=stream)

    write("base", named, keep, complete=True)
    write("partial", named, keep)
    write("all", named, laws)
    write("extended", combined, laws)
    write("joint", combined, joint)
    write("hfpp", combined, joint, marker=True)
    forced = complete_forced_values(replace(theory, zfc_clauses=slim(theory.zfc_clauses)), combined)
    write("strong", forced, joint)
    write("stronghfpp", forced, joint, marker=True)


def operator_cuts(engine, theory):
    # Each line lists a forbidden input. Check against the entire operator relation.
    cuts = {}
    for i, line in enumerate(Path(__file__).with_name("operator-inputs.txt").read_text().splitlines()):
        name, *terms = line.split()
        assert engine.operators[name].arity == 1
        premises = [theory.lit(p.lstrip("~"), not p.startswith("~")) for p in terms]
        assert not engine._solver(name).solve(assumptions=premises)
        cuts[f"{name}/{i}"] = tuple(-l for l in premises)
    return cuts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("out", type=Path)
    parser.add_argument("--harvest", type=Path, help="also audit upper bounds with lean_index harvest JSON")
    parser.add_argument("--global-count", action="store_true", help="slow exact baseline #SAT")
    parser.add_argument("--price", action="store_true", help="count exclusions in disjoint parts")
    args = parser.parse_args()
    if args.price and not args.harvest:
        parser.error("--price needs --harvest")
    if (args.price or args.global_count) and not has_pyganak():
        parser.error("use a Python environment with pyganak for global counts")
    args.out.mkdir(parents=True, exist_ok=True)
    content = load_content()
    assert not content.problems
    theory = extract_theory_cnf(content)
    rows = precompute_space_rows(content)
    named = {s: v for s, zfc, v in rows if zfc}
    assert all(d.status == "lean" for s, _, _ in rows for d in space_row(content, s).derivations.values())
    print("Properties, spaces, unconditional, signed values, ZFC clauses", theory.nvars,
          len(rows), len(named), sum(len(r) for _, _, r in rows), len(theory.zfc_clauses))
    with OperatorEngine(content, theory) as engine:
        laws = sum_laws(engine, theory)
        assert all(content.properties[p].lean_invariant for p in laws)
        print("Sum columns", len(laws), "OR", [p for p, neutral in laws.items() if not neutral])
        cuts = operator_cuts(engine, theory)
        print("Symbolic reductions", len(discover_symbolic_reductions(
            engine, theory.all_props, count_collapsed=False)))
    extra, replays = recipes(content)
    print("Compound recipes", len(extra))
    matrices(args.out, laws, named, extra, theory)
    if args.harvest:
        audit(args, content, theory, rows, named, extra, replays, cuts)
    if args.global_count:
        reduced = replace(theory, zfc_clauses=slim(theory.zfc_clauses))
        print("Global ZFC", reduced.count_zfc())
        print("Global conditional intersection", reduced.count_all_conditional_union())


def slim(clauses):
    """Keep clauses unless already implied by earlier ones, preserving all models."""
    kept = []
    with Solver(name="g4") as solver:
        for clause in sorted(clauses, key=lambda f: (len(f), f)):
            if solver.solve(assumptions=[-lit for lit in clause]):
                solver.add_clause(clause)
                kept.append(clause)
    return tuple(kept)


def reduce_group(base, group):
    """Inclusion-irredundant for this order, with no claim of minimum size."""
    with Solver(name="g4", bootstrap_with=base) as solver:
        keep = {k: c for k, c in group.items() if solver.solve(assumptions=[-l for l in c])}
    for key, clause in list(keep.items()):
        other = tuple(c for k, c in keep.items() if k != key)
        with Solver(name="g4", bootstrap_with=base + other) as solver:
            if not solver.solve(assumptions=[-l for l in clause]):
                del keep[key]
    return keep


def finite(theory):
    """Interpret the finite T0 clauses on the canonical alphabet plus the size-one bit."""
    root = Path("lean/TopologyByExample")
    bundle = (root / "Slices/FiniteT0/BundlePart04.lean").read_text()
    slugs = bundle.split("def Property.slug")[1].split("/--")[0]
    props = re.findall(r'=> "([a-z0-9-]+)"', slugs)
    props[2:4] = ["empty-space-property", "size-one"]
    source = (root / "Wip/FiniteT0FullUpperBound.lean").read_text()
    raw = source.split("def fullClauses")[1].split(":=")[1].split("/--")[0]
    clauses = ast.literal_eval(raw.strip().replace("true", "True").replace("false", "False"))
    assert len(props) == 32 and len(clauses) == 83
    one = theory.nvars + 1
    ids = [one if p == "size-one" else theory.var[p] for p in props]
    mapped = tuple(tuple(ids[i] if v else -ids[i] for i, v in cl) for cl in clauses)
    e, s = theory.var["empty-space-property"], theory.var["subsingleton"]
    ground = (theory.zfc_clauses + tuple(theory.ambient_units(["finite", "t0"]))
              + ((-one, -e), (-one, s), (one, e, -s)))
    with Solver(name="g4", bootstrap_with=ground) as solver:
        print("Missing finite clauses", [i for i, cl in enumerate(mapped)
                                         if solver.solve(assumptions=[-l for l in cl])])
    for tag, cnf in [("before", ground), ("after", ground + mapped)]:
        # The extra bit is uniquely determined, so it cannot multiply the row count.
        words, total = set(), 0
        with Solver(name="g4", bootstrap_with=cnf) as solver:
            for model in solver.enum_models():
                words.add(tuple(model[i-1] > 0 for i in ids))
                total += 1
        print("Finite T0", tag, len({w[:22] + w[-1:] for w in words}), len(words), total)


def project(study, pool):
    return {sum(row[p] << i for i, p in enumerate(study.properties)): key
            for key, row in pool.items() if row.keys() >= set(study.properties)
            and all(row.get(p.lstrip("~")) == (not p.startswith("~")) for p in study.ambient)}


def audit(args, content, theory, rows, named, extra, replays, cuts):
    ex, cells, records, _ = catalogue_targets(content)
    resolutions = {k: r.resolution for k, r in records.items()}
    missing = {}
    for key, (space, prop) in cells.items():
        if resolutions.get(key) in ("proved", "disproved") and space in named:
            truth = resolutions[key] == "proved"
            if prop not in named[space]:
                missing[key] = space, prop, truth
            else:
                assert named[space][prop] == truth
    positive = {k: dict(f) for k, f in ex.items() if resolutions.get(k) == "proved"}
    with Solver(name="g4", bootstrap_with=theory.zfc_clauses) as solver:
        negative = {k: tuple(-theory.lit(*a) for a in f) for k, f in ex.items()
                    if resolutions.get(k) == "disproved"
                    and solver.solve(assumptions=[theory.lit(*a) for a in f])}
    print("Missing cells, positive existentials, uncovered refutations",
          len(missing), len(positive), len(negative))

    items = json.loads(args.harvest.read_text())["items"]
    harvest = {h["decl_name"]: (*(-theory.lit(*a) for a in h["hypotheses"]),
                                theory.lit(*h["conclusion"]))
               for h in items if h["tier"] == "canonical" and not h["has_sorry"]
               and not h["unmapped_assumptions"]}
    assert "~continuum-power-aleph-one" in axiom_closure(content, ("ch",))
    conditional = theory.conditional_clauses
    yes = conditional["ch",] + conditional["~continuum-power-aleph-one",]
    no = conditional["~ch",]
    cases = {f"CH/{i}/{j}": tuple(sorted(set(a+b))) for i, a in enumerate(yes)
             for j, b in enumerate(no)}
    base = slim(theory.zfc_clauses)
    theory = replace(theory, zfc_clauses=base)
    print("Equivalent base", len(base))
    for name, group in [("awards", negative), ("signatures", harvest),
                        ("CH cases", cases), ("operators", cuts),
                        ("combined", negative | harvest | cases | cuts)]:
        reduced = reduce_group(base, group)
        print(name, len(group), len(reduced))

    def describe(group):
        return {k: [("~" if l < 0 else "") + theory.all_props[abs(l)-1] for l in clause]
                for k, clause in group.items()}

    report = {"missing_cells": missing, "uncovered_clauses": describe(negative),
              "irredundant_clauses": describe(reduced), "studies": {}}
    augmented = base + tuple(reduced.values())
    updated = {s: dict(r) for s, r in named.items()}
    for space, prop, truth in missing.values():
        updated[space][prop] = truth
    with Solver(name="g4", bootstrap_with=augmented) as solver:
        for pool in ({s: v for s, _, v in rows}, extra, positive, updated):
            for key, values in pool.items():
                assert solver.solve(assumptions=[theory.lit(*a) for a in values.items()]), key
    for key, study in content.slices.items():
        candidates, truncated = theory.enumerate_models(study.properties, study.ambient, limit=9000)
        assert not truncated
        cnf = augmented + tuple(theory.ambient_units(study.ambient))
        with Solver(name="g4", bootstrap_with=cnf) as solver:
            lost = {x for x in candidates if not solver.solve(assumptions=[
                theory.lit(p, bool(x >> i & 1)) for i, p in enumerate(study.properties)])}
        result = report["studies"][key] = {"candidates": len(candidates), "excluded": sorted(lost)}
        if key in replays:
            r = replays[key]
            assert set(candidates) == r.candidates and not lost & (r.unconditional | r.conditional)
            seen = set(r.unconditional)
            for label, pool in [("named", named), ("other_recipes", extra), ("cells", updated)]:
                added = {i: s for i, s in project(study, pool).items() if i not in seen}
                result[label] = added
                seen.update(added)
        print(key, len(candidates), "lost", len(lost), "gains",
              [len(result[k]) for k in ("named", "other_recipes", "cells") if k in result])
    (args.out / "audit.json").write_text(json.dumps(report, indent=2) + "\n")
    finite(theory)
    if args.price:
        price(args.out, theory, report["irredundant_clauses"])


def price(out, theory, proposals):
    # Preserve the review's trial order for reproducible attribution of overlaps.
    first = [
        "TopologyByExample.OpenProblems.Solutions.CdhSeparation.metrizable_of_secondCountable_cdh",
        "TBE-OP-9049", "TBE-OP-10839", "TBE-OP-9922", "TBE-OP-11083", "TBE-OP-8313",
        "TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace",
        "TopologyByExample.DispersionSetWellFiltered.wellFilteredSpace",
        "TopologyByExample.LocallyArcConnectedSpace.of_kcSpace",
        "kolmogorov-quotient/12", "kolmogorov-quotient/21", "kolmogorov-quotient/9",
    ]
    keys = dict.fromkeys([k for k in first if k in proposals] + list(proposals))
    conditional = tuple(f for group in theory.conditional_clauses.values() for f in group)
    base = theory.zfc_clauses
    with (out / "upper.tsv").open("w") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(["source", "clause (disjunction)", "additional ZFC exclusions",
                         "additional conditional exclusions"])
        for key in keys:
            terms = proposals[key]
            clause = tuple(theory.lit(p.lstrip("~"), not p.startswith("~")) for p in terms)
            forbidden = tuple((-lit,) for lit in clause)
            counts = [exact_model_count(theory.nvars, base + ctx + forbidden)[0]
                      for ctx in ((), conditional)]
            writer.writerow([key, " ".join(terms), *counts])
            stream.flush()
            base += (clause,)


if __name__ == "__main__":
    main()
