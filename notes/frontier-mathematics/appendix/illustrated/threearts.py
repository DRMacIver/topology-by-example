"""Vector diagrams for the reconstruction note. Render from render.py."""

from math import sqrt

from reportlab.lib.colors import white
from reportlab.pdfgen.canvas import Canvas


def figures(tmp, ink, pool, mint, line, gray, copper):
    def start(name, w, h):
        return Canvas(str(tmp / (name + ".pdf")), pagesize=(w, h), invariant=1)

    def finish(p):
        p.showPage()
        p.save()

    p = start("cuts", 442, 100)
    for i, extras in enumerate(
        [[], [(0, 2)], [(0, 3)], [(0, 3), (1, 3)], [(0, 3), (1, 3), (0, 2)]]
    ):
        x = i * 89 + 43
        q = [(x - 22, 43), (x - 22, 87), (x + 22, 87), (x + 22, 43)]
        p.setLineWidth(1.45)
        p.setStrokeColor(pool)
        for a, b in [(0, 1), (1, 2), (2, 3)] + extras:
            p.line(*q[a], *q[b])
        p.setFillColor(ink)
        for point in q:
            p.circle(*point, 3.5, fill=1, stroke=0)
        p.setFont("Helvetica-Bold", 9.5)
        p.drawCentredString(
            x,
            23,
            ["Tree", "Triangle + leaf", "Four-cycle", "Five edges", "Six edges"][i],
        )
        p.setFillColor(gray)
        p.setFont("Helvetica", 9.5)
        n = [3, 4, 6, 6, 7][i]
        p.drawCentredString(x, 9, f"{n} visible cuts")
    finish(p)

    p = start("fanoplane", 434, 154)
    a, b, c, d = 42, 150, 40, 148
    pts = [(a, d), (b, d), (b, c), (a, c)]
    p.setLineWidth(1.2)
    p.setStrokeColor(line)
    for j, u in enumerate(pts):
        for v in pts[j + 1 :]:
            p.line(*u, *v)
    p.setStrokeColor(pool)
    p.setLineWidth(3)
    p.line(a, d, b, d)
    for j, (x, y) in enumerate(pts):
        p.setFillColor(pool if j < 2 else ink)
        p.circle(x, y, 4, fill=1, stroke=0)
        p.setFont("Helvetica-Bold", 10)
        p.drawCentredString(x + (-13 if j in (0, 3) else 13), y - 3.5, str(j + 1))
    p.setFont("Helvetica", 10)
    p.setFillColor(gray)
    p.drawCentredString((a + b) / 2, 8, "The edge joining 1 and 2")
    x, y = 321, 76
    r = 58
    u = r * sqrt(3) / 2
    corners = [(x, y + r), (x - u, y - r / 2), (x + u, y - r / 2)]
    mids = [(x, y - r / 2), (x + u / 2, y + r / 4), (x - u / 2, y + r / 4)]
    p.setLineWidth(1.1)
    p.setStrokeColor(ink)
    for j, pt in enumerate(corners):
        p.line(*pt, *corners[(j + 1) % 3])
        p.line(*pt, *mids[j])
    p.circle(x, y, r / 2, fill=0, stroke=1)
    p.setStrokeColor(pool)
    p.setLineWidth(2.7)
    p.line(*corners[2], *mids[2])
    for j, ((a, b), s, dx, dy) in enumerate(
        zip(
            corners + mids + [(x, y)],
            ["100", "010", "001", "011", "101", "110", "111"],
            [0, -17, 17, 0, 17, -17, 19],
            [10, -4, -4, -17, 3, 3, -2],
        )
    ):
        p.setFillColor(pool if j in (2, 5, 6) else ink)
        p.setFont("Helvetica-Bold", 9.5)
        p.circle(a, b, 4, fill=1, stroke=0)
        if j == 6:
            p.setFillColor(white)
            p.rect(a + 9, b - 3.5, 19, 10.5, fill=1, stroke=0)
            p.setFillColor(pool)
        p.drawCentredString(a + dx, b + dy, s)
    p.setFont("Helvetica", 10)
    p.setFillColor(gray)
    p.drawCentredString(x, 8, "The three cuts keeping 1 and 2 together")
    p.setStrokeColor(line)
    p.setLineWidth(0.6)
    p.line(208, 28, 208, 151)
    finish(p)
