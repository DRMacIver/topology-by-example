# /// script
# requires-python = ">=3.12"
# dependencies = ["z3-solver>=4.13"]
# ///
"""Search for finite T₀ witnesses to partial assignments with Z3."""

from __future__ import annotations

import argparse
from collections.abc import Callable
from functools import cached_property
from itertools import combinations
import json
from pathlib import Path
from time import monotonic

import z3

from finite_poset_search import (
    Order, PROPERTIES, Profile, automorphism_group, automorphisms, covers, evaluate,
    find_fixed_point_free_map, upper_sets,
)

MAP_PROPERTIES = frozenset({
    "rigid", "abelian-homeomorphism-group", "homeomorphism-fixed-point-property",
    "fixed-point-property",
})
SOLVERS = ("smt", "bitvector", "bitblast")


class PosetEncoding:
    """Strict order variables indexed by pairs in a chosen linear extension."""

    def __init__(self, size: int, random_seed: int = 0, *, solver: str = "smt"):
        self.points = range(size)
        self.pairs = tuple(combinations(self.points, 2))
        self.less = {(i, j): z3.Bool(f"lt_{i}_{j}") for i, j in self.pairs}
        self.bitvectors = solver != "smt"
        if solver == "bitblast":
            # Lower Distinct before translating bit-vectors to SAT.
            self.solver = z3.Then(z3.With("simplify", blast_distinct=True), "solve-eqs",
                                  "bit-blast", "sat").solver()
        elif solver == "bitvector":
            self.solver = z3.SolverFor("QF_BV")
        else:
            self.solver = z3.Solver()
        self.solver.set(random_seed=random_seed)
        self.solver.add(*(z3.Implies(z3.And(self.less[i, j], self.less[j, k]), self.less[i, k])
                          for i, j, k in combinations(self.points, 3)))

    def le(self, i: int, j: int) -> z3.BoolRef:
        if i >= j:
            return z3.BoolVal(i == j)
        return self.less[i, j]

    def comparable(self, i: int, j: int) -> z3.BoolRef:
        return self.le(min(i, j), max(i, j))

    @cached_property
    def minimal(self) -> list[z3.BoolRef]:
        return [z3.Not(z3.Or(*(self.less[j, i] for j in range(i)))) for i in self.points]

    @cached_property
    def maximal(self) -> list[z3.BoolRef]:
        return [z3.Not(z3.Or(*(self.less[i, j] for j in self.points if j > i)))
                for i in self.points]

    def minimum_bound(self, count: int) -> z3.BoolRef:
        return z3.And(*(at_most([z3.And(self.minimal[j], self.le(j, i)) for j in range(i + 1)],
                                count) for i in self.points))

    def semiregular(self) -> z3.BoolRef:
        # For each x outside ↑a there must be some y ≥ x outside cl(↑a).
        misses = [[z3.And(*(z3.Not(z3.And(self.le(a, z), self.le(y, z)))
                            for z in range(max(a, y), len(self.points))))
                   for y in self.points] for a in self.points]
        return z3.And(*(z3.Or(self.le(a, x), *(z3.And(self.le(x, y), misses[a][y])
                                               for y in range(x, len(self.points))))
                        for a in self.points for x in self.points if a != x))

    @cached_property
    def connected(self) -> z3.BoolRef:
        # An unrolled reachability recurrence has exact positive and negative polarity.
        if not self.points:
            return z3.BoolVal(True)
        reached = [z3.BoolVal(i == 0) for i in self.points]
        for step in self.points[1:]:
            fresh = [z3.Bool(f"reach_{step}_{i}") for i in self.points]
            self.solver.add(*(fresh[i] == z3.Or(reached[i], *(
                z3.And(reached[j], self.comparable(i, j)) for j in self.points if i != j
            )) for i in self.points))
            reached = fresh
        return z3.And(*reached)

    def euler_zero(self) -> z3.BoolRef:
        # Nonempty chains ending at i contribute 1 minus the contributions
        # of chains ending strictly below i.
        if not self.points:
            return z3.BoolVal(True)
        # There are fewer than 2^n nonempty chains. The signed sum
        # therefore vanishes exactly when it vanishes modulo 2^n.
        weights = [z3.BitVec(f"euler_{i}", len(self.points)) if self.bitvectors
                   else z3.Int(f"euler_{i}") for i in self.points]
        self.solver.add(*(weights[i] == 1 - z3.Sum(*(z3.If(self.less[j, i], weights[j], 0)
                                                    for j in range(i))) for i in self.points))
        return z3.Sum(*weights) == 0

    def bounded_values(self, name: str, bound: int) -> list[z3.ArithRef | z3.BitVecRef]:
        """One rank or point index per point, ranging from zero through bound minus one."""
        if not self.points:
            return []
        if self.bitvectors:
            width = max(1, (bound - 1).bit_length())
            values = [z3.BitVec(f"{name}_{i}", width) for i in self.points]
            if bound:
                self.solver.add(*(z3.ULE(v, bound - 1) for v in values))
            else:
                self.solver.add(z3.BoolVal(False))
        else:
            values = [z3.Int(f"{name}_{i}") for i in self.points]
            self.solver.add(*(z3.And(0 <= v, v < bound) for v in values))
        return values

    def rank_less(self, a: z3.ArithRef | z3.BitVecRef, b: z3.ArithRef | z3.BitVecRef) -> z3.BoolRef:
        return z3.ULT(a, b) if self.bitvectors else a < b

    def biconnected(self) -> z3.BoolRef:
        # Two disjoint comparability edges can be grown into a connected partition.
        return z3.And(self.connected, *(z3.Not(z3.And(self.less[a, b], self.less[c, d]))
                                       for (a, b), (c, d) in combinations(self.pairs, 2)
                                       if len({a, b, c, d}) == 4))

    def has_dispersion_point(self) -> z3.BoolRef:
        discrete_after_deletion = [
            z3.And(*(z3.Not(edge) for (i, j), edge in self.less.items() if x not in (i, j)))
            for x in self.points
        ]
        return z3.And(self.connected, z3.Or(*discrete_after_deletion))

    def is_beat(self, i: int, present: list[z3.BoolRef]) -> z3.BoolRef:
        lower, upper = self.points[:i], self.points[i + 1:]
        greatest_lower = [
            z3.And(present[j], self.le(j, i), *(
                z3.Implies(z3.And(present[k], self.le(k, i)), self.le(k, j))
                for k in lower if k != j))
            for j in lower
        ]
        least_upper = [
            z3.And(present[j], self.le(i, j), *(
                z3.Implies(z3.And(present[k], self.le(i, k)), self.le(j, k))
                for k in upper if k != j))
            for j in upper
        ]
        return z3.Or(*greatest_lower, *least_upper)

    def h_space_certificate(self, expected: bool) -> z3.BoolRef:
        step = self.bounded_values("core_step", len(self.points))
        if step:
            self.solver.add(z3.Distinct(*step))
        if not expected:
            # Reduce the whole space to a beat-free core. Every component of
            # the core must have more than one point.
            kept = [z3.Bool(f"core_kept_{i}") for i in self.points]
            return z3.And(*(z3.If(
                kept[i],
                z3.And(z3.Not(self.is_beat(i, kept)), z3.Or(*(
                    z3.And(kept[j], self.comparable(i, j)) for j in self.points if j != i))),
                self.is_beat(i, [z3.Or(kept[j], self.rank_less(step[i], step[j])) for j in self.points]),
            ) for i in self.points))

        # Reduce one component to a singleton. Closure under comparability
        # keeps every point of the selected component in the certificate.
        active = [z3.Bool(f"core_active_{i}") for i in self.points]
        self.solver.add(*(z3.Implies(self.less[i, j], active[i] == active[j])
                          for i, j in self.pairs))
        return z3.And(
            z3.Or(*(z3.And(active[i], step[i] == len(self.points) - 1) for i in self.points)),
            *(z3.Implies(z3.And(active[i], step[i] != len(self.points) - 1),
                         self.is_beat(i, [z3.And(active[j], self.rank_less(step[i], step[j]))
                                          for j in self.points]))
              for i in self.points),
        )

    @cached_property
    def indexed_order(self) -> z3.FuncDeclRef:
        indexed = z3.Function("indexed_le", z3.IntSort(), z3.IntSort(), z3.BoolSort())
        self.solver.add(*(indexed(i, j) == self.le(i, j) for i in self.points for j in self.points))
        return indexed

    def map_obstruction(self, prop: str) -> z3.BoolRef:
        """An existential obstruction to the requested property."""
        if self.bitvectors:
            return self.bitvector_map_obstruction(prop)
        le = self.indexed_order

        def make_map(index: int, bijective: bool) -> z3.FuncDeclRef:
            image = z3.Function(f"map_{prop}_{index}", z3.IntSort(), z3.IntSort())
            self.solver.add(*(z3.And(0 <= image(i), image(i) < len(self.points))
                              for i in self.points))
            if bijective:
                if self.points:
                    self.solver.add(z3.Distinct(*(image(i) for i in self.points)))
                self.solver.add(*(le(image(i), image(j)) == self.le(i, j)
                                  for i in self.points for j in self.points if i != j))
            else:
                self.solver.add(*(z3.Implies(self.less[i, j], le(image(i), image(j)))
                                  for i, j in self.pairs))
            return image

        f = make_map(0, prop != "fixed-point-property")
        if prop == "rigid":
            return z3.Or(*(f(i) != i for i in self.points))
        if prop == "abelian-homeomorphism-group":
            g = make_map(1, True)
            return z3.Or(*(f(g(i)) != g(f(i)) for i in self.points))
        return z3.And(*(f(i) != i for i in self.points))

    def bitvector_map_obstruction(self, prop: str) -> z3.BoolRef:
        size = len(self.points)
        if size <= 1:
            return z3.BoolVal(size == 0 and prop in {
                "fixed-point-property", "homeomorphism-fixed-point-property",
            })
        # Bit j of row i records whether i ≤ j.
        one, zero = z3.BitVecVal(1, 1), z3.BitVecVal(0, 1)
        rows = [
            z3.Concat(*(z3.If(self.le(i, j), one, zero) for j in reversed(self.points)))
            for i in self.points
        ]

        def make_map(index: int) -> list[z3.BitVecRef]:
            image = self.bounded_values(f"map_{prop}_{index}", size)
            if prop != "fixed-point-property":
                # A monotone bijection of a finite poset is an automorphism.
                self.solver.add(z3.Distinct(*image))
            image_rows = [select_bounded(rows, point) for point in image]
            offsets = [z3.ZeroExt(size - point.size(), point) for point in image]
            self.solver.add(*(z3.Implies(self.less[i, j],
                                        z3.Extract(0, 0, z3.LShR(image_rows[i], offsets[j])) == 1)
                              for i, j in self.pairs))
            return image

        f = make_map(0)
        if prop == "rigid":
            return z3.Or(*(f[i] != i for i in self.points))
        if prop == "abelian-homeomorphism-group":
            g = make_map(1)
            return z3.Or(*(select_bounded(f, g[i]) != select_bounded(g, f[i]) for i in self.points))
        return z3.And(*(f[i] != i for i in self.points))

    def exclude_obstruction(self, prop: str, maps: tuple[Order, ...]) -> None:
        """Rule out every order on which these concrete maps obstruct the property."""
        if prop == "fixed-point-property":
            image, = maps
            allowed = [z3.Implies(self.less[i, j], self.le(image[i], image[j]))
                       for i, j in self.pairs]
        else:
            allowed = [self.le(i, j) == self.le(image[i], image[j])
                       for image in maps for i in self.points for j in self.points if i != j]
        self.solver.add(z3.Not(z3.And(*allowed)))

    def bound_height(self, height: int) -> None:
        levels = self.bounded_values("level", height)
        self.solver.add(*(z3.Implies(self.less[i, j], self.rank_less(levels[i], levels[j]))
                          for i, j in self.pairs))

    def extend(self, seed: Order, placement: str) -> None:
        # Every order with the seed as an ideal or filter has a linear extension
        # in which that block comes first or last, respectively.
        offset = len(self.points) - len(seed) if placement in ("filter", "beat-filter") else 0
        self.solver.add(*(self.less[i + offset, j + offset] == bool(seed[j] & (1 << i))
                          for i, j in combinations(range(len(seed)), 2)))
        if placement == "disjoint":
            self.solver.add(*(z3.Not(self.less[i, j]) for i in range(len(seed))
                              for j in self.points[len(seed):]))
        if placement == "beat-filter":
            # Remove the new points in ascending label order. At removal,
            # require the strict upper set to have a least point.
            self.solver.add(*(z3.Or(*(z3.And(self.less[i, j], *(
                z3.Implies(self.less[i, k], self.le(j, k))
                for k in self.points[i + 1:] if k != j))
                for j in self.points[i + 1:])) for i in range(offset)))

    def decode(self, model: z3.ModelRef) -> Order:
        return tuple((1 << j) | sum(1 << i for i in range(j)
                                    if z3.is_true(model.eval(self.less[i, j], model_completion=True)))
                     for j in self.points)

    def block(self, order: Order) -> None:
        self.solver.add(z3.Or(*(self.less[i, j] != bool(order[j] & (1 << i)) for i, j in self.pairs)))


def at_most(expressions: list[z3.BoolRef], bound: int) -> z3.BoolRef:
    return z3.AtMost(*expressions, bound) if len(expressions) > bound else z3.BoolVal(True)


def select_bounded(values: list[z3.BitVecRef], index: z3.BitVecRef, start: int = 0) -> z3.BitVecRef:
    """Look up a bounded index in a fixed vector of expressions."""
    if len(values) == 1:
        return values[0]
    middle = len(values) // 2
    return z3.If(z3.ULT(index, start + middle), select_bounded(values[:middle], index, start),
                 select_bounded(values[middle:], index, start + middle))


ENCODINGS: dict[str, Callable[[PosetEncoding], z3.BoolRef]] = {
    "discrete": lambda e: z3.Not(z3.Or(*e.less.values())),
    "indiscrete": lambda e: z3.BoolVal(len(e.points) <= 1),
    "empty": lambda e: z3.BoolVal(not e.points),
    "size-one": lambda e: z3.BoolVal(len(e.points) == 1),
    "almost-discrete": lambda e: z3.Or(*(z3.And(z3.Not(e.maximal[i]), *(
        e.maximal[j] for j in e.points if i != j)) for i in e.points)),
    "uniquely-homogeneous": lambda e: z3.And(
        z3.BoolVal(len(e.points) <= 2), z3.Not(z3.Or(*e.less.values()))),
    "normal": lambda e: e.minimum_bound(1),
    "completely-normal": lambda e: z3.And(*(z3.Implies(
        z3.And(e.le(i, k), e.le(j, k)), e.le(i, j))
        for i, j in e.pairs for k in e.points[j:])),
    "semiregular": PosetEncoding.semiregular,
    "extremally-disconnected": lambda e: z3.And(*(at_most(
        [z3.And(e.le(i, j), e.maximal[j]) for j in e.points[i:]], 1) for i in e.points)),
    "dim-at-most-one": lambda e: e.minimum_bound(2),
    "connected": lambda e: e.connected,
    "hereditarily-connected": lambda e: z3.And(*e.less.values()),
    "hyperconnected": lambda e: at_most(e.maximal, 1),
    "ultraconnected": lambda e: at_most(e.minimal, 1),
    "biconnected": PosetEncoding.biconnected,
    "has-dispersion-point": PosetEncoding.has_dispersion_point,
    "euler-characteristic-zero": PosetEncoding.euler_zero,
}

def find_obstruction(prop: str, order: Order, up: Order,
                     check_budget: Callable[[], None]) -> tuple[Order, ...] | None:
    if prop == "fixed-point-property":
        image = find_fixed_point_free_map(order, up, check_budget=check_budget)
    elif prop == "abelian-homeomorphism-group":
        return automorphism_group(order, up, check_budget=check_budget)[1]
    else:
        images = automorphisms(order, up, fixed_point_free=prop != "rigid", check_budget=check_budget)
        identity = tuple(range(len(order)))
        image = next((f for f in images if prop != "rigid" or f != identity), None)
    return None if image is None else (image,)


def parse_assignment(literals: list[str]) -> dict[str, bool]:
    result = {}
    for literal in literals:
        name = literal.removeprefix("~")
        value = name == literal
        if name not in PROPERTIES:
            raise ValueError(f"unknown property {name!r}")
        if name in result and result[name] != value:
            raise ValueError(f"contradictory values for {name!r}")
        result[name] = value
    return result


def order_from_witness(witness: dict) -> Order:
    n = witness["n"]
    if type(n) is not int or n < 0:
        raise ValueError("witness size must be a nonnegative integer")
    lower = [1 << i for i in range(n)]
    for i, j in witness["covers"]:
        if type(i) is not int or type(j) is not int or not 0 <= i < j < n:
            raise ValueError("covers must respect the witness's linear extension")
        lower[j] |= 1 << i
    for j, mask in enumerate(lower):
        for i in range(j):
            if mask & (1 << i):
                lower[j] |= lower[i]
    return tuple(lower)


def signature(values: Profile) -> tuple[bool | None, ...]:
    return tuple(values[p] for p in PROPERTIES)


def search(*, required: dict[str, bool], sizes: range, known: set[tuple],
           seed: Order = (), placement: str = "ideal", height: int | None = None,
           min_relations: int = 0,
           model_limit: int = 100, timeout_ms: int = 10_000, solutions: int = 1,
           random_seed: int = 0, solver: str = "smt") -> dict:
    encoded = {p: v for p, v in required.items()
               if p in ENCODINGS or p == "h-space" or (p in MAP_PROPERTIES and not v)}
    refined = {p: v for p, v in required.items() if p in MAP_PROPERTIES and v}
    filtered = {p: v for p, v in required.items() if p not in encoded and p not in refined}
    witnesses, partial_witnesses, runs = [], [], []
    seen_profiles = set(known)
    for n in sizes:
        start = monotonic()
        deadline = start + timeout_ms / 1000
        encoding = PosetEncoding(n, random_seed, solver=solver)
        encoding.extend(seed, placement)
        if height is not None:
            encoding.bound_height(height)
        if min_relations:
            encoding.solver.add(z3.PbGe([(edge, 1) for edge in encoding.less.values()], min_relations)
                                if min_relations <= len(encoding.pairs) else z3.BoolVal(False))
        for prop, expected in encoded.items():
            if prop in MAP_PROPERTIES:
                encoding.solver.add(encoding.map_obstruction(prop))
            elif prop == "h-space":
                encoding.solver.add(encoding.h_space_certificate(expected))
            else:
                encoding.solver.add(ENCODINGS[prop](encoding) == expected)
        if "fixed-point-property" in refined:
            encoding.solver.add(z3.And(z3.BoolVal(n > 0), encoding.connected))
        encoding_seconds = monotonic() - start

        def check_budget() -> None:
            if monotonic() >= deadline:
                raise TimeoutError

        models = unknown = failed = learned = checks = 0
        solve_seconds = postcheck_seconds = 0.0
        status = "model-limit"
        for _ in range(model_limit):
            remaining = int((deadline - monotonic()) * 1000)
            if remaining <= 0:
                status = "timeout" if checks else "encoding-timeout"
                break
            encoding.solver.set(timeout=remaining)
            before_check = monotonic()
            verdict = encoding.solver.check()
            solve_seconds += monotonic() - before_check
            checks += 1
            if verdict == z3.unsat:
                status = "exhausted"
                break
            if verdict == z3.unknown:
                status = encoding.solver.reason_unknown()
                break
            before_postcheck = monotonic()
            models += 1
            order = encoding.decode(encoding.solver.model())
            encoding.block(order)
            try:
                if refined:
                    up = upper_sets(order)
                    obstructed = False
                    for prop in refined:
                        maps = find_obstruction(prop, order, up, check_budget)
                        if maps is not None:
                            encoding.exclude_obstruction(prop, maps)
                            learned += 1
                            obstructed = True
                            break
                    if obstructed:
                        continue
                values = evaluate(order, check_budget=check_budget)
                check_budget()
            except TimeoutError:
                status = "evaluation-timeout"
                break
            finally:
                postcheck_seconds += monotonic() - before_postcheck
            if any(values[p] is not v for p, v in (encoded | refined).items()):
                raise RuntimeError(f"Z3 encoding disagrees with evaluator on {covers(order)}")
            if any(values[p] is not None and values[p] is not v for p, v in filtered.items()):
                failed += 1
                continue
            if None in values.values():
                unknown += 1
                sig = signature(values)
                if (len(partial_witnesses) < solutions and sig not in seen_profiles
                        and all(values[p] is v for p, v in required.items())):
                    partial_witnesses.append({"n": n, "covers": covers(order), "values": values})
                    seen_profiles.add(sig)
                continue
            sig = signature(values)
            if sig in seen_profiles:
                continue
            seen_profiles.add(sig)
            witnesses.append({"n": n, "covers": covers(order), "values": values})
            if len(witnesses) == solutions:
                status = "solution-limit"
                break
        runs.append({"n": n, "status": status, "models": models,
                     "solver_checks": checks,
                     "encoding_seconds": round(encoding_seconds, 6),
                     "solve_seconds": round(solve_seconds, 6),
                     "postcheck_seconds": round(postcheck_seconds, 6),
                     "order_variables": len(encoding.pairs),
                     "learned_map_exclusions": learned,
                     "rejected_by_evaluator": failed, "incomplete_profiles": unknown})
        if len(witnesses) == solutions:
            break
    return {
        "properties": list(PROPERTIES), "z3_version": z3.get_version_string(),
        "encoded": encoded, "refined_in_z3": refined, "checked_after_solving": filtered,
        "options": {"min_points": sizes.start, "max_points": sizes.stop - 1, "height": height,
                    "min_relations": min_relations,
                    "seed_points": len(seed), "seed_placement": placement,
                    "model_limit": model_limit, "timeout_ms": timeout_ms,
                    "solutions": solutions, "random_seed": random_seed, "solver": solver},
        "runs": runs, "witnesses": witnesses, "partial_witnesses": partial_witnesses,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--points", type=int, help="search exactly this many points")
    parser.add_argument("--min-points", type=int)
    parser.add_argument("--max-points", type=int)
    parser.add_argument("--height", type=int, help="upper bound on the number of points in a chain")
    parser.add_argument("--min-relations", type=int, default=0,
                        help="lower bound on the number of strict comparable pairs")
    targets = parser.add_mutually_exclusive_group()
    targets.add_argument("--require", action="append", metavar="PROPERTY[,~PROPERTY...]")
    targets.add_argument("--target-index", type=int, help="zero-based index in --frontier minimal_frontier")
    parser.add_argument("--frontier", type=Path)
    parser.add_argument("--known", type=Path, help="existing search report whose profiles are excluded")
    parser.add_argument("--seed-order", type=Path, help="JSON witness with n and covers")
    parser.add_argument("--seed-name", help="use a named witness in --known as the seed")
    parser.add_argument("--seed-placement", choices=("ideal", "filter", "disjoint", "beat-filter"),
                        default="ideal")
    parser.add_argument("--seed-copies", type=int, default=1, help="disjoint copies in the fixed seed")
    parser.add_argument("--timeout-ms", type=int, default=10_000, help="search budget per point count")
    parser.add_argument("--model-limit", type=int, default=100, help="Z3 model limit per point count")
    parser.add_argument("--solutions", type=int, default=1, help="maximum distinct complete profiles")
    parser.add_argument("--random-seed", type=int, default=0)
    parser.add_argument("--solver", choices=SOLVERS, default="smt",
                        help="general SMT, Z3's QF_BV strategy, or explicit bit-blasting to SAT")
    parser.add_argument("--list-properties", action="store_true")
    parser.add_argument("-o", "--output", type=Path)
    args = parser.parse_args()
    if args.list_properties:
        for p in PROPERTIES:
            method = ("Z3 with map refinement" if p in MAP_PROPERTIES else
                      "Z3" if p in ENCODINGS or p == "h-space" else "evaluator")
            print(f"{p:36} {method}")
        return

    try:
        if args.points is not None and (args.min_points is not None or args.max_points is not None):
            raise ValueError("--points cannot be combined with a point range")
        if min(args.timeout_ms, args.model_limit, args.solutions) < 1:
            raise ValueError("timeout, model limit and solution limit must be positive")
        if min(args.random_seed, args.min_relations) < 0 or (args.height is not None and args.height < 0):
            raise ValueError("random seed, minimum relations and height must be nonnegative")
        document = json.loads(args.known.read_text()) if args.known else {"witnesses": []}
        if args.seed_order and args.seed_name:
            raise ValueError("choose one of --seed-order and --seed-name")
        seed = ()
        if args.seed_order:
            seed = order_from_witness(json.loads(args.seed_order.read_text()))
        if args.seed_name:
            matched = [w for w in document["witnesses"] if w.get("name") == args.seed_name]
            if len(matched) != 1:
                raise ValueError("--seed-name must identify one witness in --known")
            seed = order_from_witness(matched[0])
        if args.seed_copies < 1 or (args.seed_copies != 1 and not seed):
            raise ValueError("--seed-copies requires a positive count and a nonempty seed")
        if args.seed_placement == "beat-filter" and not seed:
            raise ValueError("beat-filter requires a nonempty seed")
        seed = tuple(row << (copy * len(seed)) for copy in range(args.seed_copies) for row in seed)
        low = args.points if args.points is not None else args.min_points
        high = args.points if args.points is not None else args.max_points
        low = max(1, len(seed)) if low is None else low
        high = low if high is None else high
        if not len(seed) <= low <= high:
            raise ValueError("point range must be nonnegative, ordered and large enough for the seed")
        if args.target_index is not None:
            if args.frontier is None or args.target_index < 0:
                raise ValueError("--target-index requires --frontier and a nonnegative index")
            target = json.loads(args.frontier.read_text())["minimal_frontier"][args.target_index]
            literals = target["literals"]
        else:
            literals = [p.strip() for group in args.require or [] for p in group.split(",")]
        result = search(required=parse_assignment(literals), sizes=range(low, high + 1),
                        known={signature(w["values"]) for w in document["witnesses"]},
                        seed=seed, placement=args.seed_placement, height=args.height,
                        min_relations=args.min_relations,
                        model_limit=args.model_limit, timeout_ms=args.timeout_ms,
                        solutions=args.solutions, random_seed=args.random_seed, solver=args.solver)
        if args.seed_name:
            result["options"]["seed_name"] = args.seed_name
        if args.seed_order:
            result["options"]["seed_order"] = str(args.seed_order)
        if seed:
            result["options"]["seed_copies"] = args.seed_copies
    except (ValueError, OSError, KeyError, IndexError, TypeError) as error:
        parser.error(str(error))
    output = json.dumps(result, indent=2) + "\n"
    if args.output:
        args.output.write_text(output)
    else:
        print(output, end="")


if __name__ == "__main__":
    main()
