"""Sample small, minimal gaps in a frozen ZFC theory. See docs/frontier-tour.md."""

from __future__ import annotations

import argparse
from collections import defaultdict
from collections.abc import Iterable, Iterator
from contextlib import closing
from dataclasses import asdict, dataclass
from functools import reduce
import gc
from itertools import batched, combinations, islice
import json
import math
from operator import and_
from pathlib import Path
from random import Random
import sys

from pysat.solvers import Solver

from . import REPO_ROOT, pair_coverage
from .catalogue_recipes import solution_ids
from .content import Content, literal_str, load_content, prefetch_space_rows
from .profile_dag import extract_theory_cnf


def opposite(term: str) -> str:
    return term[1:] if term.startswith("~") else "~" + term


def deletions(terms):
    for i, term in enumerate(terms):
        yield term, terms[:i] + terms[i + 1:]


def intersection(masks: dict[str, int], terms: Iterable[str]) -> int:
    return reduce(and_, (masks.get(t, 0) for t in terms))


@dataclass
class Snapshot:
    """Columns are bit sets over profiles. A missing sign has empty support."""

    variables: dict[str, int]
    clauses: list[list[int]]
    laws: dict[str, list[str]]
    names: list[str]
    direct: dict[str, int]
    known: dict[str, int]

    def save(self, path: Path) -> None:
        data = vars(self).copy()
        for field in ("direct", "known"):
            data[field] = {t: hex(m) for t, m in data[field].items()}
        path.write_text(json.dumps(data, sort_keys=True) + "\n", encoding="utf8")

    @classmethod
    def read(cls, path: Path) -> Snapshot:
        data = json.loads(path.read_text(encoding="utf8"))
        for field in ("direct", "known"):
            data[field] = {t: int(m, 16) for t, m in data[field].items()}
        return cls(**data)

    def encode(self, terms: Iterable[str]) -> list[int]:
        result = []
        seen = set()
        for term in terms:
            prop = term.removeprefix("~")
            if prop not in self.variables or prop.startswith("?") or prop in seen:
                raise ValueError(f"unknown or repeated property: {term}")
            seen.add(prop)
            result.append(self.variables[prop] * (1 if prop == term else -1))
        return result

    def example(self, mask: int) -> str | None:
        return self.names[(mask & -mask).bit_length() - 1] if mask else None


def recipes(content: Content, profiles) -> list[str]:
    """Make the study recipe spelling of a proved existential refer to the same profile."""
    extra = {line for folder in ("pair-completion", "property-expansion", "triple-priorities")
             for line in (REPO_ROOT / "notes" / folder / "recipes.txt").read_text().splitlines() if line}
    for study in content.slices.values():
        if study.sparse:
            for row in study.sparse.manifest["witnesses"]:
                recipe = row["recipe"]
                for key in solution_ids(recipe):
                    profiles[f"solution({key.lower()})"] = profiles[key]
                if recipe not in profiles:
                    extra.add(recipe)
    return sorted(extra)


def snapshot(content: Content, progress=print) -> Snapshot:
    """Require direct named witnesses for deletions, use a wider screen for full matches."""
    if content.problems:
        raise ValueError(content.problems[:10])
    prefetch_space_rows(content, list(content.spaces))
    direct = defaultdict(int)
    profiles = dict(pair_coverage.named_profiles(content))
    names = sorted(profiles, key=lambda key: (len(key), key))
    for i, key in enumerate(names):
        bit = 1 << i
        for fact in profiles[key]:
            if fact[0] in content.properties:
                direct[literal_str(fact)] |= bit

    laws = {}
    for k, t in content.theorems.items():
        if t.kind == "implication" and t.status == "lean" and not t.axioms and not t.conditions:
            laws[k] = list(map(literal_str, t.hypotheses))
            if t.conclusion:
                laws[k].append(opposite(literal_str(t.conclusion)))

    variables, rules, guards, _, _ = pair_coverage.add_evidence(
        content, profiles, extract_theory_cnf(content))
    # Put named spaces first, in exactly the order of the direct masks.
    seeds = {k: profiles[k] for k in [*names, *sorted(profiles.keys() - set(names))]}
    with closing(pair_coverage._joint_theory(content, variables, rules, guards)) as theory:
        progress(f"{len(seeds)} spaces and existence results, {len(theory.rules)} clauses")
        expressions = recipes(content, profiles)
        known = defaultdict(int)
        offset = 0

        def add(rows):
            nonlocal offset
            keys, support = pair_coverage.record({}, theory, rows)
            for fact, mask in support.items():
                if fact[0] in content.properties:
                    known[literal_str(fact)] |= mask << offset
            offset += len(keys)

        add(seeds)
        # Keep the SAT closures of common operands, without retaining the
        # intermediate subexpressions of every study recipe simultaneously.
        base = theory.cache.copy()
        for batch in batched(expressions, 4096):
            theory.cache = base.copy()
            add(pair_coverage.constructions(content, theory, profiles, batch))
            gc.collect()
            progress(f"{offset - len(seeds)}/{len(expressions)} recipes")
        return Snapshot(variables, sorted(map(list, theory.rules)), laws, names, dict(direct), dict(known))


@dataclass(frozen=True)
class Face:
    omitted: str
    witness: str
    undecided: str | None


@dataclass(frozen=True)
class Gap:
    terms: tuple[str, ...]
    faces: tuple[Face, ...]
    source: str | None


def gap(data: Snapshot, solver: Solver, terms: tuple[str, ...], source=None) -> Gap | None:
    """Only accept consistent unseen assignments, with every immediate subset witnessed."""
    lits = data.encode(terms)
    if len(lits) < 2:
        raise ValueError("expected at least two literals")
    if intersection(data.known, terms):
        return None
    faces = []
    for term, rest in deletions(terms):
        hits = intersection(data.direct, rest)
        witness = data.example(hits)
        if not witness:
            return None
        unknown = hits & ~data.known.get(opposite(term), 0)
        faces.append(Face(term, witness, data.example(unknown)))
    if solver.solve(assumptions=lits):
        return Gap(terms, tuple(faces), source)
    return None


def weakenings(laws: dict[str, list[str]], width: int) -> Iterator[tuple[tuple[str, ...], str]]:
    """Drop a condition or replace it via a binary implication, allowing contraposition."""
    weaker = defaultdict(set)
    for law in laws.values():
        if len(law) == 2:
            a, b = law
            weaker[a].add(opposite(b))
            weaker[b].add(opposite(a))
    for key, law in sorted(laws.items()):
        if len(law) not in (width, width + 1):
            continue
        for old, rest in deletions(law):
            if len(rest) == width:
                yield tuple(rest), key
            else:
                for new in sorted(weaker[old]):
                    if new not in rest and opposite(new) not in rest:
                        yield (*rest, new), key


def sample(data: Snapshot, *, seed: int, count: int | None, width: int = 3, require=(),
           draws: int = 20000, bias: str = "mixed") -> list[Gap]:
    """Exponential races give weighted sampling without replacement."""
    rng = Random(seed)
    data.encode(require)
    fixed = {t.removeprefix("~") for t in require}
    props = sorted(p for p in data.variables if not p.startswith("?") and p not in fixed)
    if not 2 <= width <= len(props) + len(fixed) or len(fixed) > width:
        raise ValueError("invalid width for the given properties")
    if draws < 0 or (count is not None and count < 1):
        raise ValueError("expected nonnegative draws and a positive count")

    def proposals():
        for q, key in weakenings(data.laws, width):
            if all(l in q for l in require):
                yield q, key
        for _ in range(draws):
            free = rng.sample(props, width - len(fixed))
            yield (*require, *(rng.choice((p, "~" + p)) for p in free)), None

    seen = set()
    ranked = []
    with Solver(name="m22", bootstrap_with=data.clauses) as sat:
        for q, key in proposals():
            terms = tuple(sorted(q))
            if terms in seen:
                continue
            seen.add(terms)
            candidate = gap(data, sat, terms, key)
            if candidate is None:
                continue
            has_lead = any(f.undecided for f in candidate.faces)
            weight = (2 if key else 1)
            if (bias == "example" and has_lead) or (bias == "proof" and not has_lead):
                weight *= 8
            ranked.append((-math.log1p(-rng.random()) / weight, candidate))
    ranked.sort(key=lambda pair: pair[0])
    return [candidate for _, candidate in ranked[:count]]


def _indices(mask: int) -> Iterator[int]:
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


@dataclass(frozen=True)
class Contrast:
    """Each named space fails one different sign of the same question."""

    left: str
    left_fails: str
    right: str
    right_fails: str
    agreements: int
    other_conflicts: tuple[str, ...]


def contrasts(data: Snapshot, gaps: Iterable[Gap], *, min_shared: int = 100,
              extra_conflicts: int = 0) -> Iterator[tuple[Gap, Contrast]]:
    """Keep the draw order, using each unordered pair of examples at most once."""
    if min_shared < 0 or extra_conflicts < 0:
        raise ValueError("expected nonnegative agreement and conflict limits")

    # Transpose the SAT-closed evidence for named spaces only. A property
    # with an unknown sign on either side contributes to neither count.
    n = len(data.names)
    named = (1 << n) - 1
    props = sorted(p for p in data.variables if not p.startswith("?"))
    yes, no = [0] * n, [0] * n
    for i, p in enumerate(props):
        for rows, term in ((yes, p), (no, "~" + p)):
            for j in _indices(named & data.known.get(term, 0)):
                rows[j] |= 1 << i

    # Index close pairs once. Testing each question separately would
    # repeatedly enumerate large Cartesian products of deletion witnesses.
    adjacent = [0] * n
    for i in range(n):
        a, b = yes[i], no[i]
        for j in range(i):
            different = (a & no[j]) | (b & yes[j])
            if 2 <= different.bit_count() <= 2 + extra_conflicts:
                if ((a & yes[j]) | (b & no[j])).bit_count() >= min_shared:
                    adjacent[i] |= 1 << j
                    adjacent[j] |= 1 << i

    def find(terms):
        # Witness the whole deletion directly and refute the missing
        # sign. Thus two sides already account for exactly two conflicts.
        faces = [(intersection(data.direct, rest) & data.known.get(opposite(t), 0) & named, t)
                 for t, rest in deletions(terms)]
        faces.sort(key=lambda pair: pair[0].bit_count())
        for (left, p), (right, q) in combinations(faces, 2):
            for i in _indices(left):
                if not (hits := right & adjacent[i]):
                    continue
                j = next(_indices(hits))
                adjacent[i] &= ~(1 << j)
                adjacent[j] &= ~(1 << i)
                shared = (yes[i] & yes[j]) | (no[i] & no[j])
                conflicts = (yes[i] & no[j]) | (no[i] & yes[j])
                skip = {p.removeprefix("~"), q.removeprefix("~")}
                other = tuple(props[k] for k in _indices(conflicts) if props[k] not in skip)
                return Contrast(data.names[i], p, data.names[j], q, shared.bit_count(), other)
        return None

    for question in gaps:
        if pair := find(question.terms):
            yield question, pair


def check(data: Snapshot, questions: Iterable[tuple[str, ...]], *,
          independent_exclusions: bool = False) -> list[Gap]:
    """Check a proposed list at its starting point, before applying any answers."""
    seen = set()
    records = []
    with Solver(name="m22", bootstrap_with=data.clauses) as sat:
        for q in questions:
            if frozenset(q) in seen:
                raise ValueError(f"duplicate assignment: {q}")
            seen.add(frozenset(q))
            record = gap(data, sat, q)
            if record is None:
                raise ValueError(f"outside the sampled frontier: {q}")
            records.append(record)
        if independent_exclusions:
            # Can each conjectured exclusion fail while every other one holds?
            # Include auxiliary SAT variables when allocating the switches.
            first = max(sat.nof_vars(), max(data.variables.values())) + 1
            switches = range(first, first + len(records))
            for switch, record in zip(switches, records):
                sat.add_clause([-switch, *(-v for v in data.encode(record.terms))])
            for switch, record in zip(switches, records):
                others = [v for v in switches if v != switch]
                if not sat.solve(assumptions=data.encode(record.terms) + others):
                    raise ValueError(f"redundant exclusion: {record.terms}")
    if not records:
        raise ValueError("no assignments")
    return records


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    create = commands.add_parser("snapshot", help="freeze the evidence in a JSON file")
    draw = commands.add_parser("draw", help="draw a seeded sample from a snapshot")
    contrast = commands.add_parser("contrast", help="draw questions with two closely matched near misses")
    verify = commands.add_parser("check", help="check a list and give witnesses for the deletions")
    for sub in (create, draw, contrast, verify):
        sub.add_argument("snapshot", type=Path)
    for sub in (draw, contrast):
        sub.add_argument("--seed", type=int, required=True)
        sub.add_argument("--width", type=int, default=3)
        sub.add_argument("--require", action="append", default=[], metavar="LITERAL")
        sub.add_argument("--draws", type=int, default=20000, help="random proposals besides weakenings")
        sub.add_argument("--count", type=int, default=20)
        sub.add_argument("--bias", choices=("mixed", "proof", "example"), default="mixed")
    contrast.add_argument("--min-shared", type=int, default=100, help="minimum number of agreeing properties")
    contrast.add_argument("--extra-conflicts", type=int, default=0, help="permitted further disagreements")
    verify.add_argument("questions", type=Path, help="one space-separated assignment per line")
    verify.add_argument("--independent-exclusions", action="store_true",
                        help="also require that forbidding the other assignments leaves each possible")
    args = parser.parse_args(argv)
    if args.action == "snapshot":
        snapshot(load_content(), progress=lambda s: print(s, file=sys.stderr, flush=True)).save(args.snapshot)
        return 0
    data = Snapshot.read(args.snapshot)
    try:
        if args.action in ("draw", "contrast"):
            if args.count < 1:
                parser.error("expected a positive count")
            count = None if args.action == "contrast" else args.count
            results = sample(data, seed=args.seed, count=count, width=args.width, require=args.require,
                             bias=args.bias, draws=args.draws)
            if args.action == "contrast":
                pairs = contrasts(data, results, min_shared=args.min_shared, extra_conflicts=args.extra_conflicts)
                for question, pair in islice(pairs, args.count):
                    print(json.dumps({**asdict(question), "contrast": asdict(pair)}, ensure_ascii=False))
                return 0
        else:
            lines = args.questions.read_text(encoding="utf8").splitlines()
            results = check(data, (tuple(line.split()) for line in lines if line.strip()),
                            independent_exclusions=args.independent_exclusions)
    except ValueError as exc:
        parser.error(str(exc))
    for item in results:
        print(json.dumps(asdict(item), ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
