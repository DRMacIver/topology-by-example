"""Unit-edge diagrams and exact step functions for the tree reconstruction notes."""

from collections import Counter
from fractions import Fraction

from linework import Plate, gray, ink, line, mint, pool, rust, warm
from reportlab.lib.colors import white


def skeleton(m):
    if m == 1:
        v = (None, None)
        return ((v, (v, v)), ((None, v), (None, v)))
    a, b = skeleton(m // 2)
    return (((a, a), (b, b)), ((a, b), (a, b)))


def binary(p, source, left, width, top, depth, ring=False):
    # Leaves on equal spacing. Give a short leaf its own equal share of width.
    # A branch with one short child receives at least two leaf-widths.
    def lay(node, x, w, y, parent, col=ink):
        pt = x + w / 2, y
        if parent:
            p.path([parent, pt], col, 1.15 if depth <= 18 else 1.75)
        if node is not None:
            for j, v in enumerate(node):
                c = pool if v is None else (rust if v == (None, None) else ink)
                lay(v, x + w * j / 2, w / 2, y - depth, pt, c)
        r = 1.65 if depth <= 18 else 2.7
        p.disk(*pt, r, col if node is None else ink)

    x = left + width / 2
    lay(source, left, width, top - depth, (x, top))
    p.disk(x, top, 3, white, ink, 1.1)
    if ring:
        p.disk(x, top - depth, 5.5, None, rust, 1.2)


def first(tmp):
    p = Plate(tmp, "tr-first", 155)
    for start, tree in zip([7, 234], skeleton(2)):
        binary(p, tree, start, 200, 130, 17, True)
    p.line(220, 19, 220, 143, line, 0.6)
    for x, s in [(107, "Grouped in pairs"), (334, "Interleaved")]:
        p.text(x, 7, s)
    p.done()
    p = Plate(tmp, "tr-small", 150)
    for start, tree in zip([7, 234], skeleton(1)):
        binary(p, tree, start, 200, 133, 27)
    p.line(220, 15, 220, 135, line, 0.6)
    p.text(107, 5, "A     /     Three pairs of leaves")
    p.text(334, 5, "B     /     Two pairs of leaves")
    p.done()


def grouped(tmp):
    p = Plate(tmp, "tr-grouping", 117)
    for dx, order in [(0, "AABB"), (227, "ABAB")]:
        root = (107 + dx, 86)
        p.line(*root, 107 + dx, 108, ink, 1.65)
        p.disk(107 + dx, 108, 3, white, ink, 1.15)
        for j in range(2):
            z = (dx + 57 + 100 * j, 61)
            p.line(*root, *z, ink, 1.65)
            for k in range(2):
                h = order[2 * j + k]
                x = z[0] + (2 * k - 1) * 25
                p.line(*z, x, 35, pool if h == "A" else rust, 1.5)
                p.cap(
                    x - 20,
                    4,
                    40,
                    31,
                    mint if h == "A" else warm,
                    pool if h == "A" else rust,
                )
                p.text(x, 15, h, pool if h == "A" else rust, 12)
            p.disk(*z, 2.6, ink)
        p.disk(*root, 2.6, ink)
    p.line(220, 10, 220, 107, line, 0.7)
    p.done()


def mst(tmp):
    p = Plate(tmp, "tr-cost", 137)
    z = (103, 68)
    for r, (dx, dy), a, label in [
        (3, (-60, 0), 1, "A"),
        (4, (48, 64), 0.9, "B"),
        (5, (80, -60), 0.9, "C"),
    ]:
        end = (z[0] + dx, z[1] + dy)
        p.line(*z, *end, ink, 2)
        p.disk(*end, 3, pool)
        p.text(end[0] + (-11 if dx < 0 else 11), end[1] - 4, label, pool, 10.2)
        p.text(
            z[0] + 0.5 * dx + (0 if r == 3 else 9),
            z[1] + 0.5 * dy + (6 if r == 3 else 0),
            str(r),
            gray,
        )
    p.disk(*z, 3.5, rust)
    p.text(z[0] - 7, z[1] - 15, "O", rust)
    p.line(220, 10, 220, 127, line, 0.7)
    A, B, C = (264, 66), (370, 121), (383, 14)
    p.line(*A, *B, pool, 2)
    p.line(*A, *C, pool, 2)
    p.line(*B, *C, gray, 1, dash=True)
    for point, name in zip([A, B, C], "ABC"):
        p.disk(*point, 3.7, pool)
        p.text(point[0] + (-11 if name == "A" else 11), point[1] - 3.5, name, pool)
    for x, y, u in ((312, 101, "7"), (317, 25, "8"), (387, 64, "9")):
        p.text(x, y, u, gray)
    p.done()


def guest(tmp):
    p = Plate(tmp, "tr-ghost", 138)
    v = (213, 70)
    A = (138, 104)
    B = (151, 30)
    C = (279, 95)
    paths = [
        (A, ((52, 126), (72, 80))),
        (B, ((57, 20), (112, 9))),
        (C, ((339, 125), (367, 79))),
    ]
    for o, ends in paths:
        p.line(*v, *o, ink, 1.7)
        for e in ends:
            p.line(*o, *e, ink, 1.7)
            p.disk(*e, 3, ink)
        p.disk(*o, 3, ink)
    p.line(*v, 338, 23, rust, 1.7, dash=[4, 3])
    p.text(250, 30, "t", rust, 11)
    p.disk(338, 23, 4, white, rust, 1.5)
    p.text(378, 20, "Candidate", rust, 10)
    p.disk(*v, 4, rust)
    p.text(213, 51, "o", rust, 11)
    for a, b in ((73.5, 120.5), (88.5, 86), (119.8, 13.2), (345, 83), (297, 104)):
        p.disk(a, b, 4.6, pool, white, 1.05)
    p.done()


def stems(tmp):
    p = Plate(tmp, "tr-stem", 114)
    for y, occupied in [(89, False), (27, True)]:
        p.line(24, y, 98, y, rust, 1.4, dash=True)
        p.disk(24, y, 3.3, white, rust, 1.3)
        p.line(98, y, 315, y, ink, 1.7)
        for a in [-18, 18]:
            p.line(315, y, 374, y + a, ink, 1.6)
            p.line(374, y + a, 415, y + a - 5, ink, 1.35)
            p.line(374, y + a, 415, y + a + 5, ink, 1.35)
            p.disk(374, y + a, 2.5, ink)
        p.disk(359.25, y + 13.5, 4.2, pool, white, 1)
        if occupied:
            for u in [168, 225, 262]:
                p.disk(u, y, 4.2, pool, white, 1)
            p.line(98, y + 9, 168, y + 9, pool, 0.65)
            p.line(262, y + 9, 315, y + 9, pool, 0.65)
            p.text(132, y + 13, "y", pool)
            p.text(289, y + 13, "z", pool)
        else:
            p.text(206, y + 7, "1", gray)
        p.text(61, y + 7, "t", rust)
        for x, col, label in [(98, rust, "o"), (315, ink, "v")]:
            p.disk(x, y, 3, col)
            p.text(x, y - 15, label, col, 11)
    p.line(15, 62, 426, 62, line, 0.65)
    p.done()


def pattern(tmp):
    p = Plate(tmp, "tr-words", 165)
    for y, word in [(101, "PTQPQ"), (23, "QTPQP")]:
        p.line(56, y, 386, y, ink, 1.6)
        for j, ch in enumerate("S" + word + "S"):
            x = 56 + 55 * j
            if ch == "T":
                p.line(x, y, x, y + 25, ink, 1.65)
                p.disk(x, y + 25, 2.6, ink)
            if ch in "TS":
                w = y + (25 if ch == "T" else 0)
                for direction, h, col in [(-1, "P", pool), (1, "Q", rust)]:
                    z = x + direction * 20
                    p.line(x, w, z, w + 21, col, 1.5)
                    p.tag(z, w + 21, h, col, 9, 8.2)
            else:
                col = pool if ch == "P" else rust
                p.line(x, y, x, y + 25, col, 1.5)
                p.tag(x, y + 25, ch, col, 9, 8.2)
            p.disk(x, y, 2.5, ink)
            if ch != "S":
                p.text(x, y - 15, ch, ink, 9)
        p.text(16, y - 4, "I" if word[0] == "P" else "II", gray, 11)
    p.line(15, 80, 426, 80, line, 0.55)
    p.done()


def jump(tmp):
    # Difference of derivatives per unit *volume* between the two trees.
    # Compute directly by adjoining branches, without reading the search log.
    def calc(word):
        adj = []

        def add(z):
            k = len(adj)
            adj.append([z] if k else [])
            if k:
                adj[z].append(k)
            return k

        for v in range(7):
            add(v - 1)
        for i, ch in enumerate("S" + word + "S"):
            if ch in "ST":
                v = i if ch == "S" else add(i)
                add(v)
                add(add(v))
            else:
                h = add(i)
                if ch == "Q":
                    add(h)
        assert len(adj) == 23
        out = [Fraction(0)] * 22
        for i in range(23):
            if len(adj[i]) == 2:
                continue
            dist = {i: 0}
            queue = [i]
            for x in queue:
                for y in adj[x]:
                    if y not in dist:
                        dist[y] = dist[x] + 1
                        queue.append(y)
            k = 0
            for j, m in sorted(Counter(dist.values()).items()):
                if j:
                    for r in range(m):
                        out[k] += Fraction(len(adj[i]) - 2, m)
                        k += 1
            assert k == 22
        return out

    diff = [a - b for a, b in zip(calc("PTQPQ"), calc("QTPQP"))]
    assert diff[8] == Fraction(1, 12)
    assert sum(
        ((22 - j) ** 4 - (21 - j) ** 4) * a for j, a in enumerate(diff)
    ) == 4 * 22**3 * Fraction(-25, 10648)
    p = Plate(tmp, "tr-jumps", 146)

    def x(i):
        return 49 + 16.4 * i

    def y(a):
        return 78 + 200 * float(a)

    for t, n in [
        (Fraction(1, 6), "1/6"),
        (Fraction(1, 12), "1/12"),
        (-Fraction(1, 6), "-1/6"),
        (-Fraction(1, 12), "-1/12"),
        (0, "0"),
    ]:
        p.line(x(0), y(t), x(22), y(t), line, 0.6)
        p.label(x(0) - 9, y(t) - 3, n, gray, 8.7, align="right")
    for j, a in enumerate(diff):
        if a:
            p.rect(
                x(j),
                min(y(a), y(0)),
                x(j + 1) - x(j),
                abs(y(a) - y(0)),
                mint if a > 0 else warm,
            )
        p.line(x(j), y(a), x(j + 1), y(a), pool if a >= 0 else rust, 1.8)
        p.line(x(j), y(a), x(j), y(diff[j - 1] if j else 0), ink, 0.55)
    p.line(x(22), y(diff[-1]), x(22), y(0), ink, 0.55)
    for j in range(0, 23, 2):
        p.label(x(j), 15, str(j), gray, 8.7)
    p.label(230, 2, "Ball length", ink, 9, True)
    p.label(
        50, 135, "Difference of the two step functions", ink, 10, True, align="left"
    )
    p.done()


def extracted(tmp):
    p = Plate(tmp, "tr-extract", 97)
    z = 145, 28
    p.text(223, 83, "One arm of each length", gray, 9.8)
    for j in range(-2, 5):
        x = 145 + 47 * j
        if j < 4:
            p.line(x, 28, x + 47, 28, ink, 1.75)
    p.line(*z, 145, 69, ink, 1.75)
    p.disk(145, 69, 3.5, ink)
    for j in range(-2, 5):
        p.disk(145 + 47 * j, 28, 3.5, ink)
    p.disk(98, 28, 7, None, rust, 1.25)
    p.text(98, 8, "P or Q", rust)
    p.text(171, 47, "1", pool)
    p.text(55, 44, "2", pool)
    p.text(311, 44, "4", pool)
    p.done()


def figures(tmp):
    extracted(tmp)
    first(tmp)
    grouped(tmp)
    mst(tmp)
    guest(tmp)
    stems(tmp)
    pattern(tmp)
    jump(tmp)
