"""Diagrams for the inscribed polyhedron argument."""

from math import atan2, cos, sin

from reportlab.lib.colors import HexColor, white
from reportlab.pdfgen.canvas import Canvas


def figures(tmp, ink, pool, mint, line, gray, rust):
    def start(name, h):
        return Canvas(
            str(tmp / ("pol-" + name + ".pdf")), pagesize=(442, h), invariant=1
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

    def fill(q, c):
        p.setFillColor(c)
        h = p.beginPath()
        h.moveTo(*q[0])
        for z in q[1:]:
            h.lineTo(*z)
        h.close()
        p.drawPath(h, fill=1, stroke=0)

    def circ(x, y, s, highlight=False, r=8):
        dot(x, y, r, rust if highlight else ink)
        label(x, y - 3.6, str(s), white, 10.6, True)

    warm = HexColor("#FAEFE2")
    pale = HexColor("#EDF2F6")
    for kind in ("strip", "subset"):
        p = start(kind, 240)
        # Open along 0-3-8. The three repeated points have proxy indices 10 through 12.
        XY = {
            0: (16, 19),
            1: (201, 19),
            2: (352, 19),
            10: (426, 19),
            3: (16, 119),
            4: (101, 119),
            5: (197, 119),
            6: (313, 119),
            11: (426, 119),
            8: (16, 220),
            9: (153, 220),
            7: (300, 220),
            12: (426, 220),
        }
        faces = [
            ((9, 6, 5), 0),
            ((9, 5, 4), 0),
            ((9, 4, 3), 0),
            ((9, 3, 8), 0),
            ((12, 11, 6), 1),
            ((12, 6, 7), 0),
            ((7, 6, 9), 1),
            ((11, 2, 1), 0),
            ((11, 1, 6), 1),
            ((6, 1, 5), 1),
            ((5, 1, 4), 0),
            ((4, 1, 0), 1),
            ((4, 0, 3), 0),
            ((11, 10, 2), 1),
        ]
        for t, m in faces:
            v = [XY[i] for i in t]
            fill(v, mint if m else pale)
            path(v + [v[0]], gray, 0.82)
            if m:
                center = (sum(x for x, y in v) / 3, sum(y for x, y in v) / 3)
                for z in v:
                    path([z, center], pool, 0.94)
                dot(*center, 3.6, pool)
        for x in [16, 426]:
            path([(x, 19), (x, 220)], rust, 1.9, True)
        for i, (x, y) in XY.items():
            idx = {10: 0, 11: 3, 12: 8}.get(i, i)
            circ(x, y, idx, kind == "subset" and idx in (1, 3, 6))
        finish(p)

    # Two copies of the marked half agree on their middle cycle only after a shift.
    p = start("mismatch", 148)
    for l, x in enumerate((37, 265)):
        tag = ["First half", "Second half"][l]
        label(x + 70, 133, tag, ink, 11.5, True)
        q = [(x + 8, 29), (x + 69, 94), (x + 130, 29)]
        fill(q, pale)
        path(q + q[:1], ink, 1.2)
        for j, (a, b) in enumerate(q):
            m = 7 + (j + 3 - l) % 3
            hi = m == 8
            circ(a, b, j + 7, hi, 10.2)
            label(
                a,
                b + (-23 if j != 1 else 17),
                "local " + str(m),
                rust if hi else gray,
                9,
                hi,
            )
    path([(221, 5), (221, 140)], line, 0.6)
    finish(p)

    # A contracting thin triangle
    p = start("thin", 144)
    T = [(30, 119), (30, 23), (406, 71)]
    U = [(89, 59), (152, 91), (334, 76)]
    fill(T, pale)
    path(T + T[:1], gray, 1.35)
    fill(U, mint)
    path(U + U[:1], pool, 1.7)
    path([T[2], U[2], T[0]], rust, 1.1, True)
    for t, z in enumerate(T):
        dot(*z, 3.7, ink)
        label(
            z[0] + (-11 if t < 2 else 11), z[1] - 4, ["X", "X'", "Y"][t], ink, 11, True
        )
    for t, z in enumerate(U):
        dot(*z, 3.8, rust if t == 2 else pool)
    label(U[2][0] - 1, U[2][1] + 20, "Z", rust, 11, True)
    label(47, 128, "First end", gray, 9.4)
    label(388, 128, "Second end", gray, 9.4)
    label(77, 92, "Outer triangle", gray, 10, True)
    label(198, 28, "Next block", pool, 10, True)
    finish(p)

    import runpy
    from itertools import combinations
    from pathlib import Path

    source = runpy.run_path(
        str(Path(__file__).resolve().parent.parent / "checks/337-replay.py")
    )
    coords = {k: complex(*v) for k, v in source["ILLUSTRATED"].items()}
    p = start("map", 287)
    E = {
        tuple(sorted(e))
        for f in source["facets"](source["SIX"])
        for e in combinations(f, 2)
    }
    for l, (a, b, y) in enumerate(((2, 0, 166), (8, 9, 21))):
        chart = {
            i: (v - coords[a]) / (coords[b] - coords[a]) for i, v in coords.items()
        }
        X = {i: (24 + 394 * u.real, y + 394 * u.imag) for i, u in chart.items()}
        K = [set(coords), (set(range(7, 17)) | set(range(25, 31)) | {18})][l]
        H = [(0, 1, 2), (7, 8, 9)][l]
        G = [(7, 8, 9), (14, 15, 16)][l]
        inside = [X[i] for i in H]
        small = [X[i] for i in G]
        fill(inside, pale)
        for i, j in E:
            if i not in K or j not in K:
                continue
            path([X[i], X[j]], pool if max(i, j) >= 19 else ink, 0.56)
        fill(small, warm)
        path(inside + [inside[0]], ink, 1.13)
        path(small + [small[0]], rust, 1.4)
        for i in K:
            if i in H:
                continue
            if i in G:
                dot(*X[i], 2.4, rust)
            elif i >= 19:
                dot(*X[i], 1.7, pool)
        for i in H:
            dot(*X[i], 3.2, ink)
            label(
                X[i][0],
                X[i][1] + (7 if i not in (a, b) else -15),
                str(i),
                ink,
                10,
                True,
            )
        label(
            23,
            y + 91,
            ["Outer triangle", "Common triangle"][l],
            ink,
            10.7,
            True,
            "left",
        )
        label(
            23,
            y + 78,
            ["Diameter 17,880", "Diameter 3,384"][l],
            gray,
            9.3,
            False,
            "left",
        )
    path([(20, 140), (422, 140)], line, 0.6)
    finish(p)

    p = start("transfer", 129)
    for l, x in enumerate((55, 293)):
        v = [(x, 21), (x + 106, 21), (x + 53, 105)]
        label(
            x + 53,
            5,
            ["Incident weights", "Increments on old edges"][l],
            ink,
            9.7,
            True,
        )
        fill(v, mint)
        path(v + v[:1], pool, 1.2)
        for xx, yy in v:
            dot(xx, yy, 3.4, ink)
        z = (x + 53, 50)
        if not l:
            for vertex in v:
                path([z, vertex], rust, 1.2)
            dot(*z, 3.9, rust)
            for name, (a, b) in zip("abc", ((x + 20, 39), (x + 88, 39), (x + 65, 77))):
                label(a, b, name, rust, 10, True)
        else:
            label(x + 53, 27, "1 - c", pool, 10, True)
            label(x + 8, 66, "1 - b", pool, 10, True)
            label(x + 98, 66, "1 - a", pool, 10, True)
    path([(170, 56), (265, 56)], ink, 1, False, True)
    finish(p)
