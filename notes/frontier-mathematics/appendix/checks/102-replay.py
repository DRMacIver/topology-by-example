"""Independent finite check of the example. Standard Python, no dependencies."""

from itertools import combinations_with_replacement, product

P = "abcdefghij"
cover = ["", "", "", "ab", "ab", "ac", "ac", "df", "eg", "defg"]
low = {}
for p, sub in zip(P, cover):
    low[p] = {p}.union(*(low[x] for x in sub))


def search(assigned):
    if len(assigned) == len(P):
        return assigned
    p = P[len(assigned)]
    for x in P:
        if x != p and all(assigned[q] in low[x] for q in low[p] - {p}):
            found = search(dict(assigned, **{p: x}))
            if found is not None:
                return found
    return None


assert search({}) is None
S = ["".join(x) for x in combinations_with_replacement(P, 2)]


def le(x, y):
    return any(all(u in low[v] for u, v in zip(x, target)) for target in [y, y[::-1]])


def r(x):
    if not le("bc", x):
        return "ac"
    left = le("cd", x) or le("bg", x)
    right = le("ce", x) or le("bf", x)
    if left and right:
        return "hi" if x == "hi" else "cj"
    if left:
        return "cd"
    if right:
        return "ce"
    assert x == "bc"
    return "bc"


points = ["ac", "bc", "cd", "ce", "hi", "cj"]
assert all(r(x) == x for x in points)


def f(x):
    return points[points.index(r(x)) ^ 1]


for x in S:
    assert f(x) != x
for x, y in product(S, repeat=2):
    if le(x, y):
        assert le(r(x), r(y)) and le(f(x), f(y))
    if x in points and y in points:
        assert le(x, y) == (x == y or points.index(x) // 2 < points.index(y) // 2)
print(
    "No fixed-point-free map on P. Retraction, image, and fixed-point-free map on all 55 pairs confirmed."
)
