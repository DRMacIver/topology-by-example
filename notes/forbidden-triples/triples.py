"""Data for the independent audit and publication tables."""
import csv
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
CONDITIONAL = {"M2", "M3"}


def signed(p, value):
    return p if value else "~" + p


def words(path):
    for line in (HERE / path).read_text().splitlines():
        key, *items = line.split()
        yield key, tuple(items)


def targets():
    with (HERE / "triples.csv").open() as f:
        return list(csv.DictReader(f))


def triple(row):
    return tuple(row[k] for k in "abc")


def faces(rows):
    pairs = {}
    for row in rows:
        for key, pair in zip(("ab", "ac", "bc"), combinations(triple(row), 2)):
            ref = row[key].removeprefix("+")
            assert pairs.setdefault(pair, ref) == ref
    return pairs


def ch_example(row):
    return next((row[k] for k in ("ab", "ac", "bc") if row[k].endswith("@ch")), "real-line@ch")
