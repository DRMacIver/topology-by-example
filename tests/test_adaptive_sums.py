"""Compare adaptive finite sums with exhaustive decision trees on small examples."""

from functools import cache
from itertools import combinations, product
from random import Random
from shutil import which

import pytest

from topology_by_example import finite_sums as sums


def oracle(rows, mandatory):
    """Count complete outputs and maximise leaves over all distinguishing trees."""
    outputs = set()
    for size in range(1, len(rows) + 1):
        for choice in combinations(rows, size):
            # Ternary OR of a nonempty set of seeds, without any pruning.
            output = "".join("1" if "1" in col else "?" if "?" in col else "0"
                             for col in zip(*choice, strict=True))
            if output.endswith("1" * mandatory):
                outputs.add(output)

    @cache
    def best(pool):
        if not pool:
            return 0
        result = 1
        # A split can use only sums with a known sign at that column.
        # Both children are strict subsets, so no split can recur on a path.
        for i in range(len(next(iter(pool))) - mandatory):
            left = frozenset(row for row in pool if row[i] == "0")
            right = frozenset(row for row in pool if row[i] == "1")
            if left and right:
                result = max(result, best(left) + best(right))
        return result

    return sum("?" not in row for row in outputs), best(frozenset(outputs))


def small_cases():
    words = ["".join(bits) for bits in product("01?", repeat=2)]
    for size in range(len(words) + 1):
        for subset in combinations(words, size):
            for mandatory in range(3):
                yield set(subset), mandatory
    rng = Random(1350)
    for _ in range(150):
        width = rng.randint(3, 7)
        rows = {"".join(rng.choices("01?", k=width)) for _ in range(rng.randint(2, 7))}
        yield rows, rng.randrange(3)


def test_adaptive_portable_fallback_counts_complete_outputs():
    cases = [({"100", "?01", "01?"}, 0), ({"?01", "110"}, 1),
             ({"?010", "0001", "1100"}, 2), ({"01", "0?"}, 2), (set(), 2)]
    assert sums.count_matrices(cases, native=False, adaptive=True) == [3, 1, 1, 0, 0]


@pytest.mark.skipif(not which("g++"), reason="optional native counter needs g++")
def test_adaptive_counts_between_complete_and_optimal():
    examples = [
        # The middle bit separates 100 and 101 from 01? and 111. Split
        # the first pair on the last bit and the second pair on the first.
        # Every single fixed projection certifies at most three outputs.
        ({"100", "?01", "01?"}, 0),
        # Nobody supplies the last bit. Forgetting it leaves three sums.
        ({"10?", "01?"}, 0),
        # Both final bits must be supplied. The only supplier of the
        # penultimate bit requires the first, so forget that first bit.
        ({"?010", "0001", "1100"}, 2),
        ({"?010", "000?", "1100"}, 2),
        # The decision tree can change when more facts become known.
        ({"0011", "010?", "100?"}, 0),
        ({"0011", "0101", "100?"}, 0),
        # Overflow triggers the exact fallback for this matrix only.
        ({format(1 << i, "067b") for i in range(67)}, 2),
    ]
    cases = list(small_cases())
    compact = [(sums._compact(rows), mandatory) for rows, mandatory in cases]
    counts = sums.count_matrices(examples + compact, native=True, adaptive=True)
    assert counts[:len(examples)] == [4, 3, 2, 0, 7, 6, 1 << 65]
    for case, count in zip(cases, counts[len(examples):], strict=True):
        exact, optimum = oracle(*case)
        assert exact <= count <= optimum, (case, exact, count, optimum)
