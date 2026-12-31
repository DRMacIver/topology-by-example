"""Geometry of the covariance bound and double cube."""

from math import exp

from reportlab.lib.colors import HexColor
from reportlab.pdfgen.canvas import Canvas


def figures(tmp, ink, pool, mint, line, gray, copper):
    def start(name, h):
        return Canvas(str(tmp / (name + ".pdf")), pagesize=(442, h), invariant=1)

    def finish(p):
        p.showPage()
        p.save()

    def label(x, y, s, c=gray, size=9, bold=False):
        p.setFillColor(c)
        p.setFont("Helvetica-Bold" if bold else "Helvetica", size)
        p.drawCentredString(x, y, s)

    def stroke(c, w=1, dash=None):
        p.setStrokeColor(c)
        p.setLineWidth(w)
        p.setDash(dash or [])

    def arrow(x, y, X, Y, c=ink):
        d = ((x - X) ** 2 + (y - Y) ** 2) ** 0.5
        u, v = (X - x) / d, (Y - y) / d
        stroke(c, 1.15)
        p.line(x, y, X, Y)
        for s in [-1, 1]:
            p.line(X, Y, X - 5 * u - 2 * s * v, Y - 5 * v + 2 * s * u)

    p = start("twoballs", 152)
    p.setLineCap(1)
    cx = 123
    cy = 82
    r = 52
    stroke(line, 0.75, [2, 2])
    p.circle(cx, cy, r)
    stroke(line, 0.5)
    p.line(22, cy, 219, cy)
    p.line(cx, cy - 54, cx, cy + 54)
    label(cx + 8, cy + 5, "x", ink, 10, True)
    for s in [-1, 1]:
        a = cx + s * r
        stroke(pool, 1.1)
        p.setFillColor(mint)
        p.circle(a, cy, r / 8, stroke=1, fill=1)
        p.setFillColor(pool)
        p.circle(a, cy, 1.5, stroke=0, fill=1)
        stroke(pool, 0.6, [2, 2])
        for j in [-1, 1]:
            p.line(a + j * r / 8, cy, a + j * r / 8, 27)
        stroke(pool, 2.5)
        p.line(a - r / 8, 27, a + r / 8, 27)
        label(a, cy + 13, ["x - r u", "x + r u"][s == 1], pool, 9.4, True)
    p.setFillColor(ink)
    p.circle(cx, cy, 2.2, stroke=0, fill=1)
    arrow(189, cy, 216, cy)
    label(202, cy + 7, "u", ink, 10, True)
    label(cx, 5, "Two balls, separated in projection", gray, 9.5)
    stroke(line, 0.6)
    p.line(229, 8, 229, 144)
    ox = 336
    oy = 32
    stroke(line, 0.75)
    p.line(242, oy, 431, oy)
    p.line(ox, oy, ox, 138)

    def y(t):
        return oy + 99 * exp(-0.5 * t**2)

    path = p.beginPath()
    for k in range(173):
        t = (k - 86) / 27
        (path.moveTo if not k else path.lineTo)(ox + t * 27, y(t))
    stroke(ink, 1.5)
    p.drawPath(path)
    for i in [-1, 1]:
        a = ox + i * 27
        stroke(pool, 0.65, [2, 2])
        p.line(a, oy, a, y(i))
        stroke(pool, 3)
        p.line(a - 27 / 8, oy, a + 27 / 8, oy)
        p.setFillColor(pool)
        p.circle(a, y(i), 2.5, fill=1, stroke=0)
        label(a, 20, ["-1", "+1"][i == 1], pool, 9, True)
    label(ox, 20, "0", gray)
    label(ox, 5, "Gaussian weight at both centres", gray, 9.1)
    finish(p)

    p = start("dualcube", 133)
    p.setLineCap(1)
    p.setLineJoin(1)
    letters = ["A", "B", "C", "D"]
    for i in [-1, 1]:
        for j in [-1, 1]:
            a, b = 65 + (i - 1) * 24, 73 + (j - 1) * 24
            stroke(ink, 0.85)
            p.setFillColor(mint if i == j else HexColor("#FBEDE5"))
            p.rect(a, b, 48, 48, fill=1, stroke=1)
            col = pool if i == j else copper
            label(a + 24, b + 19, "+" if i == j else "-", col, 14, True)
    for i in [-1, 0, 1]:
        for j in [-1, 0, 1]:
            ix = abs(i) + 2 * abs(j)
            a, b = 65 + 48 * i, 73 + 48 * j
            p.setFillColor(ink)
            p.circle(a, b, 1.65, fill=1, stroke=0)
            label(
                a + (7 if i < 1 else -7),
                b + (4 if j < 1 else -10),
                letters[ix],
                ink,
                7.5,
                True,
            )
    arrow(127, 73, 152, 73)
    for j in range(2):
        x = 164 + j * 64
        col = pool if j == 0 else copper
        p.setFillColor(mint if j == 0 else HexColor("#FBEDE5"))
        stroke(col, 1.15)
        p.rect(x, 46, 54, 54, fill=1, stroke=1)
        for k in range(4):
            a, b = x + 54 * (k % 2), 46 + 54 * (k // 2)
            label(
                a + (7 if k % 2 == 0 else -7),
                b + (4 if k < 2 else -10),
                letters[k],
                ink,
                8,
                True,
            )
        label(x + 27, 69, "+" if not j else "-", col, 14, True)
    arrow(297, 73, 321, 73)
    x, y, r = 380, 73, 47
    p.setFillColor(HexColor("#FBEDE5"))
    stroke(ink, 1)
    p.circle(x, y, r, fill=1, stroke=0)
    q = p.beginPath()
    q.moveTo(x - r, y)
    q.curveTo(x - r, y + 0.5523 * r, x - 0.5523 * r, y + r, x, y + r)
    q.curveTo(x + 0.5523 * r, y + r, x + r, y + 0.5523 * r, x + r, y)
    q.curveTo(x + r, y - 13, x - r, y - 13, x - r, y)
    p.setFillColor(mint)
    p.drawPath(q, stroke=0, fill=1)
    stroke(ink, 1)
    p.circle(x, y, r)
    stroke(gray, 0.65, [2, 2])
    p.bezier(x + r, y, x + r, y + 13, x - r, y + 13, x - r, y)
    stroke(ink, 1)
    p.bezier(x + r, y, x + r, y - 13, x - r, y - 13, x - r, y)
    label(x, y + 17, "+", pool, 14, True)
    label(x, y - 29, "-", copper, 14, True)
    label(65, 6, "Flat torus of side two")
    label(223, 6, "Glue matching edges")
    label(x, 6, "Round sphere")
    finish(p)
