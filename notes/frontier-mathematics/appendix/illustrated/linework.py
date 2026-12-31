"""Shared primitives for the diagrams in the working notes."""

from math import atan2, cos, sin

from reportlab.lib.colors import HexColor, white
from reportlab.pdfgen.canvas import Canvas

ink = HexColor("#172C42")
pool = HexColor("#006659")
mint = HexColor("#E3F4EF")
line = HexColor("#B6C9CB")
gray = HexColor("#535F6B")
rust = HexColor("#A34D20")
warm = HexColor("#FAEFE2")
pale = HexColor("#EDF2F6")
gold = HexColor("#ECB285")


class Plate:
    def __init__(self, tmp, key, height, w=442):
        self.handle = Canvas(
            str(tmp / (key + ".pdf")), pagesize=(w, height), invariant=1
        )
        self.w = w
        self.h = height

    def done(self):
        self.handle.showPage()
        self.handle.save()

    def label(self, x, y, s, c=gray, size=9, bold=False, align="center", angle=0):
        p = self.handle
        p.saveState()
        p.setFillColor(c)
        p.translate(x, y)
        p.rotate(angle)
        p.setFont("Helvetica-Bold" if bold else "Helvetica", size)
        if align == "left":
            p.drawString(0, 0, s)
        elif align == "right":
            p.drawRightString(0, 0, s)
        else:
            p.drawCentredString(0, 0, s)
        p.restoreState()

    def path(self, q, c=gray, w=1, dash=False, arrow=False, fill=None):
        p = self.handle
        p.saveState()
        if dash:
            p.setDash(2.2, 2.2) if dash is True else p.setDash(dash)
        p.setLineWidth(w)
        if c is not None:
            p.setStrokeColor(c)
        if fill is not None:
            p.setFillColor(fill)
        h = p.beginPath()
        h.moveTo(*q[0])
        for z in q[1:]:
            if len(z) == 6:
                h.curveTo(*z)
            else:
                h.lineTo(*z)
        if fill is not None:
            h.close()
        p.drawPath(h, fill=int(fill is not None), stroke=int(c is not None))
        p.restoreState()
        if arrow:
            x, y = q[-1][-2:]
            prev = q[-2][-2:] if len(q[-1]) == 2 else q[-1][-4:-2]
            self.arrow(
                x,
                y,
                atan2(y - prev[1], x - prev[0]),
                c,
                6.2 if arrow is True else arrow,
            )

    def arrow(self, x, y, a, c=ink, r=6.2):
        aux = [(x - r * cos(t), y - r * sin(t)) for t in (a + 0.382, a - 0.382)]
        self.path([(x, y), *aux], None, fill=c)

    def disk(self, x, y, r=3, fill=pool, c=None, w=1):
        self.ellipse(x, y, r, r, fill, c, w)

    def ellipse(self, x, y, rx, ry, fill=pool, c=None, w=1):
        p = self.handle
        p.setLineWidth(w)
        if c is not None:
            p.setStrokeColor(c)
        if fill is not None:
            p.setFillColor(fill)
        p.ellipse(
            x - rx,
            y - ry,
            x + rx,
            y + ry,
            stroke=int(c is not None),
            fill=int(fill is not None),
        )

    def rect(self, x, y, w, h, fill=mint, c=None, lw=1, r=0):
        p = self.handle
        if c is not None:
            p.setStrokeColor(c)
        if fill is not None:
            p.setFillColor(fill)
        p.setLineWidth(lw)
        p.roundRect(
            x, y, w, h, r, stroke=int(c is not None), fill=int(fill is not None)
        )

    def tag(self, x, y, t, c=pool, size=11, r=9):
        self.disk(x, y, r, c)
        self.label(x, y - size * 0.33, str(t), white, size, True)

    def arc(self, x, y, rx, ry, a, b, c=ink, w=1, arrow=False, dash=False):
        n = 100
        s = [
            (x + rx * cos(a + (b - a) * i / n), y + ry * sin(a + (b - a) * i / n))
            for i in range(n + 1)
        ]
        self.path(s, c, w, dash=dash, arrow=arrow)

    def line(self, x, y, X, Y, *args, **kw):
        self.path([(x, y), (X, Y)], *args, **kw)

    def cap(self, x, y, w, h, c=mint, outline=pool):
        self.rect(x, y, w, h, c, outline, 0.85, r=4)

    def text(self, x, y, txt, c=ink, s=10, b=True):
        self.label(x, y, txt, c, s, b)
