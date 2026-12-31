"""Exact small determinants and estimates for the tree reconstruction note."""

from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from math import comb, prod
from math import factorial as f


def weights(d, k, t, p):
    return (
        sum(
            comb(d - k, j)
            * (t - 1) ** j
            * (k - (k + j) * t)
            * pow(k - 2 * (k + j - 1) * t, -1, p)
            for j in range(d - k + 1)
        )
        % p
    )


def determinant(D, p=1009):
    labels = [1, *range(3, D)]
    direct = list(combinations(labels + [D], 2)) + [(D, D)]
    paths = list(combinations_with_replacement(labels, 2))
    n = len(direct) + len(paths)
    a = []
    for t in range(-1, -1 - n, -1):
        u = {i: weights(i, 1, t, p) for i in labels + [D]}
        v = weights(D, 2, t, p)
        a.append(
            [u[i] * u[j] % p for i, j in direct]
            + [v * u[i] * u[j] % p for i, j in paths]
        )
    det = 1
    for i in range(n):
        det = det * a[i][i] % p
        for j in range(i + 1, n):
            mult = a[j][i] * pow(a[i][i], -1, p)
            a[j] = [(x - mult * y) % p for x, y in zip(a[j], a[i])]
    return n, det


def T(h, r):
    return sum(
        prod(Q(h + j, h + 2 * r + 2 - j) for j in range(1, i + 1))
        for i in range(1, r + 1)
    )


def G(h, r):
    return Q(2**h * f(h) * f((r + 1) // 2), prod(range(h + r + 3, h + 2 * r + 3)))


if __name__ == "__main__":
    print([determinant(i) for i in range(3, 7)])
    for r, H in enumerate([3, 4, 5, 6, 7, 9, 10, 11, 12], 1):
        assert T(H - 1, r) < Q(98 if H >= 5 else 90, 100)
        if r >= 3:
            assert T(3, r) < Q(4, 5)
        assert T(H, r) < Q(11, 10)
        assert G(H, r) * (7 if r == 4 else 1) > Q(5, 2)
        assert G(H + 1, r) > 5
    assert T(Q(40, 3), 10) < Q(865, 1000)
    for r in range(10, 14):
        h = 4 * r // 3 + 1
        assert 2**h * f(h) * f((r + 1) // 2) > 40 * (h + 2 * r + 2) ** r
    assert 4 * 7 * Q(4, 10) ** 2 * Q(69, 100) ** 4 > 1
    print("Arithmetic bounds hold.")
