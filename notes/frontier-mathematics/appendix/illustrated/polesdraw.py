"""Diagrams for the working note on rotation groups."""

from math import cos, pi, sin, sqrt

from linework import Plate, gray, ink, line, mint, pale, pool, rust
from reportlab.lib.colors import HexColor, white


def globe(p, x, y, r, flat):
    tilt = 0.26
    p.disk(x, y, r, pale, line, 1)
    for front in [False, True]:
        for j in range(-3, 4):

            def pos(t, j=j):
                v = j * 0.255
                h = v if flat else v + 0.26 * (1 - v * v) * sin(3 * t + 0.17 * j)
                rho = sqrt(1 - h * h)
                X = rho * sin(t)
                Z = rho * cos(t)
                return (x + r * X, y + r * (h * cos(tilt) - Z * sin(tilt))), Z * cos(
                    tilt
                ) + h * sin(tilt)

            for k in range(320):
                a, v = pos(k * pi / 160)
                b, w = pos((k + 1) * pi / 160)
                if (v + w >= 0) == front:
                    p.line(
                        *a,
                        *b,
                        pool if front else HexColor("#8DB4AF"),
                        1.3 if front else 0.52,
                    )
    for d in [1, -1]:
        p.disk(x, y + r * d * cos(tilt), 3.45, rust, white, 1)


def figures(tmp):
    p = Plate(tmp, "poles-sphere", 184)
    globe(p, 102, 102, 73, False)
    globe(p, 340, 102, 73, True)
    p.text(221, 119, "Conjugacy", ink, 10)
    p.line(195, 102, 247, 102, rust, 1.5, arrow=True)
    p.text(102, 5, "The orbit closures of one map")
    p.text(340, 5, "The same orbits as latitudes")
    p.done()

    p = Plate(tmp, "poles-cross", 133)
    for x in (54, 82, 143, 171):
        p.disk(x, 28, 3.4, pool if x in (54, 143) else rust)
    p.line(20, 28, 205, 28, line, 0.75)
    for x in (54, 82):
        c = pool if x == 54 else rust
        p.path([(x, 28), (x - 20, 114, x + 99, 121, x + 89, 28)], c, 1.7)
        p.text(x, 10, "A" if c == pool else "A'", c)
        p.text(x + 89, 10, "B" if c == pool else "B'", c)
    p.line(54, 121, 82, 121, rust, 1.2, arrow=True)
    p.label(
        234, 99, "An alternating order at the lowest level", ink, 10.5, True, "left"
    )
    p.label(234, 77, "A short rotation moves the green feet", gray, 10, False, "left")
    p.label(234, 62, "to the copper ones. There is no room", gray, 10, False, "left")
    p.label(234, 47, "to join both pairs on the same side", gray, 10, False, "left")
    p.label(234, 32, "without an intersection.", gray, 10, False, "left")
    p.done()

    p = Plate(tmp, "poles-band", 152)
    for x, title in [(5, "Crossing the band"), (233, "Returning to the same rim")]:
        p.text(x + 102, 139, title, ink)
        p.rect(x, 27, 204, 101, pale, None)
        p.line(x, 27, x + 204, 27, gray, 1)
        p.line(x, 128, x + 204, 128, gray, 1)
        for d in [0, 204]:
            p.line(x + d, 28, x + d, 127, line, 0.8, dash=True)
    for x in [55, 149]:
        p.path([(x, 27), (x - 12, 61, x + 43, 82, x, 128)], pool, 2)
    p.path([(293, 128), (230, 7, 414, 19, 363, 128)], rust, 2)
    for x, y, s, c in [
        (28, 73, "+", pool),
        (121, 73, "-", rust),
        (255, 73, "+", pool),
        (328, 73, "-", rust),
    ]:
        p.tag(x, y, s, c, 13, 8)
    p.text(221, 6, "Identify the two dashed edges of each panel.", gray, 9.4, False)
    p.done()
    p = Plate(tmp, "poles-side", 139)

    def w(r):
        return 69 + 14 * sin(r * 0.047) + r * 0.17

    pts = [(w(i), 12 + i) for i in range(121)]
    shifted = [(x + 47, y) for x, y in pts]
    p.path([*shifted, (211, 132), (211, 12)], None, fill=mint)
    p.path(pts, ink, 1.5)
    p.path(shifted, pool, 1.55)
    for i in (24, 64, 104):
        p.line(w(i) + 4, 12 + i, w(i) + 42, 12 + i, rust, 1.35, arrow=True)
        for x, c in [(w(i), ink), (w(i) + 47, pool)]:
            p.disk(x, i + 12, 2.6, c)
    p.line(223, 12, 223, 132, line, 0.8)
    p.label(242, 99, "A graph and its image", ink, 11, True, "left")
    p.label(242, 76, "The entire right side maps to the", gray, 10, False, "left")
    p.label(242, 61, "shaded region. Starting on the dark", gray, 10, False, "left")
    p.label(242, 46, "line, the orbit stays to its right", gray, 10, False, "left")
    p.label(242, 31, "after the first step.", gray, 10, False, "left")
    p.done()

    p = Plate(tmp, "poles-room", 155)
    for i in [0, 1]:
        x = 22 + i * 224
        p.rect(x, 18, 174, 112, pale, None)
        p.line(x, 18, x + 174, 18, line, 0.9)
        p.line(x, 130, x + 174, 130, line, 0.9)
        for k in [0, 1]:
            t = x + 26 + k * (68 if i == 0 else 24)
            pts = [
                (t + 15, 18),
                (t + 4, 44),
                (t + 54, 81),
                (t + 10, 63),
                (t + 40, 106),
                (t + 29, 130),
            ]
            p.path(pts, ink if k == 0 else pool, 2)
        p.text(
            x + 87,
            142,
            "Clearance at every height" if not i else "An overlap of the ranges",
        )
        p.text(
            x + 87,
            2,
            "The sign argument works" if not i else "The argument gives no sign",
            pool if not i else rust,
            9.6,
        )
        p.line(x + 3, 74, x + 171, 74, gray, 0.75, dash=True)
    p.done()

    p = Plate(tmp, "poles-rims", 165)
    x = 17
    p.rect(x, 13, 201, 139, pale, None)
    for j in [0, 1]:
        y = 30 + 80 * j
        p.rect(x, y, 201, 30, mint, None)
        p.line(x, y, x + 201, y, pool, 0.55)
        p.line(x, y + 30, x + 201, y + 30, pool, 0.55)
        p.label(55, y + 12, ["First band", "Second band"][j], pool, 9, True)
    p.line(x, 152, x + 201, 152, gray, 1.3)
    p.line(x, 13, x + 201, 13, gray, 1.3)
    p.line(x, 85, x + 201, 85, rust, 0.8, dash=True)
    p.path([(100, 152), (61, 45, 189, 48, 160, 152)], rust, 2)
    p.tag(47, 85, "+", pool, 12, 8)
    p.tag(128, 85, "-", rust, 12, 8)
    p.label(243, 120, "A test level between two bands", ink, 10, True, "left")
    for j, t in enumerate(
        [
            "A separating set has to reach",
            "the test level and at least one rim.",
            "It therefore crosses one of the",
            "two bands. Each band has room",
            "for both orbit tests.",
        ]
    ):
        p.label(243, 98 - j * 15, t, gray, 9.95, False, "left")
    p.done()
