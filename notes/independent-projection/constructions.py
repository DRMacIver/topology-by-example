"""Count the finite sums in constructions.md, two ways. See the proof for the inputs."""

import argparse
from itertools import product

from topology_by_example.modelcount import count_models

# Each term is a set of deviations, using the one-based indices of count.py.
# The reference signs are negative on 11, 14, 16, 18, 24 and positive elsewhere.
# 11, 18, 24 are fixed throughout. 13, 14 and 28 have final adjustments.
GENERATORS = {
    "final choices": [(13,), (14,), (28,)],
    "polyhedra": [(9,), (22,), (25,), (13, 30), (25, 30)],
    "dimension": [(2,), (2, 31)],
    "comb and oscillating curve": [(4,), (4, 20)],
    "shrinking bouquet": [(2, 20)],
    "mapping tori": [(3, 22), (3, 9)],
    "meagre tree": [(19,)],
    "long rays and ordinal cone": [(6, 7, 26), (3, 4, 20, 21), (4, 8, 21, 27)],
    "metric stars": [(32,), (26,), (16, 26), (15, 16, 17, 26)],
    "weak stars": [(12,), (12, 16, 17, 26)],
    "compact stars": [(23,), (15, 17, 23), (23, 27)],
    "missing tips": [(1, 10, 27), (1, 10, 16, 23, 27)],
    "filter stars": [(23, 29), (8, 29), (26, 29)],
    "weak trees": [(8,), (8, 19, 21)],
    "orders": [(5,), (5, 7), (5, 27), (5, 7, 10), (5, 31), (5, 15),
               (5, 6, 7, 10, 31), (1, 2, 5, 6, 10, 16, 27)],
    "bottom extensions": [
        tuple(sorted((*term, modifier)))
        for term in [(5, 17), (4, 5, 21), (5, 12, 17), (5, 15, 17)]
        for modifier in [14, 23]
    ],
}
TERMS = [frozenset(term) for group in GENERATORS.values() for term in group]
AXES = set(range(1, 33)) - {11, 18, 24}


def cnf_count(terms):
    """A selected bit needs at least one wholly selected generator containing it."""
    cnf = []
    for i in AXES:
        options = [term - {i} for term in terms if i in term]
        # Distribute the disjunction over the conjunctions.
        choices = set()
        for picks in product(*options):
            clause = frozenset(picks)
            if not any(c <= clause for c in choices):
                choices = {c for c in choices if not clause < c} | {clause}
        cnf.extend((-i, *c) for c in choices)
    cnf.extend([(-11,), (-18,), (-24,)])
    return count_models(cnf, 32)[0]


def union_count(terms):
    """Explicit union closure using bit j to represent subset j."""
    linked = sorted(set().union(*(t for t in terms if len(t) > 1)))
    free = sum(len(t) == 1 and not t.intersection(linked) for t in terms)
    size = 1 << len(linked)

    def zeros(i):
        # Select exactly the subset indices with bit i clear.
        if i < 3:
            pattern = bytes([(0x55, 0x33, 0x0F)[i]])
        else:
            run = 1 << (i - 3)
            pattern = b"\xff" * run + bytes(run)
        return int.from_bytes(pattern * (size // 8 // len(pattern)), "little")

    bits = 1
    for t in terms:
        if not t.intersection(linked):
            continue
        image = bits
        for x in t:
            z = image & zeros(linked.index(x))
            image = (image ^ z) | (z << (1 << linked.index(x)))
        bits |= image
    return bits.bit_count() << free


def check_compatibility(unconditional):
    """Test all generated profiles against the projected theories in the two models."""
    from count import load_content, primes, project

    data = load_content(study_manifests=False)
    assert not data.problems, data.problems
    initial_no = {11, 14, 16, 18, 24}
    for axiom, terms in [("continuum-power-aleph-one", TERMS), ("ch", unconditional)]:
        _, blockers = project(data, (axiom,))
        clauses = primes(blockers)
        for clause in clauses:
            # To violate a clause, change its initially true literals and keep
            # the rest. Take the union of all terms disjoint from the latter.
            required = {abs(i) for i in clause if (i > 0) == (abs(i) not in initial_no)}
            avoid = {abs(i) for i in clause} - required
            largest = set().union(*(t for t in terms if t.isdisjoint(avoid)))
            assert not required <= largest, (axiom, clause)
        print("Compatible with all", len(clauses), "prime clauses.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check-projection", action="store_true")
    args = parser.parse_args()
    assert len(set(TERMS)) == len(TERMS)
    assert set().union(*TERMS) == AXES
    n = cnf_count(TERMS)
    print(len(TERMS), "generators,", n, "profiles,", n / 2**32)
    assert n == union_count(TERMS)
    assert 100 * n > 2**32
    print("Minimum count needed:", 2**32 // 100 + 1)
    unconditional = [t for t in TERMS if t not in ({26}, {26, 29})]
    lower = cnf_count(unconditional)
    assert lower == union_count(unconditional)
    print("Unconditional", lower, "profiles,", lower / 2**32)
    for group, ts in GENERATORS.items():
        smaller = [t for t in TERMS if tuple(sorted(t)) not in ts]
        print("Without", group, cnf_count(smaller))
    if args.check_projection:
        check_compatibility(unconditional)
