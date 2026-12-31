"""Exact local test of a particular lattice scheme for the Sierpiński carpet.

Run with Python 3.10 or newer. The output concerns restricted possible drawings,
not the existence question. See the fold argument for the definitions and caveats.
"""

from collections import defaultdict
from functools import cache
from itertools import product

zero = (0, 0, 0)


def inv(z):
    x, y, q = z
    return (-x, -y, -q)


def mul(*steps):
    a = b = c = 0
    for x, y, q in steps:
        c += q + a * y - x * b
        a += x
        b += y
    return a, b, c


def enlarge(z):
    x, y, q = z
    return 2 * x - 2 * y, 2 * x + 2 * y, 8 * q


def rotations(w):
    return [w[j:] + w[:j] for j in range(4)]


def edge_words(radius_squared, max_charge, parity):
    z = set()
    for a, b in product(range(-2, 3), repeat=2):
        if a * a + b * b > radius_squared:
            continue
        for t in range(-max_charge, max_charge + 1):
            if not parity or (t - a * b) % 2 == 0:
                z.add((a, b, t))
    while True:
        pool = defaultdict(list)
        desired = {enlarge(s): s for s in z}
        for triad in product(z, repeat=3):
            if (p := mul(*triad)) in desired:
                pool[desired[p]].append(triad)
        if z == pool.keys():
            return pool
        z = set(pool)


def faces(steps):
    out = set()
    target = (0, 0, 2)
    for a, b, c in product(steps, repeat=3):
        d = mul(inv(mul(a, b, c)), target)
        if d in steps:
            out.add(min(rotations((a, b, c, d))))
    return out


def prune(choices, words):
    # The shapes of the children are tested up to rotation.
    symbols = sorted(words)
    n = len(symbols)
    numbers = {s: j for j, s in enumerate(symbols)}
    neg = [numbers[inv(s)] for s in symbols]
    ident = numbers[zero]
    first = defaultdict(list)
    second = defaultdict(list)
    for w in choices:
        for v in rotations(w):
            r, e, g, b = (numbers[s] for s in v)
            first[r].append((e, g, b))
            second[r, neg[b]].append((neg[e], g))
    # Keep the possible transitions grouped by hole letter.
    by_hole = defaultdict(lambda: defaultdict(set))
    fwd = defaultdict(dict)
    need = {s for v in choices for s in v}
    for s in need:
        for triad in words[s]:
            r, m, l = (numbers[p] for p in triad)
            for e, g, b in first[r]:
                for h, u in second[m, e]:
                    x, y = b * n + g, l * n + h
                    by_hole[s][u, x].add(y)
        for (u, x), ys in by_hole[s].items():
            for y in ys:
                fwd[s][x] = fwd[s].get(x, 0) | (1 << y)

    @cache
    def pair(s, t, collapsed):
        # In the first test the adjacent hole labels must be inverses.
        # In the second they must take successive values 0 and anything.
        sets = {}
        if not collapsed:
            for (u, x), ys in by_hole[s].items():
                for y in ys:
                    for z in by_hole[t].get((neg[u], y), ()):
                        sets[x] = sets.get(x, 0) | (1 << z)
        else:
            for (u, x), ys in by_hole[s].items():
                if u == ident:
                    for y in ys:
                        if y in fwd[t]:
                            sets[x] = sets.get(x, 0) | fwd[t][y]
        return sets

    def fit(a, b):
        if len(b) < len(a):
            a, b = b, a
        for x, bits in a.items():
            while bits:
                low = bits & -bits
                if b.get(low.bit_length() - 1, 0) & (1 << x):
                    return True
                bits ^= low
        return False

    def possible(w):
        if any(not fwd[t] for t in w):
            return False
        for a, b, c, d in rotations(w)[:2]:
            for flag in (False, True):
                if fit(pair(a, b, flag), pair(c, d, flag)):
                    return True
        return False

    out = {w for w in choices if possible(w)}
    pair.cache_clear()
    return out


def run(max_charge=1, parity=True):
    words = edge_words(5, max_charge, parity)
    current = faces(words)
    series = [len(current)]
    print(
        "charge",
        max_charge,
        "parity",
        parity,
        "letters",
        len(words),
        end=": ",
        flush=True,
    )
    while current:
        print(len(current), end=" -> ", flush=True)
        new = prune(current, words)
        series.append(len(new))
        if current == new:
            print("stationary")
            break
        current = new
    if not current:
        print(0)
    return series


if __name__ == "__main__":
    assert run(0, False) == [109, 13, 0]
    assert run(1, True) == [479, 195, 15, 0]
    assert run(1, False) == [2992, 1608, 824, 242, 59, 0]
