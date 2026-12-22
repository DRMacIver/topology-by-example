"""Compare the support search with exhaustive enumeration on small instances."""
from itertools import product
from random import Random

import pytest

from topology_by_example.large_gaps import maximal_gaps


def literal_masks(signs):
    return tuple(sum(1 << i for i, sign in enumerate(signs) if sign == b) for b in (1, 0))


def brute_force(props, rows, witnesses, minimum):
    gaps = set()
    for assignment in product((-1, 0, 1), repeat=len(props)):
        yes, no = literal_masks(assignment)
        if any(not (yes & ~a or no & ~b) for a, b in witnesses):
            continue
        hits = sum(1 << i for i, row in enumerate(rows) if not (yes & ~row or no & row))
        if hits.bit_count() >= minimum:
            gaps.add(hits)
    return {m for m in gaps if not any(m != other and m & other == m for other in gaps)}


def test_maximal_gaps():
    rng = Random(20261218)
    props = "abcde"
    for _ in range(80):
        rows = rng.sample(range(32), rng.randrange(33))
        witnesses = [literal_masks(rng.choices((-1, 0, 1), k=len(props)))
                     for _ in range(rng.randrange(20))]
        minimum = rng.randrange(1, 8)
        result = maximal_gaps(props, rows, witnesses, minimum)
        assert result.keys() == brute_force(props, rows, witnesses, minimum)
        for hits, signs in result.items():
            assignment = [1 if p in signs else 0 if "~" + p in signs else -1 for p in props]
            yes, no = literal_masks(assignment)
            assert not any(not (yes & ~a or no & ~b) for a, b in witnesses)
            assert hits == sum(1 << i for i, row in enumerate(rows)
                               if not (yes & ~row or no & row))


def test_partial_witness_does_not_cover_an_unknown_sign():
    assert set(maximal_gaps("ab", [3], [(1, 0), (2, 0)], 1)[1]) == {"a", "b"}
    with pytest.raises(ValueError):
        maximal_gaps("a", [0], [], 0)
