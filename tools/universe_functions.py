"""Find Boolean equations consistent with the recorded forcing models.

Inputs are in property order. The first input is the high bit, false comes first,
and '-' denotes a forbidden input. Every input must affect the output somewhere
on the allowed domain. By default require a joint witness at each allowed input.
"""

from __future__ import annotations

import argparse
import csv
import sys
from collections.abc import Iterator
from itertools import combinations, product
from typing import NamedTuple

from pysat.solvers import Solver

from universe_implications import projected_masks
from universe_rows import LEVELS, Literal, Universe

Masks = dict[Literal, int]


def split(masks: Masks, inputs: tuple[str, ...]) -> list[int]:
    """Bit sets for successive input tuples, for either records or allowed assignments."""
    rows = [-1]
    for p in inputs:
        rows = [r & masks[p, t] for r in rows for t in (False, True)]
    return rows


def completions(u: Universe, masks: Masks) -> dict[str, int]:
    """Exact projected extensions of each maximal record, including auxiliary constraints."""
    profiles = {frozenset(row.items()): name for name, row in reversed(u.realised.items())}
    maximal = []
    for row in sorted(profiles, key=len, reverse=True):
        if not any(row <= other for other in maximal):
            maximal.append(row)

    result = {}
    p = u.properties[0]
    with Solver(name="g4", bootstrap_with=u.cnf()) as solver:
        for row in maximal:
            possible = masks[p, False] | masks[p, True]
            for literal in row:
                if literal in masks:
                    possible &= masks[literal]
            # Projection forgets constraints like U => (P <=> Q). Restore them
            # before testing an equation in a model which satisfies U.
            if any(literal not in masks for literal in row):
                known = list(map(u.number, row))
                fixed = dict(row)
                missing = [(u.index[q], masks[q, True]) for q in u.properties if q not in fixed]
                keep = 0
                while possible:
                    bit = possible & -possible
                    if solver.solve(assumptions=known + [n if m & bit else -n for n, m in missing]):
                        keep |= bit
                    possible ^= bit
                possible = keep
            if not possible:
                raise ValueError(f"no completion for {profiles[row]}")
            result[profiles[row]] = possible
    return dict(sorted(result.items(), key=lambda item: item[1].bit_count()))


def essential(table: str) -> bool:
    """Each variable can be flipped on its own with a change of output."""
    return all(
        any(t in "01" and table[j ^ (1 << i)] == str(1 - int(t)) for j, t in enumerate(table))
        for i in range(len(table).bit_length() - 1)
    )


class Equation(NamedTuple):
    output: str
    inputs: tuple[str, ...]
    table: str

    def mask(self, masks: Masks) -> int:
        rows = split(masks, self.inputs)
        if any(r and t == "-" for r, t in zip(rows, self.table, strict=True)):
            raise ValueError(f"undefined input at this level for {self.label()}")
        ones = sum(r for r, t in zip(rows, self.table, strict=True) if t == "1")
        return ones ^ masks[self.output, False]

    def label(self) -> str:
        return f"{self.output}({','.join(self.inputs)})={self.table}"


class Search:
    def __init__(self, u: Universe):
        self.masks = projected_masks(u)
        self.completions = completions(u, self.masks)
        self.properties = u.properties
        self.observed = {}
        for level in LEVELS[:u.level + 1]:
            current = u if level == LEVELS[u.level] else Universe(level, u.data, u.extra)
            records = current.realised
            hits = {
                (p, t): sum(1 << i for i, row in enumerate(records.values()) if row.get(p) is t)
                for p in u.properties for t in (False, True)
            }
            self.observed[level] = (list(records), hits)
        self.hits = self.observed[LEVELS[u.level]][1]

    def evidence(self, eq: Equation) -> Iterator[tuple[str, str, int]]:
        """First witness of each prediction, and the number of assignments it excludes."""
        for i, row in enumerate(split(self.masks, eq.inputs)):
            if not row:
                yield "-", "", 0
                continue
            value = eq.table[i] == "1"
            excluded = (row & self.masks[eq.output, not value]).bit_count()
            for level, (names, hits) in self.observed.items():
                seen = split(hits, eq.inputs)[i] & hits[eq.output, value]
                if seen:
                    yield level, names[(seen & -seen).bit_length() - 1], excluded
                    break
            else:
                yield "?", "", excluded

    def equations(self, k: int, *, partial: bool = False) -> Iterator[Equation]:
        for inputs in combinations(self.properties, k):
            observed = split(self.hits, inputs)
            allowed = split(self.masks, inputs)
            if not partial and any(a and not b for a, b in zip(allowed, observed, strict=True)):
                continue
            for y in self.properties:
                if y in inputs:
                    continue
                choices = []
                for row, seen in zip(allowed, observed, strict=True):
                    if not row:
                        choices.append("-")
                    elif seen & self.hits[y, False]:
                        if seen & self.hits[y, True]:
                            break
                        choices.append("0")
                    elif seen & self.hits[y, True]:
                        choices.append("1")
                    elif partial:
                        # Completing a table may predict the output of a missing
                        # row, but must never rule out the input itself.
                        choices.append("".join(str(t) for t in (0, 1) if row & self.masks[y, bool(t)]))
                    else:
                        break
                else:
                    for values in product(*choices):
                        eq = Equation(y, inputs, "".join(values))
                        if not essential(eq.table):
                            continue
                        valid = eq.mask(self.masks)
                        if all(valid & c for c in self.completions.values()):
                            yield eq

    def largest(self, equations: list[Equation]) -> list[tuple[Equation, ...]]:
        """Largest subfamilies admitting a common completion per record."""
        best = []

        def visit(start: int, valid: int, chosen: tuple[Equation, ...]) -> None:
            if not best or len(chosen) > len(best[0]):
                best.clear()
            if not best or len(chosen) == len(best[0]):
                best.append(chosen)
            for i in range(start, len(equations)):
                if len(chosen) + len(equations) - i < len(best[0]):
                    break
                trial = valid & masks[i]
                if all(trial & c for c in self.completions.values()):
                    visit(i + 1, trial, (*chosen, equations[i]))

        masks = [eq.mask(self.masks) for eq in equations]
        visit(0, -1, ())
        return best


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--level", choices=LEVELS, default="paper")
    parser.add_argument("--max-arity", type=int, choices=range(1, 5), default=3)
    coverage = parser.add_mutually_exclusive_group()
    coverage.add_argument("--include-partial", action="store_true", help="also fill in unwitnessed inputs")
    coverage.add_argument("--informative", action="store_true",
                          help="require witnesses only when the rules allow either output")
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--csv", action="store_true", help="one line per input with a named witness")
    output.add_argument("--joint", choices=LEVELS, help="test the shortlist together at this evidence level")
    args = parser.parse_args()
    partial = args.include_partial or args.informative
    if partial and (args.max_arity > 3 or args.joint):
        parser.error("use partial coverage only up to arity three and without --joint")

    u = Universe(args.level)
    search = Search(u)
    equations = [
        eq for k in range(1, args.max_arity + 1)
        for eq in search.equations(k, partial=partial)
        if not args.informative or all(level != "?" or not lost for level, _, lost in search.evidence(eq))
    ]
    if args.joint:
        if args.joint != args.level:
            search = Search(Universe(args.joint, u.data, u.extra))
        # Count a unary equivalence just once.
        unique = [eq for eq in equations if len(eq.inputs) > 1 or eq.output > eq.inputs[0]]
        for group in search.largest(unique):
            print(f"{len(group)} of {len(unique)}", *(eq.label() for eq in group))
    elif args.csv:
        writer = csv.writer(sys.stdout)
        writer.writerow(["output", "inputs", "table", "input", "prediction", "level", "witness", "excluded"])
        for eq in equations:
            for i, (level, name, count) in enumerate(search.evidence(eq)):
                bits = format(i, f"0{len(eq.inputs)}b")
                writer.writerow([eq.output, ",".join(eq.inputs), eq.table, bits, eq.table[i], level, name, count])
    else:
        print("Equation             Evidence   Excluded   (L lean, O ordinary, C checked, P paper, ? missing)")
        for eq in equations:
            rows = list(search.evidence(eq))
            levels = "".join(level[0].upper() for level, _, _ in rows)
            print(f"{eq.label():21} {levels:8} {sum(c for _, _, c in rows):8}")


if __name__ == "__main__":
    main()
