"""Diagrams for the compact Wasserstein-space argument."""

from math import atan2, cos, sin

from reportlab.lib.colors import HexColor
from reportlab.pdfgen.canvas import Canvas


def figures(tmp, ink, pool, mint, line, gray, rust):
    def start(name, h):
        return Canvas(
            str(tmp / ("wat-" + name + ".pdf")), pagesize=(442, h), invariant=1
        )

    def finish(p):
        p.showPage()
        p.save()

    def label(x, y, s, c=gray, size=9, bold=False, align="center"):
        p.setFillColor(c)
        p.setFont("Helvetica-Bold" if bold else "Helvetica", size)
        if align == "left":
            p.drawString(x, y, s)
        elif align == "right":
            p.drawRightString(x, y, s)
        else:
            p.drawCentredString(x, y, s)

    def path(q, c=gray, w=1, dash=False, arrow=False):
        p.saveState()
        if dash:
            p.setDash(2.2, 2.2)
        p.setLineWidth(w)
        p.setStrokeColor(c)
        h = p.beginPath()
        h.moveTo(*q[0])
        for z in q[1:]:
            h.lineTo(*z)
        p.drawPath(h)
        if arrow:
            p.setDash()
            x, y = q[-1]
            a = atan2(y - q[-2][1], x - q[-2][0])
            h = p.beginPath()
            h.moveTo(x, y)
            for u in [a + 0.385, a - 0.385]:
                h.lineTo(x - 6 * cos(u), y - 6 * sin(u))
            h.close()
            p.setFillColor(c)
            p.drawPath(h, fill=1, stroke=0)
        p.restoreState()

    def dot(x, y, r=3, c=pool):
        p.setFillColor(c)
        p.circle(x, y, r, fill=1, stroke=0)

    def square(x, y, w, h, c=mint):
        p.setFillColor(c)
        p.rect(x, y, w, h, stroke=0, fill=1)

    p = start("flip", 151)
    for j, x in enumerate((54, 286)):
        h = 96
        y = 29
        label(
            x + h / 2,
            139,
            ["One point, at 0.35", "Masses 0.65 and 0.35"][j],
            ink,
            10,
            True,
        )
        u = x + 0.35 * h
        v = y + 0.65 * h
        square(x, y, h, h, HexColor("#f1f5f8"))
        if not j:
            square(u, y, x + h - u, h)
        else:
            square(x, y, h, v - y)
        path([(x, y + h), (x, y), (x + h, y)], ink, 0.85)
        path([(x, y + h), (x + h, y), (x + h, y + h), (x, y + h)], line, 0.8, True)
        if not j:
            path([(x, y), (u, y), (u, y + h), (x + h, y + h)], pool, 2)
            label(u, y - 13, "0.35", pool, 9, True)
        else:
            path([(x, y), (x, v), (x + h, v), (x + h, y + h)], rust, 2)
            label(x - 5, v - 3, "0.65", rust, 9, True, "right")
        label(x - 5, y + h - 3, "1", gray, 8, False, "right")
        label(x - 3, y - 12, "0", gray, 8)
        label(x + h, y - 12, "1", gray, 8)
    path([(172, 72), (247, 72)], ink, 1.3, False, True)
    path([(247, 63), (172, 63)], ink, 1.3, False, True)
    label(210, 83, "Flip", pool, 10, True)
    finish(p)

    p = start("kernel", 122)
    for x, tag in [(32, "Start in X"), (189, "Sample in Y"), (376, "Return to X")]:
        label(x, 108, tag, ink, 10, True)
    for a, b, t in [(58, 154, "f"), (225, 341, "h")]:
        path([(a, 111), (b, 111)], line, 1.1, False, True)
        label((a + b) / 2, 113, t, pool, 9, True)
    for i, y in enumerate((78, 22)):
        c = pool if not i else rust
        path([(32, 50), (183, y)], c, 1.65, False, True)
        label(118, 73 if not i else 19, ["65%", "35%"][i], c, 10, True)
        path([(193, y), (369, y)], c, 1.5, False, True)
        label(282, y + 6, "100%", gray, 9.7, True)
        for x in (189, 376):
            dot(x, y, 4.45, c)
            label(x + 8, y - 14, str(i), ink, 10, True)
    dot(32, 50, 4.5, ink)
    label(16, 34, "0.35", ink, 10, True)
    finish(p)

    p = start("cost", 115)
    for i, x in enumerate((5, 239)):
        label(
            x + 98,
            101,
            ["Independent assignment", "Matching by distance"][i],
            ink,
            10,
            True,
        )
        for j, y in enumerate((68, 23)):
            label(x, y - 3, ["First half", "At c"][j], ink, 9, False, "left")
            for k, v in enumerate((68, 23)):
                if i and j != k:
                    continue
                path(
                    [(x + 54, y), (x + 151, v)],
                    (pool if not j else rust) if i else line,
                    2.4 if i else 1.35,
                    False,
                    True,
                )
        for j, y in enumerate((68, 23)):
            dot(x + 54, y, 3.5, pool if not j else rust)
            dot(x + 153, y, 3.5, ink)
            label(x + 163, y - 3, ["a", "c"][j], ink, 10, True, "left")
            label(x + 104, y + 5, "1/2" if j == 0 else "0", gray, 8.5, True)
        if not i:
            label(x + 126, 47, "1/2", gray, 8.5)
            label(x + 126, 39, "1/2", gray, 8.5)
        label(x + 104, 2, ["Mean cost  3/8", "Mean cost  1/4"][i], ink, 9.3, True)
    path([(219, 6), (219, 107)], line, 0.6)
    finish(p)

    p = start("rect", 128)
    for i, x in enumerate([69, 292]):
        y = 32
        w = 85
        h = 62
        s = [(x, y), (x + w, y), (x + w, y + h), (x, y + h)]
        path(s + [s[0]], line, 1.1)
        for j, (a, b) in enumerate(s):
            label(a + (-10 if j in (0, 3) else 10), b - 3, "acdb"[j], ink, 10, True)
        for j in range(4):
            dot(*s[j], 4.5, pool if (j + i) % 2 == 0 else line)
        d = x + (w if i == 0 else 0)
        path([(d, y + 6), (d, y + h - 7)], rust, 1.4, False, True)
        path(
            [(2 * x + w - d, y + 6), (2 * x + w - d, y + h - 7)], gray, 0.9, True, True
        )
        label(
            x + w / 2,
            111,
            ["Raise the right atom", "Raise the left atom"][i],
            ink,
            10,
            True,
        )
        label(x + w / 2, 8, ["Half at a, half at d", "Half at b, half at c"][i])
    path([(221, 10), (221, 114)], line, 0.6)
    finish(p)
