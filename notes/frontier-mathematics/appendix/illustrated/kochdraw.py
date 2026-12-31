"""Vector diagrams for the informal projection note."""

import itertools
from cmath import exp, pi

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

    p = start("fourways", 179)
    z = exp(1j * pi / 3)
    p.setLineCap(1)
    p.setLineJoin(1)
    p.setLineWidth(0.6)
    p.setStrokeColor(line)
    a, b = 8 + 36j, 434 + 36j

    def edge(a, b):
        p.line(a.real, a.imag, b.real, b.imag)

    def iterate(a, b, depth, j=None):
        if not depth:
            p.setStrokeColor((ink, pool, copper, ink)[j])
            edge(a, b)
            return
        h = (b - a) / 3
        four = [a, a + h, a + h * (1 + z), b - h, b]
        if j is None:
            p.setLineWidth(0.7)
            p.setDash([2, 2])
            for l, r in itertools.pairwise(four):
                edge(l, r)
            p.setDash([])
            p.setLineWidth(0.88)
        for i, (l, r) in enumerate(itertools.pairwise(four)):
            iterate(l, r, depth - 1, i if j is None else j)

    iterate(a, b, 5)
    for j, t in enumerate([0, 1 / 3, 1 / 2, 2 / 3, 1]):
        p.setFillColor(ink)
        p.circle(8 + 426 * t, 36 + (123 if j == 2 else 0), 2.2, stroke=0, fill=1)
    label(
        221,
        8,
        "The four first-level pieces after five steps. Each carries a quarter of the probability.",
        ink,
        10,
    )
    finish(p)

    p = start("deadlines", 123)
    x = lambda j: 22 + j * 28.4
    p.setLineWidth(0.9)
    p.setStrokeColor(line)
    p.line(x(0), 75, x(14), 75)
    for j in range(15):
        p.setFillColor(ink if j in (0, 14) else copper if j == 11 else line)
        p.circle(x(j), 75, 4.2 if j in (0, 14, 11) else 2, stroke=0, fill=1)
    label(x(1), 93, "Previous event", ink, 9.4, True)
    label(x(11), 93, "Next event", copper, 9.4, True)
    label(x(13.6), 93, "Deadline", ink, 9.4, True)
    for a, b, t, col in [
        (0, 11, "Gap of 11 places", gray),
        (11, 14, "4 choices", copper),
    ]:
        p.setStrokeColor(col)
        p.setLineWidth(1.25)
        p.line(x(a) + 1.4, 60, x(b) - 1.4, 60)
        for k in (x(a) + 1.4, x(b) - 1.4):
            p.line(k, 60, k, 65)
        label(x((a + b) / 2), 46, t, col, 9.3)
    label(
        221,
        14,
        "Counting backwards from the deadline gives the smaller number. Include the deadline itself.",
        ink,
        10,
    )
    finish(p)

    p = start("envelopes", 143)
    x = lambda j: 423 - 13.62 * j
    ev = {21, 19, 16, 13, 9}

    def band(y, a, b, first, last, tx, shade):
        label(56, y - 3, tx, ink, 9.4, True)
        for j in range(first, last - 1, -1):
            p.setStrokeColor(line)
            p.setLineWidth(0.45)
            if a >= j >= b:
                p.setFillColor(mint)
                p.rect(x(j) - 6.81, y - 8, 13.62, 16, fill=1, stroke=1)
                if j in ev:
                    p.setFillColor(pool if j >= 15 else copper)
                    p.circle(x(j), y, 3, stroke=0, fill=1)
            elif shade:
                p.rect(x(j) - 6.81, y - 8, 13.62, 16, fill=0, stroke=1)

    for j in (22, 19, 16, 13, 10, 7, 4, 1):
        label(x(j), 122, str(j), gray, 9)
    label(56, 122, "Distance to end", gray, 9.2)
    band(100, 22, 8, 22, 0, "Envelope", True)
    band(74, 22, 11, 22, 0, "Cut at 11", True)
    band(48, 22, 15, 22, 0, "Cut at 15", True)
    label(
        221,
        13,
        "For d = 8 and a left cut at distance 23, the right cut ranges from 8 to 15.",
        ink,
        10,
    )
    finish(p)

    p = start("shifts", 127)
    x = lambda j: 422 - 13.62 * j
    for y, cut in ((88, 11), (62, 15)):
        label(53, y - 3, "Cut at " + str(cut), ink, 9.4, True)
        for j in range(24):
            p.setStrokeColor(line)
            p.setLineWidth(0.45)
            p.setFillColor(mint if j + cut < 23 else line)
            p.rect(x(j) - 6.81, y - 8, 13.62, 16, fill=int(j + cut < 23), stroke=1)
            if j + cut in ev:
                p.setFillColor(pool if j + cut >= 15 else copper)
                p.circle(x(j), y, 3, stroke=0, fill=1)
    label(
        221,
        28,
        "Keep only the prefix up to the random cut. Pad on the left with zeros to the same length.",
        ink,
        10,
    )
    label(
        221,
        12,
        "An event can move by several slots or disappear. These two rows use the envelope in Section 16.",
        gray,
        9.8,
    )
    finish(p)

    p = start("dualhex", 133)
    from math import sqrt

    x0, y0 = 84, 65

    def point(a, b):
        return x0 + 26 * a, y0 + 26 * (2 * b - a) / sqrt(3)

    for a in range(-3, 4):
        for b in range(-3, 4):
            if a * a + b * b - a * b <= 4:
                p.setFillColor(line)
                p.circle(*point(a, b), 1.15, stroke=0, fill=1)
    for (a, b), color in [((1, 0), pool), ((2, 1), copper)]:
        p.setLineWidth(0.7)
        p.setStrokeColor(color)
        p.setFillColor(color)
        for j in range(6):
            x, y = point(a, b)
            p.circle(x, y, 2.85, stroke=0, fill=1)
            a, b = b, b - a
            p.line(x, y, *point(a, b))
    label(121, 87, "(1, 1)", pool, 8, True)
    label(155, 62, "(2, 1)", copper, 8, True)
    label(301, 100, "The twelve surviving frequencies", ink, 11.5, True)
    label(301, 80, "The inner hexagon is one orbit under rotations.", pool, 10)
    label(301, 64, "The outer hexagon is a second orbit.", copper, 10)
    label(301, 42, "One step of a two-map construction identifies", gray, 10)
    label(301, 28, "the marked coefficients up to their signs.", gray, 10)
    finish(p)
