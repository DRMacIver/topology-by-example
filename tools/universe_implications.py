"""Audit signed implications between topological properties of a universe.

By default report all pairs up to contraposition, marking the first evidence level
that settles each one. Use --level lean to stop at single-model Lean results.
--csv gives both directions of each contrapositive pair, with the rules or a witness.
--triples lists the minimal three-literal exclusions, with the evidence available
for each two-literal subpattern.
--triple-table writes all signed triples as CSV, ranked by the number of allowed
full assignments containing them. --triple-gaps restricts it to the unwitnessed,
allowed triples. The three pair columns identify gaps inherited from pairs.
"""

from __future__ import annotations

import argparse
import csv
import sys
from collections import Counter
from collections.abc import Iterator
from itertools import combinations, product
from typing import NamedTuple

from pysat.solvers import Solver

from universe_rows import LEVELS, Clause, Literal, Universe, implication, show

Pattern = tuple[Literal, ...]


class Finding(NamedTuple):
    status: str
    level: str = ""
    evidence: str = ""


class Triple(NamedTuple):
    pattern: Pattern
    count: int
    witness: Finding
    pairs: tuple[Finding, ...]


def patterns(names: list[str], size: int) -> Iterator[Pattern]:
    """Each conjunction describes the counterexample to a clause."""
    for group in combinations(names, size):
        for signs in product((True, False), repeat=size):
            yield tuple(zip(group, signs, strict=True))


def negate(pattern: Pattern) -> Clause:
    return frozenset((name, not value) for name, value in pattern)


def rule_core(universe: Universe, pattern: Pattern) -> str:
    """A deletion-minimal set of rules excluding the pattern, in the table's notation."""
    clauses = sorted(universe.clauses, key=lambda c: (len(c), sorted(c)))
    first = len(universe.names) + 1
    with Solver(name="g4") as solver:
        for switch, clause in enumerate(clauses, first):
            solver.add_clause([-switch, *sorted(map(universe.number, clause))])
        for literal in pattern:
            solver.add_clause([universe.number(literal)])
        switches = list(range(first, first + len(clauses)))
        if solver.solve(assumptions=switches):
            raise ValueError(f"no exclusion for {show(pattern)}")
        core = sorted(solver.get_core() or [])
        for switch in core.copy():
            trial = [n for n in core if n != switch]
            if not solver.solve(assumptions=trial):
                core = trial
    return " | ".join(implication(clauses[n - first]) for n in core)


def audit(
    universe: Universe, *, triples: bool = False, further: bool = False,
) -> tuple[dict[Pattern, Finding], dict[Pattern, Finding]]:
    """Classify pairs, optionally also finding every minimal exclusion of width three.

    SAT supplies exclusions only. Each witness must have both values after closing
    one profile. A possible completion of a partial profile supplies no evidence.
    """
    names = [p for p in universe.properties if not further or p not in universe.exact]
    pairs = dict.fromkeys(patterns(names, 2), Finding("undetermined"))
    threes = {}
    for level in LEVELS[:universe.level + 1]:
        current = universe if level == LEVELS[universe.level] else Universe(level, universe.data, universe.extra)
        models = current.realised
        with Solver(name="g4", bootstrap_with=current.cnf()) as solver:
            for pattern, finding in pairs.items():
                if finding.status != "undetermined":
                    continue
                if not solver.solve(assumptions=list(map(current.number, pattern))):
                    pairs[pattern] = Finding("implied", level, rule_core(current, pattern))
                    continue
                (x, a), (y, b) = pattern
                for key, values in models.items():
                    if values.get(x) is a and values.get(y) is b:
                        pairs[pattern] = Finding("refuted", level, key)
                        break
            if triples:
                for pattern in patterns(names, 3):
                    if pattern in threes or any(
                        pairs[p].status == "implied" for p in combinations(pattern, 2)
                    ):
                        continue
                    if not solver.solve(assumptions=list(map(current.number, pattern))):
                        threes[pattern] = Finding("implied", level, rule_core(current, pattern))
    # A later rule can make an earlier exclusion redundant.
    minimal = {
        t: f for t, f in threes.items()
        if all(pairs[p].status != "implied" for p in combinations(t, 2))
    }
    return pairs, minimal


def write_pairs(pairs: dict[Pattern, Finding]) -> None:
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["premise", "conclusion", "status", "level", "rules_or_model"])
    for (a, b), finding in pairs.items():
        for premise, (name, value) in ((a, b), (b, a)):
            writer.writerow([show([premise]), show([(name, not value)]), *finding])


def projected_masks(universe: Universe) -> dict[Literal, int]:
    """One bit per distinct full property assignment, forgetting auxiliary principles."""
    names = universe.properties
    variables = [universe.index[p] for p in names]
    columns = {p: bytearray() for p in names}
    with Solver(name="g4", bootstrap_with=universe.cnf()) as solver:
        solver.append_formula([[n, -n] for n in variables])
        while solver.solve():
            model = solver.get_model()
            point = [model[n - 1] for n in variables]
            for name, lit in zip(names, point, strict=True):
                columns[name].append(ord("1") if lit > 0 else ord("0"))
            solver.add_clause([-n for n in point])
    masks = {}
    for name, column in columns.items():
        masks[name, True] = int(column or b"0", 2)
        masks[name, False] = ((1 << len(column)) - 1) ^ masks[name, True]
    return masks


def triple_table(universe: Universe, *, further: bool = False) -> list[Triple]:
    """Count completions separately from finding witnesses in individual model records."""
    names = [p for p in universe.properties if not further or p not in universe.exact]
    masks = projected_masks(universe)
    witnessed: dict[Pattern, Finding] = {}
    for level in LEVELS[:universe.level + 1]:
        current = universe if level == LEVELS[universe.level] else Universe(level, universe.data, universe.extra)
        records = list(current.realised.items())
        # An unknown value contributes to neither sign. Intersect before choosing a record.
        hits = {
            (p, sign): sum(1 << i for i, (_, row) in enumerate(records) if row.get(p) is sign)
            for p in names for sign in (True, False)
        }
        for size in (2, 3):
            for pattern in patterns(names, size):
                if pattern in witnessed:
                    continue
                common = -1
                for item in pattern:
                    common &= hits[item]
                if common:
                    key = records[(common & -common).bit_length() - 1][0]
                    witnessed[pattern] = Finding("witnessed", level, key)

    def classify(pattern: Pattern, allowed: int) -> Finding:
        if not allowed:
            if pattern in witnessed:
                raise ValueError(f"witness contradicts later rules for {show(pattern)}")
            return Finding("excluded")
        return witnessed.get(pattern, Finding("undetermined"))

    result = []
    for pattern in patterns(names, 3):
        a, b, c = pattern
        count = (masks[a] & masks[b] & masks[c]).bit_count()
        pairs = tuple(classify((x, y), masks[x] & masks[y]) for x, y in combinations(pattern, 2))
        result.append(Triple(pattern, count, classify(pattern, count), pairs))
    return sorted(result, key=lambda t: -t.count)


def write_triples(table: list[Triple], *, gaps: bool = False) -> None:
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["a", "b", "c", "assignments", "status", "level", "model",
                     "ab", "ab_model", "ac", "ac_model", "bc", "bc_model"])
    for pattern, count, finding, pairs in table:
        if gaps and finding.status != "undetermined":
            continue
        writer.writerow([*(show([item]) for item in pattern), count, *finding,
                         *(v for pair in pairs for v in (pair.level or pair.status, pair.evidence))])


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--level", choices=LEVELS, default="paper")
    parser.add_argument("--further", action="store_true", help="only the fourteen further properties")
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--csv", action="store_true")
    output.add_argument("--triples", action="store_true")
    output.add_argument("--triple-table", action="store_true")
    output.add_argument("--triple-gaps", action="store_true")
    args = parser.parse_args(argv)
    universe = Universe(args.level)
    if args.triple_table or args.triple_gaps:
        write_triples(triple_table(universe, further=args.further), gaps=args.triple_gaps)
        return 0
    pairs, triples = audit(universe, triples=args.triples, further=args.further)
    if args.csv:
        write_pairs(pairs)
    elif args.triples:
        sharp = 0
        for pattern, finding in triples.items():
            print(f"{implication(negate(pattern))} [{finding.level}]  {finding.evidence}")
            subsets = [pairs[p] for p in combinations(pattern, 2)]
            sharp += all(f.status == "refuted" for f in subsets)
            for p, f in zip(combinations(pattern, 2), subsets, strict=True):
                print(f"  {show(p)}  {f.level or f.status} {f.evidence}".rstrip())
        print(f"{len(triples)} minimal exclusions, {sharp} with all three pairs witnessed")
    else:
        print(f"{len(universe.realised)} model records, {len(pairs)} pairs up to contraposition")
        print(dict(Counter(f.status for f in pairs.values())))
        for status in ("implied", "refuted", "undetermined"):
            for level in (*LEVELS, ""):
                found = [implication(negate(p)) for p, f in pairs.items()
                         if (f.status, f.level) == (status, level)]
                if found:
                    print(f"\n{len(found)} {status} {level}".rstrip())
                    if status != "refuted":
                        print("\n".join(found))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
