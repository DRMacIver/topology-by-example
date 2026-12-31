"""Screen the equal values returned by 350-search.cpp using the two short measurements of 350a."""

import sys
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations


def graph(s):
    g = []
    path = []
    for z in s:
        if z == "-":
            path = [0]
        elif z == ")":
            path.pop()
        elif z == "(":
            if path:
                g[path[-1]].append(len(g))
            g.append(path[-1:])
            path.append(len(g) - 1)
        else:
            raise ValueError(z)
    assert sum(map(len, g)) == 2 * len(g) - 2
    return g


def signature(g):
    n = len(g)
    w = [len(e) - 2 for e in g]
    D = Counter()
    F = Counter()
    degrees = Counter(w)
    for u in range(n):
        if not w[u]:
            continue
        distance = {u: 0}
        line = [u]
        for v in line:
            for z in g[v]:
                if z not in distance:
                    distance[z] = distance[v] + 1
                    line.append(z)
        assert len(distance) == n
        for v in range(u):
            D[distance[v]] += w[u] * w[v]
        s = 0
        for k, b in sorted(Counter(distance.values()).items()):
            if k == 0:
                continue
            F[s] += Q(w[u], b)
            s += b
            F[s] -= Q(w[u], b)
        assert s == n - 1
    return tuple(
        tuple(sorted((x, y) for x, y in a.items() if y)) for a in (degrees, D, F)
    )


def mean(g, n):
    L = len(g) - 1
    jumps = signature(g)[-1]
    return L + sum(f * (L - x) ** (n + 1) for x, f in jumps) / ((n + 1) * L**n)


def pairs(f):
    values = defaultdict(list)
    for line in f:
        _n, k, v = line.strip().split("\t")
        values[k].append(v)
    for k, block in values.items():
        for u, v in combinations(block, 2):
            yield k, u, v


if __name__ == "__main__":
    seen = Counter()
    for k, u, v in pairs(sys.stdin):
        a = graph(u)
        b = graph(v)
        x = signature(a)
        y = signature(b)
        diff = next(
            (label for label, t, r in zip(["degrees", "D", "F"], x, y) if t != r),
            "pass",
        )
        seen[len(a), diff] += 1
        if diff == "pass":
            print(k, u, v)
        else:
            assert len(a) == len(b)
            t = next(n for n in range(2, len(a) + 2) if mean(a, n) != mean(b, n))
            print(k, t, mean(a, t) - mean(b, t))
    for p, total in sorted(seen.items()):
        print(*p, total, file=sys.stderr)
