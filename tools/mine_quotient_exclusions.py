#!/usr/bin/env python3
"""Suggest combinations of properties that no space can have, because no T0 quotient could.

    uv run tools/mine_quotient_exclusions.py [--patience N] [--seed N] [--write]

A theorem on T0, T1 or Hausdorff spaces often holds without T0: pass to the Kolmogorov quotient,
apply the theorem there and return by the transfer theorems. The first pass looks for such a version
of every implication of the theory that mentions a property the quotient does not determine, trying
progressively stronger substitutes for the separation hypotheses. The second samples non-T0 profiles
that the theory allows, and shrinks each one whose quotient is impossible to a minimal combination.

The output is a list of suggestions. ``profile_clauses.operator_exclusions`` checks every line again
against the current transfer theorems before using it, so a stale or wrong line has no effect.
``--write`` replaces ``quotient_exclusions.txt``, keeping the lines that are still valid and not implied
by the other theorems.
"""

from __future__ import annotations

import argparse
import random

from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.pending import QUOTIENT
from topology_by_example.profile_clauses import QUOTIENT_INPUTS, irredundant_prefix
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf

SEPARATION = ("r0", "r1", "regular", "completely-regular", "quasi-sober", "pseudometrizable",
              "locally-pseudometrizable", "completely-normal", "perfectly-normal", "partition-topology")
WITH = ("normal", "quasi-sober", "perfectly-normal", "locally-pseudometrizable")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--patience", type=int, default=2_000, help="stop after this many fruitless samples")
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()

    c = load_content()
    suggested = QUOTIENT_INPUTS.read_text(encoding="utf-8").splitlines() if QUOTIENT_INPUTS.exists() else []
    if QUOTIENT_INPUTS.exists():  # measure against the theory without the present list
        QUOTIENT_INPUTS.write_text("", encoding="utf-8")
    try:
        found = mine(c, suggested, args.patience, args.seed)
    finally:
        if QUOTIENT_INPUTS.exists():
            QUOTIENT_INPUTS.write_text("".join(f"{x}\n" for x in suggested), encoding="utf-8")
    if args.write:
        QUOTIENT_INPUTS.write_text("".join(f"{x}\n" for x in found), encoding="utf-8")
    else:
        print("\n".join(found))


def mine(c, suggested: list[str], patience: int, seed: int) -> list[str]:
    th = extract_theory_cnf(c)
    n, not_t0 = th.nvars, -th.var["t0"]
    name = {v: p for p, v in th.var.items()}
    rng = random.Random(seed)
    cubes: list[tuple[int, ...]] = []
    with OperatorEngine(c, th) as engine, Solver(name="g4", bootstrap_with=th.zfc_clauses) as rows:
        quotient = engine._solver(QUOTIENT)
        laws = set(engine.operators[QUOTIENT].own_clauses)
        invariant = {v for v in name if {(-v, v + n), (v, -(v + n))} <= laws}

        def add(literals: list[int]) -> bool:
            """Record a minimal impossible part of ``literals``, if there is a new one."""
            if not rows.solve(assumptions=literals) or quotient.solve(assumptions=literals):
                return False
            core = list(quotient.get_core() or [])
            for x in [not_t0] * (not_t0 in core) + rng.sample(core, len(core)):
                if x in core and not quotient.solve(assumptions=[y for y in core if y != x]):
                    core = list(quotient.get_core() or [])
            cubes.append(tuple(sorted(core, key=abs)))
            rows.add_clause([-x for x in core])
            return True

        weaker = [(), *((p,) for p in SEPARATION), *((a, b) for a in SEPARATION[:4] for b in WITH)]
        for clause in sorted(irredundant_prefix(th.zfc_clauses), key=lambda cl: (len(cl), cl)):
            if not any(x < 0 and -x not in invariant for x in clause):
                continue
            kept = [-x for x in clause if x > 0 or -x in invariant]
            any(add(kept + [th.var[p] for p in extra]) for extra in weaker)
        for line in suggested:
            if all(x.removeprefix("~") in th.var for x in line.split()):
                add([-th.var[x[1:]] if x[0] == "~" else th.var[x] for x in line.split()])

        misses, variables = 0, list(range(1, n + 1))
        while misses < patience:
            rows.set_phases([v * rng.choice((1, -1)) for v in variables])
            fixed = [v * rng.choice((1, -1)) for v in rng.sample(variables, rng.choice((0, 3, 6, 9)))
                     if v != -not_t0]
            if not rows.solve(assumptions=[not_t0, *fixed]) and not rows.solve(assumptions=[not_t0]):
                break
            misses = 0 if add(rows.get_model()) else misses + 1
    return [" ".join(("~" if x < 0 else "") + name[abs(x)] for x in cube) for cube in cubes]


if __name__ == "__main__":
    main()
