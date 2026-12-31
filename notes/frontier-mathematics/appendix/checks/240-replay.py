"""Finite check of the seven-point lemma in the flat three-torus argument. Standard library only."""

from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from math import gcd

V = tuple(range(7))
F = tuple(t for t in combinations(V, 3) if (t[0] + 1) ^ (t[1] + 1) ^ (t[2] + 1) == 0)
perms = list(permutations(V))


def rename(plane, p):
    return tuple(sorted(tuple(sorted(p[i] for i in line)) for line in plane))


def partitions(n, colors=0):
    if n == 0:
        yield ()
        return
    for i in range(colors + 1):
        for tail in partitions(n - 1, max(colors, i + 1)):
            yield (i, *tail)


def normal(t):
    table = {}
    return tuple(table.setdefault(i, len(table)) for i in t)


def reduce_row(row, basis):
    """Sparse rational row elimination, using integer multiples only."""
    row = {m: a for m, a in row.items() if a}
    while row:
        pivot = min(row)
        if pivot not in basis:
            break
        b = basis[pivot]
        r, s = row[pivot], b[pivot]
        # The new row is s times the old one modulo the span, with s nonzero.
        row = {m: s * row.get(m, 0) - r * b.get(m, 0) for m in row.keys() | b.keys()}
        d = gcd(*row.values()) or 1
        row = {m: a // d for m, a in row.items() if a}
    return row


def check_gradient(A, B, k):
    # A and B have colour labels. Each incidence gives one term of a derivative.
    partials = [Counter() for _ in range(k)]
    for plane, sign in [(A, 1), (B, -1)]:
        for c in plane:
            for j in range(3):
                partials[c[j]][c[:j] + c[j + 1 :]] += sign
    pairs = list(combinations(range(k), 2))
    # Search the span of the partials times monomials for a nonvanishing product.
    for degree in [2, 3, 4, 5, 6]:
        rows = {}
        for mon in combinations_with_replacement(range(k), degree - 2):
            for grad in partials:
                r = reduce_row(
                    {tuple(sorted(m + mon)): a for m, a in grad.items()}, rows
                )
                if r:
                    rows[min(r)] = r
        search = (
            combinations_with_replacement(pairs, degree)
            if degree <= 3
            else [((0, 1),) * (degree - 1) + ((2, 3),)]
        )
        for factors in search:
            q = Counter()
            for bits in product([0, 1], repeat=degree):
                m = tuple(sorted(p[b] for p, b in zip(factors, bits)))
                q[m] += (-1) ** sum(bits)
            if not reduce_row(q, rows):
                return degree
    return None


def main():
    universe = {rename(F, p) for p in perms}
    stabilizer = [p for p in perms if rename(F, p) == F]
    parts = set(partitions(7))
    if len(universe) != 30 or len(stabilizer) != 168 or len(parts) != 877:
        raise ValueError("Unexpected enumeration")
    print(
        "Planes, stabilizer, equality patterns:",
        len(universe),
        len(stabilizer),
        len(parts),
    )
    todo = universe - {F}
    while todo:
        B = min(todo)
        orbit = {rename(B, p) for p in stabilizer}
        if not orbit <= todo:
            raise ValueError("Bad plane orbit")
        todo -= orbit
        overlap = len(set(F) & set(B))
        subgroup = [p for p in perms if {rename(F, p), rename(B, p)} == {F, B}]
        isos = [p for p in perms if rename(F, p) == B]
        remaining = set(parts)
        counts = Counter()
        while remaining:
            t = min(remaining)
            block = {normal(tuple(t[x] for x in p)) for p in subgroup}
            if not block <= remaining:
                raise ValueError("Bad colour orbit")
            remaining -= block
            if any(tuple(t[i] for i in p) == t for p in isos):
                counts["isomorphic"] += 1
                continue
            d = check_gradient(rename(F, t), rename(B, t), max(t) + 1)
            if not d:
                raise ValueError(("Unresolved", B, t))
            counts[d] += 1
        print(
            "Common lines",
            overlap,
            "orbit",
            len(orbit),
            "partitions up to symmetry",
            sum(counts.values()),
            dict(counts),
        )
    print("Every equality pattern passed.")


if __name__ == "__main__":
    main()
