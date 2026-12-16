"""Finite T₀ seifert links data and checks."""

from collections import defaultdict
from itertools import combinations
from textwrap import fill


def simplices(order, size):
    """Enumerate increasing chains along a linear extension."""
    if size == 0:
        yield ()
        return
    for chain in simplices(order, size - 1):
        for j in range(chain[-1] + 1 if chain else 0, len(order)):
            if not chain or order[j] >> chain[-1] & 1:
                yield chain + (j,)


def incidence(order):
    ridges = {r: [] for r in simplices(order, 3)}
    for t in simplices(order, 4):
        for r in combinations(t, 3):
            ridges[r].append(t)
    assert all(len(pair) == 2 for pair in ridges.values())
    return ridges


def solve(ridges, x):
    """Use a dual spanning tree, then peel its complementary edges in the link."""
    adj = defaultdict(list)
    for r, (a, b) in ridges.items():
        if x in r:
            adj[a].append((r, b))
            adj[b].append((r, a))
    queue = [min(adj)]
    seen = set(queue)
    tree = []
    for a in queue:
        for r, b in adj[a]:
            if b not in seen:
                tree.append((r, b))
                seen.add(b)
                queue.append(b)
    assert seen == adj.keys()
    rest = {r for r in ridges if x in r} - {r for r, _ in tree}
    edges = []
    while rest:
        stars = defaultdict(list)
        for r in sorted(rest):
            for v in r:
                if v != x:
                    stars[v].append(r)
        v, r = next((v, rs[0]) for v, rs in stars.items() if len(rs) == 1)
        edges.append((r, tuple(sorted((v, x)))))
        rest.remove(r)
    return tree[::-1], edges


def steps(items):
    return "[" + ", ".join(f"({sum(1 << i for i in r)}, {list(t[::-1])})" for r, t in items) + "]"
