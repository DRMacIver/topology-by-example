from math import pi, sin, sqrt

from linework import Plate, gray, ink, line, mint, pale, pool, rust, warm


def figures(tmp):
    def start(name, h):
        return Plate(tmp, "sfc-" + name, h)

    p = start("front", 139)
    # Show two views of the same transverse strips on a square complex
    for j, X in enumerate((15, 252)):
        c, f = ((pool, mint), (rust, warm))[j]
        for r in range(3):
            for s in range(5):
                x = X + s * 35
                y = 14 + r * 31
                col = r == 1 if j == 0 else s == 2
                p.rect(x, y, 35, 31, f if col else pale, line, 0.55)
        p.rect(X + 70, 45, 35, 31, None, ink, 1.5)
        if j == 0:
            p.line(X - 8, 60.5, X + 183, 60.5, c, 1.6, arrow=True)
            for x in (X, X + 175):
                p.line(x, 45, x, 76, pool, 1.4)
            p.line(X + 87.5, 8, X + 87.5, 113, rust, 0.9, True)
        else:
            p.line(X + 87.5, 8, X + 87.5, 113, c, 1.6, arrow=True)
            for y in (14, 107):
                p.line(X + 70, y, X + 105, y, rust, 1.4)
            p.line(X - 8, 60.5, X + 183, 60.5, pool, 0.9, True)
        p.text(
            X + 87.5,
            123,
            ["A row on the first surface", "A column on the second"][j],
            c,
        )
    p.line(212, 60, 230, 60, ink, 1.1, arrow=True)
    p.done()
    p = start("axis", 127)
    # vertical A intersects D = geodesic with endpoints -12 and 116
    X, Y = 76, 12
    pp, q = 12, 104
    mid = sqrt(pp * q)
    p.line(13, Y, 206, Y, gray, 0.8)
    p.line(X, Y, X, 121, pool, 1.8, arrow=True)
    p.arc(X + (q - pp) * 0.5, Y, (pp + q) * 0.5, (pp + q) * 0.5, 0, pi, rust, 2.1)
    for rad, st, en in [(pp, pi / 2, pi), (q, 0, pi / 2)]:
        p.arc(X, Y, rad, rad, st, en, gray, 0.75, dash=True)
        p.disk(X, Y + rad, 2.6, pool)
    p.disk(X, Y + mid, 3.7, ink)
    p.text(X - 11, Y + 92, "A", pool)
    p.text(X + 62, Y + 67, "D", rust)
    p.text(X - pp - 4, Y - 10, "-p", gray, 9)
    p.text(X + q + 4, Y - 10, "q", gray, 9)
    p.line(223, 13, 223, 116, line, 0.8)
    p.label(242, 98, "Projection to the vertical axis", ink, 10, True, "left")
    for i, t in enumerate(
        [
            "The dotted circles project the two",
            "ideal ends to heights p and q. In",
            "the logarithmic coordinate the",
            "crossing lies halfway between them.",
        ]
    ):
        p.label(242, 75 - i * 14, t, gray, 9.45, False, "left")
    p.done()
    p = start("chains", 94)
    # ordered crossing geodesics inside upper half plane
    p.line(6, 7, 222, 7, gray, 0.7)
    for r in [15, 29, 52, 84]:
        p.arc(106, 7, r, r, 0, pi, rust, 1.2)
    p.line(106, 7, 106, 92, pool, 1.45, arrow=True)
    p.text(92, 79, "A'", pool)
    p.disk(137, 38, 3.7, ink)
    p.line(231, 11, 231, 84, line, 0.75)
    p.label(247, 71, "Two chains from one point", ink, 10, True, "left")
    for i, t in enumerate(
        [
            "In each chain, going between",
            "successive copper lines costs",
            "at least the width of a collar.",
        ]
    ):
        p.label(247, 50 - i * 14, t, gray, 9.4, False, "left")
    p.done()
    p = start("tile", 114)
    for i in range(3):
        p.rect(13 + 86 * i, 20, 86, 75, mint, line, 0.6)
    p.rect(99, 5, 86, 105, warm, None)
    p.rect(99, 20, 86, 75, None, ink, 1.12)
    p.line(5, 57.5, 279, 57.5, pool, 1.7, arrow=True)
    p.line(142, 3, 142, 112, rust, 1.7, arrow=True)
    p.disk(142, 57.5, 3, ink)
    p.text(82, 64, "P", pool)
    p.text(151, 86, "Q", rust)
    p.label(302, 87, "The middle square", ink, 10, True, "left")
    for i, t in enumerate(
        [
            "Left and right edges",
            "continue a row. Top",
            "and bottom continue",
            "a column.",
        ]
    ):
        p.label(302, 67 - i * 13, t, gray, 9.4, False, "left")
    p.done()
    p = start("graphs", 88)
    for j, u in enumerate([76, 222, 369]):
        if j == 0:
            p.line(u - 29, 50, u + 29, 50, ink, 1.35)
            for s in [-1, 1]:
                p.path(
                    [
                        (u - 29, 50),
                        (u - 20, 50 + 32 * s, u + 20, 50 + 32 * s, u + 29, 50),
                    ],
                    ink,
                    1.35,
                )
            for v in [-29, 29]:
                p.disk(u + v, 50, 3.3, ink)
        elif j == 1:
            p.ellipse(u, 50, 30, 24, None, ink, 1.35)
            p.disk(u - 30, 50, 4, rust)
        else:
            p.line(u - 36, 50, u + 36, 50, ink, 1.35)
            for v in [-36, 36]:
                p.disk(u + v, 50, 4, rust)
        p.text(
            u,
            6,
            ["No marked ends", "One marked point", "Two marked points"][j],
            ink,
            9.6,
        )
    p.done()
    p = start("bumps", 84)
    for j, u in enumerate([52, 161, 274, 387]):
        if j == 0:
            p.rect(u - 29, 21, 58, 58, pale, line, 0.8)
            p.rect(u - 23, 27, 46, 46, mint, pool, 0.7, 6)
        elif j == 3:
            p.rect(u - 29, 21, 58, 58, pale, line, 0.8)
            p.rect(u - 29, 62, 17, 17, warm, rust, 0.7)
            p.disk(u - 29, 79, 3.5, rust)
        elif j == 1:
            p.rect(u - 44, 21, 88, 58, pale, line, 0.8)
            p.rect(u - 14, 27, 28, 46, mint, pool, 0.7, 3)
            p.line(u, 21, u, 79, ink, 0.9)
        else:
            p.rect(u - 29, 21, 58, 58, pale, line, 0.8)
            p.rect(u - 23, 36, 46, 28, warm, rust, 0.7, 3)
            p.line(u - 29, 50, u + 29, 50, ink, 0.9)
        p.text(
            u,
            4,
            ["Body", "Along a row", "Along a column", "Marked corner"][j],
            ink,
            9.55,
        )
    p.done()
    p = start("shear", 103)
    for j, u in enumerate((17, 249)):
        p.rect(u, 15, 176, 63, pale, line, 0.75)
        p.rect(u, 32, 176, 29, mint)
        for k in range(8):
            pts = []
            previous = None
            for i in range(61):
                t = i / 60
                s = min(1, max(0, (t - 0.27) / 0.46))
                h = s * s * (3 - 2 * s)
                x = (k + 0.5) / 8 + j * h
                if previous is not None and int(x) != int(previous):
                    # interpolate at the wrapped endpoint
                    y = 15 + 63 * ((i - 1) + (int(x) - previous) / (x - previous)) / 60
                    p.path(pts + [(u + 176, y)], pool, 1.14)
                    pts = [(u, y)]
                pts.append((u + 176 * (x % 1), 15 + 63 * t))
                previous = x
            if len(pts) > 1:
                p.path(pts, pool, 1.14)
        p.text(u + 88, 91, ["One row, cut open", "One complete twist"][j])
        for v in [u, u + 176]:
            p.line(v, 15, v, 78, gray, 0.7, True)
    p.line(207, 46, 234, 46, rust, 1.1, arrow=True)
    p.done()
    p = start("boundary", 99)
    for j, u in enumerate((14, 248)):
        top = [
            (
                u + 178 * i / 100,
                35 + (1 - j) * (5 * sin(4 * pi * i / 100) + 2 * sin(2 * pi * i / 100)),
            )
            for i in range(101)
        ]
        p.rect(u, 14, 178, 63, pale)
        p.path([(u, 14), *top, (u + 178, 14)], None, fill=mint)
        p.path(top, pool, 1.3)
        p.line(u, 14, u + 178, 14, rust, 2)
        p.rect(u, 14, 178, 63, None, line, 0.65)
        p.text(u + 89, 56, ["Smooth upper part", "Identity at the top"][j], ink, 9.4)
        p.text(
            u + 89,
            1.5,
            ["Prescribed boundary values", "Straight lower band"][j],
            rust,
            9.1,
        )
    p.line(207, 44, 234, 44, pool, 1.15, arrow=True)
    p.done()
