"""Look up one Artinian profile or count completions of signed properties.

Uses the Python standard library, baseline.cnf and exclusions.tsv.
The optional short display uses coordinates.tsv.
The full replay separately verifies their provenance and exhaustiveness.
"""

from __future__ import annotations

import argparse
import csv
import json
import mmap
import re
from bisect import bisect_right
from collections import Counter
from functools import cache
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile, is_zipfile

HERE = Path(__file__).resolve().parent
BASE_HASH = "78ba45d02edf24c629d1fd980866f4ea69bfd45d9af72bd8379e9459e4d8d4fe"
N = 312

# Each region is a conjunction of property literals. The two open intervals
# each have one exception requiring countable cofinality.
REGIONS = (
    ("zfc", "countable"),
    ("zfc", "~cardinality-less-than-2-to-c below-measurable"),
    ("ch", "cardinality-aleph-one cardinality-c"),
    ("~ch", "cardinality-aleph-one cardinality-less-than-c"),
    ("~ch", "~cardinality-aleph-one cardinality-c"),
    ("continuum-above-aleph-two", "~countable ~cardinality-aleph-one cardinality-less-than-c"),
    ("gap_c_power", "~cardinality-at-most-c cardinality-less-than-2-to-c"),
    ("~no-measurable-cardinals", "~below-measurable"),
)
EXCEPTIONS = {
    "continuum-above-aleph-two": "continuum-at-least-aleph-omega",
    "gap_c_power": "singular_gap_c_power",
}
COFINALITY = ("hereditarily-connected", "t0", "toronto", "lindelof")
REQUIREMENTS = {
    "zfc": "None",
    "ch": "c = ℵ₁",
    "~ch": "ℵ₁ < c",
    "continuum-above-aleph-two": "ℵ₂ < c",
    "continuum-at-least-aleph-omega": "ℵ_ω ≤ c",
    "gap_c_power": "c⁺ < 2^c",
    "singular_gap_c_power": "ℵ_(i+ω) < 2^c where c = ℵ_i",
    "~no-measurable-cardinals": "A measurable cardinal exists",
}


def status(guard):
    if guard == "zfc":
        return "zfc_witness"
    if guard == "~no-measurable-cardinals":
        return "cond_refuted_only"
    return "independent"


def solve(n, clauses):
    """Count assignments and return the set bits of one example, or None if unsatisfiable."""
    @cache
    def split(formula):
        if not formula:
            return 1, 0
        var = Counter(abs(lit) for clause in formula for lit in clause)
        pivot = var.most_common(1)[0][0]
        a, x = branch(formula, {pivot}, len(var))
        b, y = branch(formula, {-pivot}, len(var))
        return a + b, x if a else y

    def branch(formula, units, remaining):
        bits = 0
        while units:
            if any(-v in units for v in units):
                return 0, None
            bits |= sum(1 << (v - 1) for v in units if v > 0)
            reduced = set()
            for clause in formula:
                if not units.isdisjoint(clause):
                    continue
                result = tuple(x for x in clause if -x not in units)
                if not result:
                    return 0, None
                reduced.add(result)
            remaining -= len(units)
            formula = frozenset(reduced)
            units = {c[0] for c in formula if len(c) == 1}
        free = remaining - len({abs(x) for c in formula for x in c})
        count, extra = split(formula)
        return count << free, None if not count else bits | extra

    f = frozenset(tuple(c) for c in clauses)
    if () in f:
        return 0, None
    result = branch(f, {c[0] for c in f if len(c) == 1}, n)
    split.cache_clear()
    return result


def read(name):
    """The lookup also runs directly from an archive made by replay.py."""
    if HERE.is_file():
        with ZipFile(HERE) as archive:
            return archive.read(name)
    return (HERE / name).read_bytes()


def lookup(path, key, guard):
    """Search the sorted export or decompress just the block containing the key."""
    if is_zipfile(path):
        with ZipFile(path) as archive:
            blocks = sorted(x for x in archive.namelist() if x.startswith("witnesses/"))
            index = bisect_right(blocks, "witnesses/" + key) - 1
            if index < 0:
                raise ValueError(f"{key} is missing from {path}")
            return search(archive.read(blocks[index]), path, key, guard)
    with path.open("rb") as f, mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as data:
        return search(data, path, key, guard)


def search(data, path, key, guard):
    """Binary search variable-length lines, keeping both bounds at line breaks."""
    lo, hi = 0, len(data)
    while lo < hi:
        mid = (lo + hi) // 2
        start = max(lo, data.rfind(b"\n", lo, mid) + 1)
        end = data.find(b"\n", start, hi)
        if end == -1:
            end = hi
        bits, actual, recipe = data[start:end].decode().split(maxsplit=2)
        if bits < key:
            lo = end + 1
        elif bits > key:
            hi = start
        elif actual != guard:
            raise ValueError(f"{key} has unexpected hypothesis {actual} in {path}")
        else:
            return recipe
    raise ValueError(f"{key} is missing from {path}")


def holds(k, literal):
    return bool(k & (1 << (abs(literal) - 1))) == (literal > 0)


class Profiles:
    """The frozen 312-coordinate problem and the named additional exclusions."""

    def __init__(self):
        data = read("baseline.cnf")
        if sha256(data).hexdigest() != BASE_HASH:
            raise ValueError("Unexpected starting formula")
        self.props = tuple(sorted({p.removeprefix("~") for p in data.decode().split()}))
        if len(self.props) != N:
            raise ValueError("Unexpected property alphabet")
        self.var = {p: i for i, p in enumerate(self.props, 1)}
        self.initial = tuple(self.parse(line) for line in data.decode().splitlines())
        table = read("exclusions.tsv").decode().splitlines()
        self.rules = tuple(
            (row["theorem"], self.parse(row["clause"]))
            for row in csv.DictReader(table, delimiter="\t")
        )
        self.final = self.initial + tuple(clause for _, clause in self.rules)
        self.regions = tuple((guard, self.parse(code)) for guard, code in REGIONS)
        self.special = tuple(self.var[p] for p in COFINALITY)

    def literal(self, sign):
        name = sign.removeprefix("~")
        if name not in self.var:
            raise ValueError(f"Unknown property {name!r}")
        return self.var[name] if name == sign else -self.var[name]

    def parse(self, code):
        return tuple(self.literal(p) for p in code.split())

    def signed(self, lit):
        return ("" if lit > 0 else "~") + self.props[abs(lit) - 1]

    def blocks(self):
        """Disjoint sets of varying coordinates witnessed by pairs and triples."""
        table = read("coordinates.tsv").decode().splitlines()
        for row in csv.DictReader(table, delimiter="\t"):
            yield self.parse(row["coordinates"]), tuple(int(k, 16) for k in row["profiles"].split())

    def guard(self, k):
        for guard, group in self.regions:
            if all(holds(k, v) for v in group):
                if guard in EXCEPTIONS and all(holds(k, v) for v in self.special):
                    return EXCEPTIONS[guard]
                return guard
        raise ValueError(f"No cardinal case matches {k:078x}")

    def explain(self, k, *, witnesses=None, show=False, brief=False):
        if not 0 <= k < (1 << N):
            raise ValueError("Key out of range")
        out = {"key": f"{k:078x}"}
        if show:
            out["profile"] = [self.signed(v if holds(k, v) else -v) for v in self.var.values()]
        for line, clause in enumerate(self.initial, 1):
            if not any(holds(k, v) for v in clause):
                return dict(out, status="outside_search", baseline_line=line,
                            failed_clause=list(map(self.signed, clause)))
        for name, clause in self.rules:
            if not any(holds(k, v) for v in clause):
                return dict(out, status="zfc_refuted", theorem=name,
                            failed_clause=list(map(self.signed, clause)))
        if brief:
            labels = sorted(v for group, _ in self.blocks() for v in group)
            out["distinguishing_signs"] = [self.signed(v if holds(k, v) else -v) for v in labels]
        guard = self.guard(k)
        out.update(status=status(guard), guard=guard, requirement=REQUIREMENTS[guard])
        if witnesses:
            out["witness"] = lookup(witnesses, out["key"], guard)
        return out

    def groups(self):
        for guard, literals in self.regions:
            units = tuple((v,) for v in literals)
            if guard in EXCEPTIONS:
                yield EXCEPTIONS[guard], units + tuple((v,) for v in self.special)
                units += (tuple(-v for v in self.special),)
            yield guard, units

    def summary(self, signs, *, witnesses=None, show=False, brief=False):
        units = tuple((self.literal(s),) for s in signs)
        initial, _ = solve(N, self.initial + units)
        counts = Counter()
        by_status = Counter()
        examples = {}
        for guard, group in self.groups():
            n, k = solve(N, self.final + units + group)
            if not n:
                continue
            counts[guard] += n
            by_status[status(guard)] += n
            if guard not in examples:
                example = self.explain(k, witnesses=witnesses, show=show, brief=brief)
                if example.get("guard") != guard:
                    raise ValueError("Example and cardinal partition disagree")
                examples[guard] = example
        surviving, _ = solve(N, self.final + units)
        if counts.total() != surviving:
            raise ValueError("Incomplete cardinal partition")
        return {
            "initial": initial,
            "zfc_refuted": initial - surviving,
            "surviving": surviving,
            "by_status": dict(by_status),
            "by_condition": {g: dict(count=n, example=examples[g]) for g, n in counts.items()},
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("properties", nargs="*", help="required property ids, with ~ for false")
    parser.add_argument("--key", help="one 78-digit hexadecimal profile key from the replay")
    parser.add_argument("--witnesses", type=Path, default=HERE if HERE.is_file() else None,
                        help="retrieve constructions from a replay export or archive")
    parser.add_argument("--show", action="store_true", help="list all 312 signs for each example")
    parser.add_argument("--brief", action="store_true", help="list 49 signs distinguishing survivors")
    args = parser.parse_args()
    profiles = Profiles()
    try:
        if args.key is None:
            result = profiles.summary(args.properties, witnesses=args.witnesses,
                                      show=args.show, brief=args.brief)
        else:
            if args.properties or not re.fullmatch("[0-9a-fA-F]{78}", args.key):
                parser.error("use --key with one 78-digit hexadecimal value and no other properties")
            result = profiles.explain(int(args.key, 16), witnesses=args.witnesses,
                                      show=args.show, brief=args.brief)
    except (ValueError, OSError) as exc:
        parser.error(str(exc))
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
