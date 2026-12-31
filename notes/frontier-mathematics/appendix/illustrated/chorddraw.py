"""Figures for the boundary theorem."""

from math import cos, sin

from linework import Plate, gray, ink, line, mint, pale, pool, rust, warm
from reportlab.lib.colors import white


def figures(tmp, *palette):
    p = Plate(tmp, "bdry-front", 202)
    # Two arcs of a Jordan curve separated by a convex open region.
    left = [(47, 54), (34, 89), (47, 124)]
    right = [(394, 55), (410, 99), (394, 143)]
    outline = [
        left[0],
        (38.33, 65.67),
        (34, 76),
        left[1],
        (34, 102),
        (38.33, 112.33),
        left[2],
        (85, 169, 123, 181, 171, 163),
        (199, 151, 204, 193, 242, 189),
        (309, 186, 306, 157, 342, 164),
        (365, 171, 382, 159, 394, 143),
    ]
    outline += [
        (405, 120),
        (410, 110),
        right[1],
        (410, 86),
        (405, 74),
        right[0],
        (384, 27, 344, 8, 315, 22),
        (272, 44, 262, 12, 212, 16),
        (183, 20, 168, 36, 151, 24),
        (114, 7, 77, 11, 47, 54),
    ]
    p.path(outline, ink, 1.65, fill=pale)
    for i, a in enumerate(left):
        for b in right:
            p.line(*a, *b, [pool, ink, rust][i], 0.96)
    for i, a in enumerate(left):
        p.disk(*a, 4.3, [pool, ink, rust][i], white, 0.8)
        p.text(a[0] - 15, a[1] - 3, "abc"[i], [pool, ink, rust][i], 11)
    for i, b in enumerate(right):
        p.disk(*b, 4.3, ink, white, 0.8)
        p.text(b[0] + 15, b[1] - 3, "xyz"[i], ink, 11)
    p.done()

    p = Plate(tmp, "bdry-stars", 129)
    # Show cycles with a shared angle and why the disjoint case is excluded.
    for i, x in enumerate((60, 220, 380)):
        a, b, c, d = [
            (x + dx, dy) for dx, dy in [(-38, 97), (38, 97), (38, 39), (-38, 39)]
        ]
        arr = [a, b, c, d]
        if i == 0:
            p.path([a, b, c], pool, 2.1)
            p.path([c, d, a], ink, 1.3)
            v = (x - 54, 23)
            p.path([a, v, c], rust, 1.35)
            p.disk(*v, 3.2, white, rust, 1.4)
        else:
            p.line(*a, *b, pool, 2.1)
            p.line(*c, *d, pool, 2.1)
            p.line(*a, *d, ink, 1.3)
            p.line(*c, *b, ink, 1.3)
            if i == 1:
                p.line(*a, *c, rust, 1.2)
                p.line(*d, *b, rust, 1.2)
            else:
                p.path([a, b, c], rust, 1.9, fill=warm)
                p.line(*a, *c, rust, 1.9)
        for node in arr:
            p.disk(*node, 3.45, ink)
        p.text(
            x,
            111,
            ["Two adjacent edges", "Disjoint images?", "An extra triangle"][i],
            ink,
            10.4,
        )
        p.text(
            x,
            4,
            ["Two completions", "Both completions", "Impossible"][i],
            gray,
            9.4,
            False,
        )
    p.done()

    p = Plate(tmp, "bdry-shared", 121)
    # No common initial part in the source. A tree-like target would lose that fact.
    a = (22, 55)
    b = (175, 98)
    c = (147, 19)
    p.path([b, a, c], pool, 1.65)
    B = (255, 55)
    A = (303, 55)
    W = (420, 98)
    V = (389, 19)
    p.path([W, A, V], ink, 1.5)
    p.line(*B, *A, rust, 3.1)
    p.line(217, 11, 217, 110, line, 1.0)
    for q, l, dx, dy in [
        (a, "p", -10, 0),
        (b, "q", 11, -3),
        (c, "r", 11, -3),
        (B, "B", -11, -3),
        (A, "A", 0, 9),
        (W, "U", 11, -3),
        (V, "V", 11, -3),
    ]:
        p.disk(*q, 3.8, ink)
        p.text(q[0] + dx, q[1] + dy, l, ink, 11)
    p.text(103, 106, "Source", pool, 10.5)
    p.text(292, 106, "Forbidden image", rust, 10.5)
    p.text(90, 2, "Only  p  is shared", gray, 9.1, False)
    p.text(329, 2, "A positive length is shared", gray, 9.1, False)
    p.done()

    p = Plate(tmp, "bdry-count", 117)
    p.path(
        [
            (42, 108),
            (24, 98, 51, 85, 42, 70),
            (34, 55, 51, 53, 42, 36),
            (37, 22, 38, 19, 42, 8),
        ],
        pool,
        1.45,
    )
    p.path(
        [
            (400, 108),
            (415, 94, 386, 81, 400, 70),
            (414, 59, 391, 47, 400, 36),
            (410, 25, 407, 18, 400, 8),
        ],
        pool,
        1.45,
    )
    p.line(42, 70, 400, 70, gray, 1.0, dash=True)
    p.line(42, 36, 400, 36, pool, 1.7)
    for x in [42, 400]:
        for y in (36, 70):
            p.disk(x, y, 3.6, ink)
    for x, k in [(65, 0), (228, 1), (324, 0)]:
        p.disk(x, 70, 3.15, rust)
    for x, y in [
        (98, 56),
        (143, 82),
        (220, 97),
        (265, 43),
        (181, 64),
        (353, 88),
        (317, 50),
    ]:
        p.disk(x, y, 2, rust)
    p.text(26, 68, "p", ink, 11)
    p.text(415, 68, "q", ink, 11)
    p.text(215, 12, "An approximating chord avoids the countable set", pool, 10)
    p.text(325, 99, "Obstructions", rust, 9.6)
    p.done()

    p = Plate(tmp, "bdry-contacts", 164)
    p.rect(98, 9, 241, 146, pale, ink, 1.6)
    # A ball with a pair of contacts and two visible triples on the opposite side
    p.disk(171, 82, 73, mint, pool, 1.1)
    p.line(98, 82, 171, 82, gray, 1.0, dash=True)
    p.line(171, 82, 171, 155, gray, 1.0, dash=True)
    p.line(98, 82, 171, 155, pool, 1.45)
    p.disk(171, 82, 2.7, ink)
    p.text(180, 69, "z", ink, 10.5)
    for u, v in [(130, 145), (22, 37)]:
        p.path([(98, 82), (339, v + 5), (339, u - 5)], None, fill=warm)
        for y in [u, (u + v) / 2, v]:
            p.line(98, 82, 339, y, rust, 0.96)
            p.disk(339, y, 2.95, rust)
    for q in [(98, 82), (171, 155)]:
        p.disk(*q, 3.8, ink)
    p.text(86, 79, "p", ink, 11)
    p.text(183, 137, "q", ink, 11)
    p.text(48, 102, "Contact", pool, 10.1)
    p.text(388, 133, "First triple", rust, 10.1)
    p.text(388, 25, "Second triple", rust, 10.1)
    p.done()

    p = Plate(tmp, "bdry-cone", 142)
    p.path(
        [
            (54, 8),
            (46, 14),
            (64, 25),
            (42, 41),
            (52, 57),
            (29, 64),
            (38, 70),
            (55, 76),
            (36, 105),
            (43, 126),
        ],
        ink,
        1.4,
    )
    p.path([(52, 57), (208, 114), (208, 82)], None, fill=mint)
    p.path([(55, 76), (208, 100), (208, 132)], None, fill=warm)
    for y in (87, 97, 107):
        p.line(52, 57, 208, y, pool, 1.05)
    for y in (104, 114, 124):
        p.line(55, 76, 208, y, rust, 0.96)
    p.disk(52, 57, 3.7, pool)
    p.disk(55, 76, 3.7, rust)
    p.text(40, 50, "p", pool, 11)
    p.text(26, 80, "p(j)", rust, 10)
    p.text(146, 25, "Initial cones", ink, 10.2)
    p.line(226, 10, 226, 132, line, 1.1)
    # Smooth radial bump and the direction of the inward chord
    base = (252, 70)
    v = []
    for i in range(81):
        t = i / 40 - 1
        r = 157 * (1 - t * t) ** 2
        v.append((base[0] + r * cos(t * 0.81), base[1] + r * sin(t * 0.81)))
    p.path(v, pool, 1.25, fill=mint)
    p.path(
        [(428, 11), (427, 28, 409, 38, 409, 70), (409, 102, 430, 110, 419, 138)],
        ink,
        1.45,
    )
    p.line(*base, 409, 70, pool, 1, dash=True)
    p.disk(*base, 3.65, pool)
    p.disk(409, 70, 3.65, rust)
    p.text(246, 57, "p", pool, 11)
    p.text(424, 66, "w", rust, 11)
    p.text(314, 12, "First contact with a bump", ink, 10.2)
    p.done()

    p = Plate(tmp, "bdry-cone2", 128)
    a, b = (32, 24), (409, 24)
    p.path(
        [a, (20, 38), (44, 46), (28, 53), (51, 66), (26, 76), (40, 93), (17, 112)],
        ink,
        1.5,
    )
    p.line(*a, *b, gray, 1.2)
    p.line(44, 46, 409, 24, pool, 1.35)
    p.path([(44, 46), (321, 73), (321, 109)], None, fill=mint)
    for y in (76, 89, 102):
        p.line(44, 46, 321, y, rust, 1.0)
        p.disk(321, y, 3.15, rust)
    p.disk(*a, 3.6, ink)
    p.disk(*b, 3.6, ink)
    p.disk(44, 46, 3.6, pool)
    p.text(34, 6, "p", ink, 11)
    p.text(409, 6, "q", ink, 11)
    p.text(68, 60, "p(h)", pool, 10)
    p.text(219, 9, "Chord axis", gray, 9.6, False)
    p.text(208, 99, "Positive slopes", rust, 10)
    p.text(354, 87, "Targets", ink, 9.4, False)
    p.done()

    p = Plate(tmp, "bdry-lens", 148)
    a, b, c = (74, 67), (366, 67), (220, 118)
    rim = [(x, 67 + 51 * (1 - ((x - 220) / 146) ** 2)) for x in range(74, 367, 2)]
    p.path(rim + [(x, 134 - y) for x, y in rim[::-1]], None, fill=mint)
    p.path(rim, pool, 1.1)
    p.path([(x, 134 - y) for x, y in rim], pool, 1.1)
    p.line(7, 67, *a, ink, 2.1)
    p.line(*b, 433, 67, ink, 2.1)
    p.line(*a, *b, gray, 1, dash=True)
    p.path([a, c, b], rust, 1.7)
    for q, l, dx, dy in [(a, "p", 0, -17), (b, "q", 0, -17), (c, "w", 0, 10)]:
        p.disk(*q, 3.75, ink)
        p.text(q[0] + dx, q[1] + dy, l, ink, 11)
    p.text(220, 43, "Two usable chords", rust, 10.3)
    p.done()
