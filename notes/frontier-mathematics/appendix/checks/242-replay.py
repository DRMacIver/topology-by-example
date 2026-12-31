"""Integer replay for the Koch projection threshold note. See the Koch arc note for error bounds."""

from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import factorial, isqrt

B = 10**36
PI = 3141592653589793238462643383279502884
E = B // 10**21
zero = (0, 0)
unit = (B, 0)
digits = list(product((-1, 0, 1), repeat=2))


def require(ok):
    if not ok:
        raise ValueError("certificate failed")


def atan(d, n):
    return sum(F((-1) ** j, (2 * j + 1) * d ** (2 * j + 1)) for j in range(n))


def verify_pi():
    lo = 16 * atan(5, 40) - 4 * atan(239, 41)
    hi = 16 * atan(5, 41) - 4 * atan(239, 40)
    require(PI < lo * B <= hi * B < PI + 1)
    require(4**113 * B < factorial(113))


@lru_cache(None)
def phase(n, d):
    n = n % d
    if 2 * n > d:
        n -= d
    a = 2 * PI * n // d
    x, y = unit
    for j in range(112, 0, -1):
        x, y = B + (-a * y) // (j * B), a * x // (j * B)
    return (x, y)


def length(z):
    return isqrt(z[0] ** 2 + z[1] ** 2)


def directions(v):
    x, y = v
    return [x, y, y - x, -x, -y, x - y]


def step(row, v, delta, j):
    # Append the jth digit in order of increasing significance.
    # v is the whole updated signed integer pair.
    z = directions(v)
    new = [[0, 0] for _ in range(6)]
    sign = 1
    dz = directions(delta)
    for i, (x, y) in enumerate(row):
        for k, f in [
            (i, 0),
            (i, 2 * z[i]),
            ((i + 1) % 6, z[i]),
            ((i - 1) % 6, z[i] + z[(i + 1) % 6]),
        ]:
            a, b = phase(f, 2 * 3**j)
            new[k][0] += sign * (x * a - y * b)
            new[k][1] += sign * (x * b + y * a)
        if dz[i] % 2:
            sign = -sign
    require(sign == 1)
    return tuple((x // (4 * B), y // (4 * B)) for x, y in new)


def total(row):
    return tuple(map(sum, zip(*row)))


def main():
    verify_pi()
    live = {(0, 0): ((B // 6, 0),) * 6}
    for j in range(1, 11):
        next_level = {}
        for v, r in live.items():
            for a, b in digits:
                if j == 1 and a == b == 0:
                    continue
                w = (v[0] + 3 ** (j - 1) * a, v[1] + 3 ** (j - 1) * b)
                s = step(r, w, (a, b), j)
                norm = sum(map(length, s))
                if norm + E < 19 * B // 100:
                    continue
                require(norm - E > 19 * B // 100 and w not in next_level)
                next_level[w] = s
        live = next_level
        print("Depth", j, "prefixes", len(live))
    require(len(live) == 12)
    print(sorted(live))
    for v, r in live.items():
        require(max(map(abs, v)) <= 2)
        x, y = total(r)
        variation = sum(length((6 * a - x, 6 * b - y)) for a, b in r)
        require(variation + 10 * E < 6 * 25 * B // 1000)
        require(length((x, y)) + E < 21 * B // 100)
        for j in range(11, 45):
            r = step(r, v, (0, 0), j)
        L = length(total(r))
        err = E + 13 * B // 3**44 + 1
        lo, hi = F(L - err, B), F(L + err, B)
        require(F("0.19960207102452") < lo <= hi < F("0.19960207102453"))
        require(F("25.0997799349") < 1 / hi**2 <= 1 / lo**2 < F("25.0997799350"))
    print("All checks passed.")


if __name__ == "__main__":
    main()
