"""Mine shared free coordinates and score proposed implications on saved maxima."""

import argparse
import json
from dataclasses import dataclass
from fractions import Fraction
from pathlib import Path

from topology_by_example.content import load_content


@dataclass
class Census:
    # Bit i denotes the ith complete cube description in the input file.
    all_rows: int
    free: dict[str, int]
    positive: dict[str, int]

    @classmethod
    def read(cls, path, properties):
        columns = {k: {p: bytearray() for p in properties} for k in ("free", "true")}
        n = 0
        with path.open(encoding="utf-8") as rows:
            for n, line in enumerate(rows, 1):
                row = json.loads(line)
                byte, bit = divmod(n - 1, 8)
                if bit == 0:
                    for column in columns.values():
                        for buf in column.values():
                            buf.append(0)
                for key, column in columns.items():
                    for p in row[key]:
                        column[p][byte] |= 1 << bit
        if not n:
            raise ValueError("Empty census")

        def packed(key):
            return {p: int.from_bytes(buf, "little") for p, buf in columns[key].items()}

        census = cls((1 << n) - 1, packed("free"), packed("true"))
        if any(census.free[p] & census.positive[p] for p in properties):
            raise ValueError("A coordinate is both fixed and free")
        return census

    def family(self, support):
        """The closed free itemset and both signs of its common fixed background."""
        if not support:
            raise ValueError("No supporting cubes")
        return {
            "support": support.bit_count(),
            "free": [p for p, bits in self.free.items() if not support & ~bits],
            "true": [p for p, bits in self.positive.items() if not support & ~bits],
            "false": [p for p in self.free if not support & (self.free[p] | self.positive[p])],
        }

    def families(self, minimum, size):
        """Group seeds by support, extending just one shortest seed for each group.

        Intersecting equal supports with any further coordinate gives equal
        supports again. Even a large common core generates only the root.
        """
        if self.all_rows.bit_count() < minimum:
            return
        masks = {}
        for p, bits in self.free.items():
            if bits.bit_count() >= minimum and bits != self.all_rows:
                masks.setdefault(bits, p)
        seen = {self.all_rows}
        level = {self.all_rows: ()}
        for depth in range(size + 1):
            following = {}
            for support, seed in level.items():
                yield {"seed": seed, **self.family(support)}
                if depth == size:
                    continue
                for bits, p in masks.items():
                    smaller = support & bits
                    if smaller.bit_count() >= minimum and smaller not in seen:
                        seen.add(smaller)
                        following[smaller] = (*seed, p)
            if not following:
                return
            level = following

    def score(self, rule):
        """Partition cubes on which the implication can fail by number of free literals."""
        lhs, rhs = rule.split("=>")
        inputs = [(p, True) for p in lhs.split()] + [(rhs.strip(), False)]
        required = {}
        for literal, value in inputs:
            p = literal.removeprefix("~")
            value ^= literal.startswith("~")
            if p not in self.free:
                raise ValueError(f"Unknown property {p!r}")
            if required.setdefault(p, value) != value:
                return Fraction(), {}

        groups = [self.all_rows]
        for p, value in required.items():
            fixed = self.positive[p] if value else ~(self.free[p] | self.positive[p])
            groups = [(same & fixed) | (less & self.free[p])
                      for same, less in zip([*groups, 0], [0, *groups])]
        counts = {k: bits.bit_count() for k, bits in enumerate(groups) if bits}
        return sum((Fraction(n, 2**k) for k, n in counts.items()), Fraction()), counts

    def rank(self, rules):
        """Compare reach first, then mean loss on affected cubes. Keep zeroes visible."""
        ranked = []
        for rule in rules:
            score, counts = self.score(rule)
            hits = sum(counts.values())
            ranked.append((hits, score, {
                "rule": rule,
                "cubes_cut": hits,
                "fixed_contradictions": counts.get(0, 0),
                "mean_loss": str(score / hits) if hits else None,
                "score": str(score),
                "by_free_count": counts,
            }))
        # For equal reach the total and mean losses give the same ordering.
        ranked.sort(key=lambda item: item[:2], reverse=True)
        return [row for _, _, row in ranked]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("census", type=Path, help="JSON lines from search.py --save-maxima")
    options = parser.add_mutually_exclusive_group()
    options.add_argument("--score", action="append", metavar="RULE", help="repeat to rank rules")
    options.add_argument("--family", nargs="+", metavar="PROPERTY", help="require all these free")
    parser.add_argument("--min-support", type=int, default=30000)
    parser.add_argument("--max-seed", type=int, default=3, help="maximum number of free coordinates in a seed")
    args = parser.parse_args()
    if args.min_support < 1 or args.max_seed < 0:
        parser.error("Support must be positive and seed size nonnegative")
    properties = sorted(load_content(study_manifests=False).properties)
    census = Census.read(args.census, properties)
    if args.score:
        for row in census.rank(args.score):
            print(json.dumps(row))
    elif args.family:
        support = census.all_rows
        for p in args.family:
            support &= census.free[p]
        print(json.dumps(census.family(support)))
    else:
        for family in census.families(args.min_support, args.max_seed):
            print(json.dumps(family))


if __name__ == "__main__":
    main()
