"""Signed collar and bridge diagrams."""

import itertools
from math import atan2, cos, pi, sin

from linework import Plate, gray, ink, line, mint, pale, pool, rust, warm
from reportlab.lib.colors import white


def figures(tmp, *palette):
    p = Plate(tmp, "cut-relation", 139)
    nodes = [(64, "3-sphere"), (221, "Product bundle"), (378, "Twisted bundle")]
    for i, (x, n) in enumerate(nodes):
        p.text(x, 120, n, ink, 11.2)
        p.disk(x, 84, 23, mint if i < 2 else warm, pool if i < 2 else rust, 1.25)
        p.arc(x, 84, 23, 8, 0, -pi, gray, 1.0)
        p.arc(x, 84, 23, 8, 0, pi, gray, 0.92, dash=True)
        if i == 0:
            p.arc(x, 84, 10, 23, -pi / 2, pi / 2, pool, 1.1)
            p.arc(x, 84, 10, 23, pi / 2, 1.5 * pi, pool, 0.7, dash=True)
        else:
            col = pool if i == 1 else rust
            p.arc(x, 84, 9, 23, -pi / 2, pi / 2, col, 1)
            p.arc(x, 84, 9, 23, pi / 2, 1.5 * pi, col, 0.8, dash=True)
            p.line(
                x - 11, 93, x + (11 if i == 1 else -11), 93, col, 1.35, arrow=True
            ) if i == 1 else p.line(x + 11, 93, x - 11, 93, col, 1.35, arrow=True)
            p.line(x - 11, 75, x + 11, 75, col, 1.35, arrow=True)
        p.text(x, 45, ["Orientable", "Orientable", "Nonorientable"][i], gray, 9, False)
    for a, b in itertools.pairwise(nodes):
        l = a[0] + 32
        r = b[0] - 32
        p.line(l, 84, r, 84, pool, 1.8)
        p.text((l + r) / 2, 92, "Bound 2", pool, 10)
    p.path([(64, 37), (64, 18), (173, 18)], rust, 1.45)
    p.path([(378, 37), (378, 18), (269, 18)], rust, 1.45)
    p.text(221, 14, "No such map", rust, 10.5)
    p.done()

    p = Plate(tmp, "cut-model", 227)
    x, y = 134, 117
    p.disk(x, y, 98, mint, pool, 1.3)
    p.disk(x, y, 88, white)
    for xx, c, m in [(x - 36, pool, mint), (x + 36, rust, warm)]:
        p.disk(xx, y, 25, m)
        p.disk(xx, y, 17, white, c, 1.3)
    p.disk(329, y, 48, pale, ink, 1.3)
    p.disk(329, y, 37, white)
    p.text(x - 36, y - 4, "B", pool, 12)
    p.text(x + 36, y - 4, "C", rust, 12)
    p.text(329, y - 4, "D", ink, 12)
    p.text(x, y + 65, "A", pool, 12)
    for xc, r, l, t, c in (
        (x, 98, 1, pi * 0.70, pool),
        (x - 36, 17, 1, pi * 0.42, pool),
        (x + 36, 17, -1, pi * 0.58, rust),
        (329, 48, 1, pi * 0.66, ink),
    ):
        p.arc(xc, y, r, r, t - l * 0.67, t, c, 1.8, arrow=8)
    p.text(x, 4, "Disk with two holes", gray, 10, True)
    p.text(329, 4, "Filling disk", gray, 10, True)
    p.done()

    p = Plate(tmp, "cut-switch", 120)
    for j, mid in enumerate((100, 342)):
        p.text(mid, 105, "Input matching" if j == 0 else "Output matching", ink, 11)
        loc = {
            "A": (mid - 59, 75),
            "D": (mid + 59, 75),
            "B": (mid - 59, 20),
            "C": (mid + 59, 20),
        }
        for a, b in ("AD", "BC"):
            p.line(*loc[a], *loc[b], gray, 0.95, dash=True)
        for a, b in (("AB", "CD"), ("AC", "BD"))[j]:
            p.line(*loc[a], *loc[b], white, 6.3)
            p.line(*loc[a], *loc[b], pool if "A" in a + b else rust, 1.88)
        for letter, q in loc.items():
            p.tag(*q, letter, rust if letter == "D" else ink, 11, 9.7)
    p.line(191, 48, 251, 48, ink, 1.27, arrow=8)
    p.done()

    # One cut per open bridge and two ways to identify the pieces.
    p = Plate(tmp, "cut-levels", 146)
    for y, c, t in [(107, "X", "Before"), (36, "Y", "After")]:
        p.text(21, y - 4, c, ink, 12)
        for j in range(2):
            yy = y + 14 - 28 * j
            l = 70
            r = 370
            p.rect(l, yy - 9, 150, 18, mint)
            p.rect(l + 150, yy - 9, 150, 18, warm)
            p.line(l, yy - 9, r, yy - 9, line, 0.8)
            p.line(l, yy + 9, r, yy + 9, line, 0.8)
            p.line(220, yy - 10, 220, yy + 10, ink, 1.3, True)
            p.text(146, yy - 3.25, "Left " + str(j), pool, 9.5)
            p.text(295, yy - 3.25, "Right " + str(j if c == "X" else 1 - j), rust, 9.5)
            for x, d in ((55, pool), (385, rust)):
                p.line(
                    x + (0 if x < 220 else -15),
                    yy,
                    x + (15 if x < 220 else 0),
                    yy,
                    d,
                    1,
                )
                p.disk(x, yy, 4.6, d)
    p.done()

    p = Plate(tmp, "cut-square", 145)
    p.text(32, 128, "First gluing", ink, 10.2)
    p.text(38, 55, "Second gluing", ink, 10.2)
    for l, y in enumerate((92, 19)):
        p.rect(16, y, 76, 23, pale)
        p.rect(350, y, 76, 23, pale)
        p.rect(147, y, 148, 23, warm if l else mint)
        col = rust if l else pool
        for x, lab in [
            (91, "A"),
            (147, "C" if l else "B"),
            (295, "B" if l else "C"),
            (350, "D"),
        ]:
            p.line(x, y, x, y + 23, col, 1.3)
            p.text(x, y + 27, lab, col, 9.4)
        p.text(52, y + 8, "z", ink, 10.5)
        p.text(221, y + 8, "h(z)" if l else "z", col, 10)
        p.text(386, y + 8, "h(h(z))" if l else "z", ink, 10)
        for a, b in [(94, 143), (299, 346), (161, 194), (248, 281)]:
            p.line(a, y + 11, b, y + 11, col, 1.35, arrow=True)
    p.done()

    # Alternating signs for a simultaneous change on many disjoint collars.
    p = Plate(tmp, "cut-chain", 104)
    for idx, (name, sign) in enumerate(
        [
            ("Left", "+"),
            ("Cylinder", "+"),
            ("Spacer", "-"),
            ("Cylinder", "-"),
            ("Spacer", "+"),
            ("Cylinder", "+"),
            ("Right", "-"),
        ]
    ):
        x = 4 + 63 * idx
        col = pool if sign == "+" else rust
        p.cap(x, 36, 54, 29, mint if col == pool else warm, col)
        p.text(x + 27, 74, name, ink, 9.8)
        p.text(x + 27, 45, sign, col, 18)
        if idx % 2 == 1:
            p.path([(x - 20, 32), (x - 20, 26), (x + 74, 26), (x + 74, 32)], gray, 0.85)
            p.text(x + 27, 12, "Block " + str(1 + idx // 2), gray, 9.2)
        if idx < 6:
            p.line(x + 54, 50, x + 63, 50, ink, 1)
    p.done()
    # The graph of a primitive cooriented surface.
    p = Plate(tmp, "cut-cycles", 130)
    pts = [(39, 65), (103, 99), (105, 31)]
    p.line(*pts[1], *pts[0], rust, 1.55, arrow=False)
    p.line(*pts[2], *pts[0], rust, 1.55)
    for v, w in [(pts[1], pts[0]), (pts[2], pts[0])]:
        a = (v[0] + w[0]) / 2
        b = (v[1] + w[1]) / 2
        p.arrow(a, b, atan2(w[1] - v[1], w[0] - v[0]), rust, 8)
    for v in pts:
        p.disk(*v, 6, ink)
    p.text(71, 7, "Tube on one side", gray, 9.5)
    p.line(145, 20, 145, 113, line, 0.8)
    p.line(295, 20, 295, 113, line, 0.8)
    for i, x in enumerate([218, 368]):
        p.disk(x, 69, 37, None, pool, 1.5)
        for j in range((4, 1)[i]):
            a = pi / 2 + 2 * pi * j / (4, 1)[i]
            p.disk(x + 37 * cos(a), 69 + 37 * sin(a), 6, ink)
            a += pi / (4, 1)[i]
            p.arrow(x + 37 * cos(a), 69 + 37 * sin(a), a + pi / 2, pool, 8)
    p.text(218, 7, "Periods divisible by 4", gray, 9.5)
    p.text(368, 7, "One cut", pool, 9.5)
    p.done()

    # Sign pattern of an ordered compound tuple.
    p = Plate(tmp, "cut-atoms", 150)
    for j, x in enumerate((92, 346)):
        p.text(
            x, 134, "One mutual maximum" if not j else "Four mutual maxima", ink, 10.2
        )
        for i in range(1 + j):
            y = 76 + (29 - i * 58) * j
            p.tag(x - 50, y, "x" + (str(i) if j else ""), ink, 11, 12)
            p.tag(x + 50, y, "y" + (str(i) if j else ""), ink, 11, 12)
            p.line(x - 38, y, x + 38, y, rust if i else pool, 1.8)
            if j:
                p.text(
                    x,
                    y + (-18 if i else 6),
                    "-1" if i else "+1",
                    rust if i else pool,
                    11,
                )
        if j:
            for s in (1, -1):
                p.line(x - 40, 76 + s * 23.2, x + 40, 76 - s * 23.2, white, 6)
                p.line(x - 40, 76 + s * 23.2, x + 40, 76 - s * 23.2, pool, 1.8)
            p.text(x - 33, 72, "+1", pool, 10)
            p.text(x + 33, 72, "+1", pool, 10)
        p.text(x, 6, ["Simple", "Compound, up to a global sign"][j], gray, 9.5, False)
    p.line(219, 16, 219, 132, line, 0.7)
    p.done()
