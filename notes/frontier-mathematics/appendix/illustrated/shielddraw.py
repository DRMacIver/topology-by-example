"""Diagrams for the exact threshold example. Unmarked vertices are degree two."""

from linework import Plate, gray, ink, line, mint, pale, pool, rust
from reportlab.lib.colors import white


def b1(p, x, y, a, sx=1, sy=1, base=False, start=None):
    def loc(t, u):
        return (x + t * sx, y + u * sy)

    c = pool if a else rust
    w = 1.7 if base else 1.65
    q = loc(27, 0)
    if start:
        p.path([start, (x, y), q], c, w)
    else:
        p.line(x, y, *q, c, w)
        p.disk(*loc(13.5, 0), 1.9, white, c, 1)
    for i in [-1, 1]:
        site = loc(44, i * 12)
        p.path([q, site], c, w)
        for j in (-1, 1) if a and i == 1 else (() if a else [0]):
            tip = loc(61, i * 12 + j * 7)
            p.line(*site, *tip, c, w)
            p.disk(*tip, 2.65, c)
        if a:
            p.disk(*site, 2.65, c)
        else:
            p.disk(*site, 1.9, white, c, 1)
    p.disk(*q, 2.5, c)
    if base:
        p.disk(x, y, 3.15, white, ink, 1.45)


def figures(tmp):
    p = Plate(tmp, "sh-main", 163)
    for x, a in [(108, True), (334, False)]:
        for dx in [-1, 1]:
            for dy in [-1, 1]:
                kind = dy == 1 if a else dx == 1
                b1(
                    p,
                    x + dx * 11,
                    90 + dy * 36,
                    kind,
                    1.34 * dx,
                    1.34,
                    start=(x, 90 + dy * 10),
                )
                p.disk(x + dx * 11, 90 + dy * 36, 1.9, white, pool if kind else rust, 1)
        p.line(x, 80, x, 100, ink, 2.5)
        for y in (80, 100):
            p.disk(x, y, 3.1, ink)
        p.text(
            x, 5, "I     /     Like with like" if a else "II     /     Mixed pairs", ink
        )
    p.line(221, 24, 221, 159, line, 0.7)
    p.done()

    p = Plate(tmp, "sh-base", 111)
    for dx in [0, 226]:
        b1(p, 36 + dx, 59, not dx, 2.35, 2.1, True)
        p.text(
            107 + dx,
            6,
            ("A    /    Two at one site" if not dx else "B    /    One at each site"),
            pool if not dx else rust,
        )
        p.text(32 + dx, 70, "root", gray, 8, False)
    p.line(221, 13, 221, 105, line, 0.65)
    p.done()
    p = Plate(tmp, "sh-cut", 149)
    p.rect(0, 0, 271, 149, pale, r=4)
    for x, y, x1, y1 in [
        (26, 73, 191, 73),
        (191, 73, 255, 126),
        (191, 73, 255, 20),
        (255, 126, 266, 138),
        (245, 29, 263, 31),
        (26, 73, 16, 51),
        (26, 73, 9, 94),
    ]:
        p.line(x, y, x1, y1, ink if x1 not in [16, 9] else line, 1.55)
    p.path([(26, 73), (191, 73), (255, 126)], pool, 2)
    p.line(191, 73, 255, 20, rust, 2)
    p.disk(26, 73, 3.6, white, ink, 1.25)
    p.text(24, 36, "root", gray, 9, False)
    p.disk(191, 73, 2.7, ink)
    p.disk(255, 126, 3.7, pool)
    p.disk(255, 20, 3.7, rust)
    p.label(238, 126, "x", pool, 11, True)
    p.label(238, 13, "y", rust, 11, True)
    p.line(26, 57, 191, 57, gray, 0.8)
    for x in [26, 191]:
        p.line(x, 53, x, 61, gray, 0.85)
    p.text(108, 43, "at least x / 2", ink, 10, True)
    p.text(108, 109, "Inside one branch", pool, 10, True)
    A, B, C = (305, 62), (417, 113), (417, 21)
    p.line(*A, *B, ink, 1.75)
    p.line(*B, *C, ink, 1.75)
    p.line(*A, *C, rust, 1.7, True)
    for z, col in [(A, ink), (B, pool), (C, rust)]:
        p.disk(*z, 3.55, col)
    p.text(308, 74, "outside", gray, 9, False)
    p.text(431, 108, "x", pool, 11)
    p.text(431, 16, "y", rust, 11)
    p.text(356, 132, "In the sample", pool, 10, True)
    p.text(356, 21, "longest edge", rust, 9, False)
    p.done()
    p = Plate(tmp, "sh-group", 131)
    for j, s in enumerate(["AAQQ", "AQAQ"]):
        d = j * 224
        p.text(d + 108, 117, ["Together", "Apart"][j])
        p.line(d + 108, 69, d + 108, 102, ink, 1.55)
        p.disk(d + 108, 102, 2.85, white, ink)
        for k in range(2):
            a = (d + 55 + 106 * k, 51)
            p.line(d + 108, 69, *a, ink, 1.5)
            for i in range(2):
                x = a[0] + (2 * i - 1) * 24
                diff = s[2 * k + i] == "A"
                c = pool if diff else gray
                p.line(*a, x, 24, c, 1.5)
                p.cap(x - 20, 4, 40, 22, mint if diff else pale, c)
                p.text(x, 11, "P – Q" if diff else "Q", c, 10)
            p.disk(*a, 2.5, ink)
        p.disk(d + 108, 69, 2.5, ink)
    p.line(220, 10, 220, 120, line, 0.7)
    p.done()
    p = Plate(tmp, "sh-one", 96)
    for dx, k in [(6, 1), (235, 0)]:
        a, b = (dx + 70, 46), (dx + 130, 46)
        p.line(*a, *b, ink, 1.7)
        p.disk(*a, 2.6, ink)
        p.disk(*b, 2.6, ink)
        for i in [1, -1]:
            u = a if k or i > 0 else b
            v = (u[0] + (-46 if u == a else 46), u[1] + i * 33)
            p.line(*u, *v, pool, 1.9)
            p.disk(*v, 2.55, pool)
            p.disk(0.35 * u[0] + 0.65 * v[0], 0.35 * u[1] + 0.65 * v[1], 3.7, rust)
        p.text(dx + 103, 75, "Cost  u + v" if k else "Cost  u + v + 1", ink, 10)
    p.line(220, 8, 220, 87, line, 0.7)
    p.done()
