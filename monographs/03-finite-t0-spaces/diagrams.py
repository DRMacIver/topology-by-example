"""Bespoke cover diagrams for the finite spaces atlas, in vector TikZ."""

from __future__ import annotations

import math
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
TOOLS_DIR = ROOT / "tools"
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

import finite_poset_constructions as fpc  # noqa: E402
import finite_poset_search as fps  # noqa: E402
import finite_t0_fpp_models as fpp  # noqa: E402


def sample_22851dff_order() -> tuple[int, ...]:
    """Exact 93-point open-problem space (content/spaces/finite-presentation-22851dff)."""
    covers: list[tuple[int, int]] = []
    for i in range(20):
        covers.append((i, 20 + i))
        covers.append(((i + 1) % 20, 20 + i))
    for i in range(22):
        covers.append((40 + i, 62 + i))
        covers.append((40 + ((i + 1) % 22), 62 + i))
    for u in list(range(0, 20, 2)) + list(range(40, 62, 2)):
        covers.append((u, 84))
    for u in [1, 7, 11, 13, 19, 41, 43, 45, 51, 55, 59]:
        covers.append((u, 85))
    for u in [21, 27, 31, 33, 39, 63, 65, 67, 73, 77, 80, 84, 85]:
        covers.append((u, 86))
    for u in [20, 26, 30, 32, 38, 62, 64, 66, 72, 76, 81, 84, 85]:
        covers.append((u, 87))
    for u in [3, 5, 9, 15, 17, 47, 49, 53, 57, 61]:
        covers.append((u, 88))
    for u in [22, 24, 28, 35, 37, 68, 70, 75, 78, 83, 84, 88]:
        covers.append((u, 89))
    for u in [23, 25, 29, 34, 36, 69, 71, 74, 79, 82, 84, 88]:
        covers.append((u, 90))
    for u in range(20, 40):
        covers.append((u, 91))
    for u in range(62, 84):
        covers.append((u, 92))
    # Preserve the printed point numbers, already in a linear extension.
    lower = [1 << i for i in range(93)]
    for u, v in sorted(covers):
        lower[v] |= lower[u]
    return tuple(lower)


def _load_lean_code(rel_path: str, def_name: str) -> tuple[int, ...]:
    path = ROOT / rel_path
    if path.exists():
        txt = path.read_text(encoding="utf-8")
    else:
        # Handle promoted Wip modules consolidated under Slices/FiniteT0/
        stem = Path(rel_path).stem
        marker = f"-- Source: TopologyByExample.Wip.{stem}\n"
        promoted_dir = ROOT / "lean/TopologyByExample/Slices/FiniteT0"
        txt = ""
        if promoted_dir.exists():
            for cand in sorted(promoted_dir.rglob("*.lean")):
                cand_txt = cand.read_text(encoding="utf-8")
                if marker in cand_txt:
                    txt = cand_txt
                    break
        if not txt:
            raise FileNotFoundError(path)
    m = re.search(rf"def {def_name}\s*:\s*Code\s*:=\s*.\s*\[([^\]]*)\]", txt, re.S)
    if not m:
        raise ValueError(f"Code definition {def_name!r} not found in {rel_path}")
    return tuple(int(x.strip()) for x in m.group(1).split(",") if x.strip())


Point = tuple[float, float]


def xy(p: Point) -> str:
    return f"({p[0]:.3f},{p[1]:.3f})"


def radial(x: float, y: float, r: float, turn: float) -> Point:
    """Clockwise from twelve o'clock, in millimetres."""
    return x + r * math.sin(math.tau * turn), y + r * math.cos(math.tau * turn)


class Drawing:
    """A cover may appear in several charts. Check their union before printing."""

    def __init__(self, order):
        self.edges = {tuple(e) for e in fps.covers(order)}
        self.seen = set()
        self.nodes = {}
        self.lines = []
        self.labels = []

    def text(self, p, s, style=r"\scriptsize", color="linknavy", rotate=0):
        self.labels.append(
            rf"\node[rotate={rotate},font={{\sffamily{style}}},text={color},inner sep=0pt] at {xy(p)} {{{s}}};"
        )

    def title(self, x, y, s):
        self.text((x, y), s, r"\small\bfseries")

    def connect(self, u, p, v, q):
        if (v, u) in self.edges:
            u, v, p, q = v, u, q, p
        self.seen.add((u, v))
        for i, t in [(u, p), (v, q)]:
            if self.nodes.setdefault(xy(t), i) != i:
                raise ValueError(f"Two points at {t}")
        color = "accentteal!78" if any(b == u for _, b in self.edges) else "linknavy!85"
        self.lines.append(rf"\draw[{color},line width=.58pt] {xy(p)} -- {xy(q)};")

    def chart(self, pos):
        for u, v in sorted(self.edges):
            if u in pos and v in pos:
                self.connect(u, pos[u], v, pos[v])

    def finish(self):
        if self.edges != self.seen:
            raise ValueError(f"Incorrect covers: {sorted(self.edges ^ self.seen)}")
        lower = {u for u, v in self.edges}
        upper = {v for u, v in self.edges}
        for p, i in self.nodes.items():
            if i not in upper:
                self.lines.append(rf"\fill[linknavy] {p} circle (1mm);")
            elif i not in lower:
                self.lines.append(
                    rf"\draw[amber!75!black,line width=.8pt,fill=white] {p} circle (1mm);"
                )
            else:
                self.lines.append(
                    rf"\fill[accentteal] {p} ++(-.86,-.86) rectangle ++(1.72,1.72);"
                )
        return "\n".join(
            [
                r"\begin{tikzpicture}[x=1mm,y=1mm,baseline=(current bounding box.center)]",
                *self.lines,
                *self.labels,
                r"\end{tikzpicture}",
            ]
        )


def grid(*rows):
    return "\n".join(
        r"\noindent\makebox[\linewidth][c]{"
        + r"\hspace{12mm}".join(row)
        + r"}\par\bigskip"
        for row in rows
    )


def circle_models(double):
    order = (
        fpc.build("circle-model")
        if double
        else fpc.order_from_cover_list(11, fpp.CIRCLE_ELEVEN_COVERS)
    )
    d = Drawing(order)
    if double:
        d.title(0, 24, "Double mapping cylinder")
        # A subdivided tetrahedral graph with vertex 3 inside the triangle.
        pos = {0: (-21, -11), 1: (0, 17), 2: (21, -11), 3: (0, 0)}
        mid = [4, 5, 10, 7, 11, 6]
        offsets = [(-3, 2), (3, 2), (0, -3), (-1, 3), (3, 0), (1, 3)]
        tops = [8, 9, 12, 13]
    else:
        d.title(0, 24, r"Fixed-point circle $C_{11}$")
        pos = {0: (0, 16), 2: (-19, 2), 1: (0, -12), 3: (19, 2)}
        mid = [4, 6, 7, 5]
        offsets = [(-3, 2), (-3, -2), (3, -2), (3, 2)]
        tops = [8, 9, 10]
    names = dict(zip(mid, "ABCDEF"))
    for m, (dx, dy) in zip(mid, offsets):
        a, b = sorted(u for u, v in d.edges if v == m)
        x, y = pos[m] = tuple((s + t) / 2 for s, t in zip(pos[a], pos[b]))
        d.text((x + dx, y + dy), names[m])
    d.chart(pos)
    for j, t in enumerate(tops):
        x = (j - (len(tops) - 1) / 2) * 17
        leaves = sorted(u for u, v in d.edges if v == t)
        for k, m in enumerate(leaves):
            a = x + 4 * (k - (len(leaves) - 1) / 2)
            d.connect(m, (a, -29), t, (x, -20))
            d.text((a, -32.5), names[m])
    return d.finish()


def two_circles():
    d = Drawing(fpc.build({"op": "stored", "name": "z3-sweep-242"}))
    d.title(0, 24, "Two components")
    d.chart(
        {
            0: (-19, -13),
            7: (-25, -4),
            2: (-32, -8),
            5: (-27, 5),
            6: (-15, 14),
            1: (-4, -8),
            8: (-11, -4),
            12: (-34, 14),
            3: (10, -12),
            9: (24, -12),
            4: (3, 5),
            10: (17, 11),
            11: (17, -3),
            13: (31, 5),
        }
    )
    return d.finish()


def projective(face=False):
    order = fpc.build(
        {"op": "face-poset", "complex": "projective-plane-6"}
        if face
        else {"op": "presentation", "name": "z2"}
    )
    d = Drawing(order)
    cycle = [1, 2, 4, 5, 3] if face else [1, 2, 3]
    n = len(cycle)
    d.title(
        0,
        34 if face else 29,
        r"Face poset $F_{31}$" if face else r"Projective plane $P_{13}$",
    )

    def tile(ids, pts):
        mids = [
            next(v for u, v in d.edges if u == i and (j, v) in d.edges)
            for i, j in zip(ids, ids[1:] + ids[:1])
        ]
        (top,) = {v for _, v in d.edges if all((m, v) in d.edges for m in mids)}
        center = tuple(sum(z) / len(pts) for z in zip(*pts))
        for j, m in enumerate(mids):
            k = (j + 1) % len(ids)
            q = tuple((a + b) / 2 for a, b in zip(pts[j], pts[k]))
            d.connect(ids[j], pts[j], m, q)
            d.connect(ids[k], pts[k], m, q)
            d.connect(m, q, top, center)

    r = 25 if face else 20
    inner = 0.72 * r if face else r
    a = [radial(0, 0, inner, i / n) for i in range(n)]
    for i in range(n):
        j = (i + 1) % n
        k = (i + (n + 1) // 2) % n
        b = radial(0, 0, r, (i + 0.5) / n)
        if face:
            tile([0, cycle[i], cycle[j]], [(0, 0), a[i], a[j]])
            tile([cycle[i], cycle[k], cycle[j]], [a[i], b, a[j]])
        else:
            tile([0, cycle[i], cycle[k], cycle[j]], [(0, 0), a[i], b, a[j]])
        for angle, radius, v in [(i, inner, cycle[i]), (i + 0.5, r, cycle[k])]:
            d.text(radial(0, 0, radius + 3.5, angle / n), chr(64 + v))
    if face:
        d.text((2.4, 3.5), "F")
    return d.finish()


def moore():
    order = fpc.build({"op": "stored", "name": "z3-trial-dimension-one"})
    d = Drawing(order)
    face = fpc.build({"op": "face-poset", "complex": "projective-plane-6"})
    inherited = {(a + 2, b + 2) for a, b in fps.covers(face)}
    d.seen.update(inherited)
    d.title(0, 34, r"Extra covers in $M_{33}$")
    for j in range(2):
        y = 19 - 26 * j
        d.text((0, y - 13), rf"$s_{j}$")
        for i, letter in enumerate("ABCDEF"):
            x = (i - 2.5) * 9
            d.connect(j, (0, y - 9), 2 + (i + 1) % 6, (x, y))
            d.text((x, y + 4), letter)
    return d.finish()


def torus():
    d = Drawing(fpc.build({"op": "product", "of": ["circle-4", "circle-4"]}))
    d.title(0, 30, r"Product torus $T_{16}$")
    for i in range(5):
        for j in range(5):

            def pt(a, b):
                return 4 * [0, 2, 1, 3][b % 4] + [0, 2, 1, 3][a % 4], (
                    (a - 2) * 10,
                    (b - 2) * 10,
                )

            for a, b in [(i + 1, j), (i, j + 1)]:
                if max(a, b) <= 4:
                    d.connect(*pt(i, j), *pt(a, b))
            if i % 2 == j % 2 == 0 and (i, j) != (2, 2):
                d.text(
                    ((i - 2) * 12, (j - 2) * 12),
                    "B" if i == 2 else "C" if j == 2 else "A",
                )
    return d.finish()


def bicycle():
    d = Drawing(fpc.build("bicycle"))
    d.title(0, 21, "Rigid bicycle")
    pos = {0: (-26, 12), 1: (-32, 5), 2: (24, -12), 3: (32, -6)}
    for ids, x in [([16, 5, 6, 4, 8, 7, 10, 9], -12), ([16, 12, 13, 11, 15, 14], 10)]:
        for j, v in enumerate(ids):
            pos[v] = radial(x, 0, abs(x), (0.25 if x < 0 else -0.25) + j / len(ids))
    d.chart(pos)
    return d.finish()


def rooted():
    d = Drawing(fpc.build("rooted-tree"))
    d.title(0, 30, "Rigid rooted space")
    # Three paths of different lengths meet at the same maximal point.
    for x, path in [
        (-23, [2, 1, 4, 3, 6, 5, 13]),
        (2, [8, 7, 10, 9, 13]),
        (22, [12, 11, 13]),
    ]:
        pos = {0: (x, -14)}
        for i, v in enumerate(path):
            pos[v] = (x + (i - (len(path) - 1) / 2) * 3.8, 13 if i % 2 == 0 else 2)
        d.chart(pos)
        d.text((x, -18), "$r$")
        d.text((pos[13][0], 17), "$t$")
    return d.finish()


def presentation(order, title, petals, discs, numbered=False):
    """Unroll each attaching map on a separate wheel. Only labels are shared.

    Each disc specifies its half-crown size, centre and radius. The numerals on
    the open-problem example retain the numbering of the construction.
    """
    d = Drawing(order)
    base = sum(2 * n for n, x, y, r in discs)
    names = {base: "O"}
    for i, letter in enumerate(petals):
        for j, suffix in enumerate(["", "_1", "_2"]):
            names[base + 1 + 3 * i + j] = letter + suffix
    if numbered:
        names = {v: str(v) for v in names}

    def label(v, p):
        d.text(
            p,
            "$" + names[v] + "$",
            r"\scriptsize",
            "accentteal" if v == base or (v - base) % 3 == 1 else "amber!75!black",
        )

    d.title(0, max(y + r for _, x, y, r in discs) + 15, title)
    start = 0
    for k, (n, x, y, r) in enumerate(discs):
        center = base + len(names) + k

        def rim(i):
            return radial(x, y, r, (i % (2 * n)) / (2 * n))

        for i in range(2 * n):
            v = start + i // 2 + (n if i % 2 else 0)
            if i % 2:
                d.connect(v, rim(i), center, (x, y))
            else:
                for t in [(i - 1) % (2 * n), (i + 1) % (2 * n)]:
                    d.connect(v, rim(i), start + n + t // 2, rim(t))
            (target,) = [b for a, b in d.edges if a == v and b in names]
            d.connect(v, rim(i), target, radial(x, y, r + 5, i / (2 * n)))
            label(target, radial(x, y, r + 9, i / (2 * n)))
        start += 2 * n
    y = min(y - r for _, x, y, r in discs) - 24
    for j, letter in enumerate(sorted(petals)):
        x = (j - (len(petals) - 1) / 2) * 34
        v = base + 1 + 3 * petals.index(letter)
        d.chart({base: (x - 9, y), v: (x + 9, y), v + 1: (x, y + 7), v + 2: (x, y - 7)})
        for u, p in [
            (base, (x - 12.5, y)),
            (v, (x + 12.5, y)),
            (v + 1, (x, y + 10.5)),
            (v + 2, (x, y - 10.5)),
        ]:
            label(u, p)
    return d.finish()


def build_fig_small_models_grid():
    return grid(
        (circle_models(False), circle_models(True)), (projective(), two_circles())
    )


def build_fig_rigid_and_surfaces():
    klein = presentation(
        fpc.build({"op": "presentation", "name": "klein-bottle"}),
        r"Klein bottle $K_{24}$",
        "AB",
        [(8, 0, 0, 15)],
    )
    return grid((rooted(), bicycle()), (torus(), klein))


def build_fig_rp2_and_moore():
    return grid((projective(True), moore()))


def build_fig_s3b_and_genus2():
    return grid(
        (
            presentation(
                fpc.presentation_complex(2, [[1, 1], [1, 2, 1, -2, -2]]),
                r"Balanced complex $S_{3b}$",
                "AB",
                [(4, -31, 0, 11), (10, 26, 0, 16)],
            ),
        ),
        (
            presentation(
                fpc.build({"op": "presentation", "name": "genus-two"}),
                r"Surface of genus two",
                "ABCD",
                [(16, 0, 0, 21)],
            ),
        ),
    )


def build_fig_acyclic_complexes():
    return presentation(
        fpc.build({"op": "presentation", "name": "binary-icosahedral"}),
        r"Binary icosahedral complex $P(2I)$",
        "RS",
        [(10, -42, 0, 17), (24, 28, 0, 29)],
    )


def higman():
    return presentation(
        fpc.build({"op": "presentation", "name": "higman"}),
        r"Higman complex $K$",
        # The source lists conjugators in reverse cyclic order.
        "BADC",
        [(10, -30, 28, 15), (10, 30, -28, 15), (10, -30, -28, 15), (10, 30, 28, 15)],
    )


def build_fig_open_22851dff():
    return presentation(
        sample_22851dff_order(),
        r"Presentation space $X_{93}$",
        "AB",
        [(20, -38, 0, 26), (22, 38, 0, 27)],
        True,
    )


WIP = "lean/TopologyByExample/Wip/"
SMALL_ORDERS = "lean/TopologyByExample/Spaces/SeifertOrder/Codes.lean"


def klein_fans():
    d = Drawing(_load_lean_code(WIP + "FiniteT0SmallKlein.lean", "core00"))
    d.title(0, 25, r"Covers at the middle points in $K_{23}$")
    for i in range(11):
        x = (i % 6 - (2.5 if i < 6 else 2)) * 24
        y = -36 * (i // 6)
        m = i + 5
        d.text((x + 3.6, y), str(m))
        for side, ns in [
            (1, sorted(v for u, v in d.edges if u == m)),
            (-1, sorted(u for u, v in d.edges if v == m)),
        ]:
            for k, u in enumerate(ns):
                a = x + 7 * (k - (len(ns) - 1) / 2)
                d.connect(m, (x, y), u, (a, y + side * 9))
                d.text((a, y + side * 13), str(u))
    return d.finish()


def matrix(d, x, y, rows, cols, step, color, *, transpose=False, left=True, top=True):
    """Numbered submatrix of the cover relation, with lower points on rows."""
    if transpose:
        rows, cols = cols, rows
    for i, u in enumerate(rows):
        b = y - step * i
        if left:
            d.text((x - 4, b), str(u), r"\tiny")
        tint = 10 if i % 2 == 0 else 4
        d.lines.append(
            rf"\fill[{color}!{tint}] {xy((x - step / 2, b - step / 2))} rectangle {xy((x + step * (len(cols) - 0.5), b + step / 2))};"
        )
        for j, v in enumerate(cols):
            a = x + step * j
            if i == 0 and top:
                d.text((a, y + 4), str(v), r"\tiny", rotate=90)
            pair = (v, u) if transpose else (u, v)
            if pair in d.edges:
                d.seen.add(pair)
                d.lines.append(rf"\fill[{color}] {xy((a, b))} circle (.79mm);")
    for j in range(1, len(cols)):
        a = x + step * (j - 0.5)
        d.lines.append(
            rf"\draw[white,line width=.45pt] {xy((a, y + step / 2))} -- {xy((a, y - step * (len(rows) - 0.5)))};"
        )


def bundle():
    d = Drawing(_load_lean_code(SMALL_ORDERS, "bundle"))
    src = (ROOT / WIP / "FiniteT0SmallBundle.lean").read_text()
    levels = list(
        map(int, re.search(r"def levels .*?:=\s*\[([^]]+)\]", src).group(1).split(","))
    )
    # Put each fibre in a contiguous interval on both axes.
    rows = sorted({u for u, v in d.edges}, key=lambda i: (levels[i], i))
    cols = sorted({v for u, v in d.edges}, key=lambda i: (levels[i], i))
    d.title(65, 13, r"The four fibres of $B_{70}$")

    def blocks(ids):
        for k in range(4):
            yield k, [i for i in ids if levels[i] == k]

    a = 0
    for j, vs in blocks(cols):
        b = 0
        d.text((a + (len(vs) - 1) * 1.02, 7), rf"$p={j}$")
        for i, us in blocks(rows):
            if j == 0:
                d.text((-11, -b - (len(us) - 1) * 1.02), rf"$p={i}$")
            if i == j or (i % 2 == 0 and j % 2 == 1):
                matrix(
                    d,
                    a,
                    -b,
                    us,
                    vs,
                    2.04,
                    "accentteal" if i == j else "linknavy",
                    left=False,
                    top=False,
                )
            b += len(us) * 2.04 + 2
        for k, v in enumerate(vs):
            d.text((a + k * 2.04, 3), str(v), r"\tiny", rotate=90)
        a += len(vs) * 2.04 + 2
    b = 0
    for _, us in blocks(rows):
        for k, u in enumerate(us):
            d.text((-4, -b - k * 2.04), str(u), r"\tiny")
        b += len(us) * 2.04 + 2
    return d.finish()


def acyclic():
    """Align the two halves on the common middle points, including skipped heights."""
    d = Drawing(_load_lean_code(WIP + "FiniteT0Acyclic84.lean", "code"))
    d.title(34, 11, "Minimal lower covers")
    d.title(110, 11, "Upper covers")
    for start, stop, y in [(25, 62, 0), (62, 73, -114), (73, 81, -150)]:
        middle = range(start, stop)
        matrix(
            d,
            0,
            y,
            range(25),
            middle,
            3,
            "linknavy",
            transpose=True,
            left=False,
            top=start == 25,
        )
        matrix(d, 81, y, middle, range(62, 84), 3, "accentteal", top=start == 25)
    return d.finish()


def seifert():
    d = Drawing(_load_lean_code(SMALL_ORDERS, "sphere"))
    # In each tuple, moving one step cyclically induces the same automorphism.
    groups = [
        [0, 3, 1, 4, 2],
        [5, 6, 7, 8, 9],
        [10, 14, 17, 20, 13],
        [11, 15, 18, 21, 23],
        [12, 16, 19, 22, 24],
    ] + [list(range(i, i + 5)) for i in range(25, 80, 5)]
    if sorted(sum(groups, [])) != list(range(80)):
        raise ValueError("Invalid orbit partition")
    d.title(34, 14, "Individual covers")
    d.title(113, 14, "Cyclic shifts")
    for rows, cols, y, color in [
        (range(2), range(2, 8), 0, "linknavy"),
        (range(2, 8), range(8, 14), -34, "accentteal"),
        (range(8, 14), range(14, 16), -111, "amber!75!black"),
    ]:
        for x0, full in [(34, True), (113, False)]:
            x0 -= (len(cols) - 1) * 5.5
            for i, a in enumerate(rows):
                b = y - i * 11
                d.text((x0 - 9, b), chr(65 + a))
                for j, c in enumerate(cols):
                    x = x0 + j * 11
                    if i == 0:
                        d.text((x, y + 8.5), chr(65 + c))
                    d.lines.append(
                        rf"\fill[{color}!9] {xy((x - 5.35, b - 5.35))} rectangle ++(10.7,10.7);"
                    )
                    if (a, c) == (0, 6):
                        d.lines.append(
                            rf"\draw[linknavy,line width=.7pt] {xy((x - 5.35, b - 5.35))} rectangle ++(10.7,10.7);"
                        )
                    shifts = [
                        s
                        for s, v in enumerate(groups[c])
                        if (groups[a][0], v) in d.edges
                    ]
                    if not full and shifts:
                        d.text(
                            (x, b), ", ".join(map(str, shifts)), r"\footnotesize", color
                        )
                    if full:
                        for k, u in enumerate(groups[a]):
                            for s in shifts:
                                col = (k + s) % 5
                                d.seen.add((u, groups[c][col]))
                                p = (x + (col - 2) * 2.1, b + (2 - k) * 2.1)
                                d.lines.append(
                                    rf"\fill[{color}] {xy(p)} circle (.73mm);"
                                )
    return d.finish()


def build_fig_elementary_zoo() -> str:
    """2x5 grid of the 10 elementary canonical finite T0 spaces."""
    # Exact symmetric Hasse layouts for n <= 8
    specs: list[
        tuple[str, str, list[tuple[float, float, int]], list[tuple[int, int]]]
    ] = [
        (r"$\emptyset$", "0 pts", [], []),
        (r"$\{*\}$", "1 pt", [(0.5, 0.5, 0)], []),
        (r"$D_2$", "2 pts, disc.", [(0.2, 0.5, 0), (0.8, 0.5, 0)], []),
        (
            r"$\mathbb{S}$ (Sierpi\'nski)",
            "2 pts, chain",
            [(0.5, 0.1, 0), (0.5, 0.9, 2)],
            [(0, 1)],
        ),
        (
            r"$V$ (3-pt normal)",
            "3 pts, ultraconn.",
            [(0.5, 0.1, 0), (0.15, 0.9, 2), (0.85, 0.9, 2)],
            [(0, 1), (0, 2)],
        ),
        (
            r"$\Lambda$ (3-pt ED)",
            "3 pts, hyperconn.",
            [(0.15, 0.1, 0), (0.85, 0.1, 0), (0.5, 0.9, 2)],
            [(0, 2), (1, 2)],
        ),
        (
            r"$C_3$ (3-chain)",
            r"3 pts, her.\ conn.",
            [(0.5, 0.05, 0), (0.5, 0.5, 1), (0.5, 0.95, 2)],
            [(0, 1), (1, 2)],
        ),
        (
            r"$C_4 \simeq_w S^1$",
            "4 pts, minimal $S^1$",
            [(0.2, 0.1, 0), (0.8, 0.1, 0), (0.2, 0.9, 2), (0.8, 0.9, 2)],
            [(0, 2), (0, 3), (1, 2), (1, 3)],
        ),
        (
            r"$\Sigma C_4 \simeq_w S^2$",
            "6 pts, minimal $S^2$",
            [
                (0.2, 0.05, 0),
                (0.8, 0.05, 0),
                (0.2, 0.5, 1),
                (0.8, 0.5, 1),
                (0.2, 0.95, 2),
                (0.8, 0.95, 2),
            ],
            [(0, 2), (0, 3), (1, 2), (1, 3), (2, 4), (2, 5), (3, 4), (3, 5)],
        ),
        (
            r"$\Sigma^2 C_4 \simeq_w S^3$",
            "8 pts, minimal $S^3$",
            [
                (0.2, 0.0, 0),
                (0.8, 0.0, 0),
                (0.2, 0.33, 1),
                (0.8, 0.33, 1),
                (0.2, 0.67, 1),
                (0.8, 0.67, 1),
                (0.2, 1.0, 2),
                (0.8, 1.0, 2),
            ],
            [
                (0, 2),
                (0, 3),
                (1, 2),
                (1, 3),
                (2, 4),
                (2, 5),
                (3, 4),
                (3, 5),
                (4, 6),
                (4, 7),
                (5, 6),
                (5, 7),
            ],
        ),
    ]
    out = [r"\begin{tikzpicture}[x=1cm,y=1cm]"]
    cell_w, cell_h = 2.8, 2.5
    for idx, (title, sub, pts, edges) in enumerate(specs):
        row = idx // 5
        col = idx % 5
        ox = col * cell_w
        oy = -row * cell_h
        out.append(rf"  \begin{{scope}}[shift={{({ox:.2f},{oy:.2f})}}]")
        out.append(
            r"    \draw[boxrule, rounded corners=2pt, fill=boxbg!60] (0,0) rectangle (2.5,2.15);"
        )
        if not pts:
            out.append(
                r"    \node[font=\footnotesize\itshape, text=black!45] at (1.25,1.05) {(empty)};"
            )
        else:
            sx, sy = 1.4, 1.15
            bx, by = 0.55, 0.45
            for u, v in edges:
                x0, y0, _ = pts[u]
                x1, y1, _ = pts[v]
                out.append(
                    rf"    \draw[linknavy!80, line width=0.75pt] "
                    rf"({bx + sx * x0:.3f},{by + sy * y0:.3f}) -- ({bx + sx * x1:.3f},{by + sy * y1:.3f});"
                )
            for x0, y0, kind in pts:
                if kind == 0:
                    st = "draw=linknavy, fill=linknavy, line width=0.65pt"
                elif kind == 2:
                    st = "draw=linknavy, fill=white, line width=0.8pt"
                else:
                    st = "draw=accentteal, fill=accentteal!30, line width=0.65pt"
                out.append(
                    rf"    \filldraw[{st}] ({bx + sx * x0:.3f},{by + sy * y0:.3f}) circle (2.3pt);"
                )
        out.append(
            rf"    \node[font=\scriptsize\sffamily\bfseries, text=linknavy] at (1.25,1.93) {{{title}}};"
        )
        out.append(
            rf"    \node[font=\tiny\sffamily, text=black!65] at (1.25,0.18) {{{sub}}};"
        )
        out.append(r"  \end{scope}")
    out.append(r"\end{tikzpicture}")
    return "\n".join(out)


def build_fig_beat_dismantling() -> str:
    """Illustration of Stong beat-point dismantling to a minimal core."""
    return r"""\begin{tikzpicture}[x=1cm,y=1cm]
  % Stage 1: Decorated C4 (6 points, two beat points b1, b2)
  \begin{scope}[shift={(0,0)}]
    \draw[boxrule, rounded corners=2pt, fill=boxbg!50] (0,0) rectangle (3.6,2.8);
    \node[font=\scriptsize\sffamily\bfseries, text=linknavy] at (1.8,2.55) {1. Decorated $C_4$ (6 pts)};
    \coordinate (a0) at (0.8,0.6);
    \coordinate (a1) at (2.0,0.6);
    \coordinate (b0) at (0.8,1.55);
    \coordinate (b1) at (2.0,1.55);
    \coordinate (u1) at (2.95,1.55);
    \coordinate (u2) at (2.95,2.15);
    \draw[linknavy!85, line width=0.8pt] (a0)--(b0) (a0)--(b1) (a1)--(b0) (a1)--(b1);
    \draw[amber, line width=0.85pt, densely dashed] (a1)--(u1) (u1)--(u2);
    \filldraw[draw=linknavy, fill=linknavy] (a0) circle (2.4pt) (a1) circle (2.4pt);
    \filldraw[draw=linknavy, fill=white, line width=0.8pt] (b0) circle (2.4pt) (b1) circle (2.4pt);
    \filldraw[draw=amber, fill=amber!35, line width=0.8pt] (u1) circle (2.6pt) (u2) circle (2.6pt);
    \node[font=\tiny\sffamily, text=amber, anchor=west] at (3.02,2.15) {$x_2$};
    \node[font=\tiny\sffamily, text=amber, anchor=west] at (3.02,1.55) {$x_1$};
    \node[font=\tiny\sffamily, text=black!65] at (1.8,0.22) {$x_2$ is down-beat ($\max\hat{D}_{x_2}=x_1$)};
  \end{scope}
  \draw[-{Stealth[length=5pt]}, accentteal, line width=0.9pt] (3.75,1.4) -- (4.55,1.4)
    node[midway, above, font=\tiny\sffamily, text=accentteal] {delete $x_2$};

  % Stage 2: 5 points, x1 is down-beat
  \begin{scope}[shift={(4.7,0)}]
    \draw[boxrule, rounded corners=2pt, fill=boxbg!50] (0,0) rectangle (3.6,2.8);
    \node[font=\scriptsize\sffamily\bfseries, text=linknavy] at (1.8,2.55) {2. Intermediate (5 pts)};
    \coordinate (a0) at (0.8,0.6);
    \coordinate (a1) at (2.0,0.6);
    \coordinate (b0) at (0.8,1.55);
    \coordinate (b1) at (2.0,1.55);
    \coordinate (u1) at (2.95,1.55);
    \draw[linknavy!85, line width=0.8pt] (a0)--(b0) (a0)--(b1) (a1)--(b0) (a1)--(b1);
    \draw[amber, line width=0.85pt, densely dashed] (a1)--(u1);
    \filldraw[draw=linknavy, fill=linknavy] (a0) circle (2.4pt) (a1) circle (2.4pt);
    \filldraw[draw=linknavy, fill=white, line width=0.8pt] (b0) circle (2.4pt) (b1) circle (2.4pt);
    \filldraw[draw=amber, fill=amber!35, line width=0.8pt] (u1) circle (2.6pt);
    \node[font=\tiny\sffamily, text=amber, anchor=west] at (3.02,1.55) {$x_1$};
    \node[font=\tiny\sffamily, text=black!65] at (1.8,0.22) {$x_1$ is down-beat ($\hat{D}_{x_1}=\{a_1\}$)};
  \end{scope}
  \draw[-{Stealth[length=5pt]}, accentteal, line width=0.9pt] (8.45,1.4) -- (9.25,1.4)
    node[midway, above, font=\tiny\sffamily, text=accentteal] {delete $x_1$};

  % Stage 3: Minimal core C4 (4 points, no beat points)
  \begin{scope}[shift={(9.4,0)}]
    \draw[boxrule, rounded corners=2pt, fill=boxbg!50] (0,0) rectangle (3.6,2.8);
    \node[font=\scriptsize\sffamily\bfseries, text=linknavy] at (1.8,2.55) {3. Minimal Core $C_4$ (4 pts)};
    \coordinate (a0) at (1.1,0.65);
    \coordinate (a1) at (2.5,0.65);
    \coordinate (b0) at (1.1,1.75);
    \coordinate (b1) at (2.5,1.75);
    \draw[linknavy!85, line width=0.85pt] (a0)--(b0) (a0)--(b1) (a1)--(b0) (a1)--(b1);
    \filldraw[draw=linknavy, fill=linknavy] (a0) circle (2.5pt) (a1) circle (2.5pt);
    \filldraw[draw=linknavy, fill=white, line width=0.85pt] (b0) circle (2.5pt) (b1) circle (2.5pt);
    \node[font=\tiny\sffamily, text=black!65] at (1.8,0.22) {No beat points (Stong core)};
  \end{scope}
\end{tikzpicture}"""


def build_fig_graph_of_spaces() -> str:
    """Schematic graph-of-spaces architectures for the Kan-Thurston hard-row blocks."""
    return r"""\begin{tikzpicture}[
  x=1cm, y=1cm,
  vspace/.style={draw=linknavy, fill=boxbg, rounded corners=3pt, line width=0.8pt,
                 minimum width=1.60cm, minimum height=0.72cm, align=center, font=\scriptsize\sffamily},
  espace/.style={draw=accentteal, fill=accentteal!10, rounded corners=2pt, line width=0.7pt,
                 minimum width=1.22cm, minimum height=0.52cm, align=center, font=\tiny\sffamily},
  maparr/.style={-{Stealth[length=4.5pt]}, linknavy!85, line width=0.75pt},
]
  % Panel 1: X7 (109 pts)
  \begin{scope}[shift={(0, 3.8)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$X_7$ (109 pts): $H_1=\mathbb{Z}/2$, $H_2=0$, $\chi=1$};
    \node[vspace] (k1) at (0.95, 0.25) {$K$\\[-2pt]{\tiny 97 pts, $\pi_1=G$}};
    \node[espace] (e1) at (3.45, 0.25) {$C_8$\\[-2pt]{\tiny circle edge}};
    \node[vspace] (c1) at (5.95, 0.25) {$C_4$\\[-2pt]{\tiny 4 pts, $\pi_1=\mathbb{Z}$}};
    \draw[maparr] (e1) -- node[above=2pt, font=\tiny] {$a$} (k1);
    \draw[maparr] (e1) -- node[above=2pt, font=\tiny] {$c^2$} (c1);
  \end{scope}

  % Panel 2: XA (198 pts)
  \begin{scope}[shift={(7.5, 3.8)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$X_A$ (198 pts): $H_1=0$, $H_2=\mathbb{Z}$, $\chi=2$};
    \node[vspace] (ka) at (0.95, 0.25) {$K_1$\\[-2pt]{\tiny 97 pts}};
    \node[espace] (ea) at (3.45, 0.25) {$C_4$\\[-2pt]{\tiny circle edge}};
    \node[vspace] (kb) at (5.95, 0.25) {$K_2$\\[-2pt]{\tiny 97 pts}};
    \draw[maparr] (ea) -- node[above=2pt, font=\tiny] {$a_1$} (ka);
    \draw[maparr] (ea) -- node[above=2pt, font=\tiny] {$\rho(a_2)$} (kb);
  \end{scope}

  % Panel 3: X8 (537 pts)
  \begin{scope}[shift={(0, 1.9)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$X_8$ (537 pts): $H_1=0$, $H_2=\mathbb{Z}/2$, $\chi=1$};
    \node[vspace] (w) at (0.95, 0.25) {$W = T^2\cup_{u=a}K$\\[-2pt]{\tiny $H_1=\mathbb{Z},\,H_2=\mathbb{Z}$}};
    \node[espace] (e8) at (3.55, 0.25) {$C_8\times C_4$\\[-2pt]{\tiny torus edge}};
    \node[vspace] (p) at (6.05, 0.25) {$P = K\times C_4$\\[-2pt]{\tiny 388 pts, $G\times\mathbb{Z}$}};
    \draw[maparr] (e8) -- node[above=2pt, font=\tiny] {$(2u,v)$} (w);
    \draw[maparr] (e8) -- node[above=2pt, font=\tiny] {$(t,a)$} (p);
  \end{scope}

  % Panel 4: XB (792 pts)
  \begin{scope}[shift={(7.5, 1.9)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$X_B$ (792 pts): $H_1=H_2=0$, $H_3=\mathbb{Z}$, $\chi=0$};
    \node[vspace] (p1) at (0.95, 0.25) {$P_1 = K\times C_4$\\[-2pt]{\tiny 388 pts}};
    \node[espace] (eb) at (3.45, 0.25) {$T^2 = C_4^2$\\[0pt]{\tiny 16 pts}};
    \node[vspace] (p2) at (5.95, 0.25) {$P_2 = K\times C_4$\\[-2pt]{\tiny 388 pts}};
    \draw[maparr] (eb) -- node[above=2pt, font=\tiny] {$(a_1,t_1)$} (p1);
    \draw[maparr] (eb) -- node[above=2pt, font=\tiny] {$(t_2,a_2)$} (p2);
  \end{scope}

  % Panel 5: XC (856 pts)
  \begin{scope}[shift={(0, 0.0)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$X_C$ (856 pts): $H_1=0$, $H_2=\mathbb{Z}/2$, $H_3=\mathbb{Z}$, $\chi=0$};
    \node[vspace] (q1) at (0.95, 0.25) {$P_1 = K\times C_4$\\[-2pt]{\tiny 388 pts}};
    \node[espace] (ec) at (3.50, 0.25) {$C_8\times C_8$\\[-2pt]{\tiny det-2 torus}};
    \node[vspace] (q2) at (6.05, 0.25) {$P_2 = K\times C_4$\\[-2pt]{\tiny 388 pts}};
    \draw[maparr] (ec) -- node[above=2pt, font=\tiny] {$(2a_1,t_1)$} (q1);
    \draw[maparr] (ec) -- node[above=2pt, font=\tiny] {$(2t_2,a_2)$} (q2);
  \end{scope}

  % Panel 6: WTW (298 pts)
  \begin{scope}[shift={(7.5, 0.0)}]
    \node[anchor=west, font=\scriptsize\sffamily\bfseries, text=linknavy] at (0, 1.05)
      {$WTW$ (298 pts): $H_1=0$, $H_2=\mathbb{Z}\oplus\mathbb{Z}/2$, $\chi=2$};
    \node[vspace] (w1) at (0.95, 0.25) {$W_1$\\[-2pt]{\tiny $T^2_1\cup K_1$}};
    \node[espace] (ew) at (3.45, 0.25) {$C_8\times C_8$\\[-2pt]{\tiny torus edge}};
    \node[vspace] (w2) at (5.95, 0.25) {$W_2$\\[-2pt]{\tiny $T^2_2\cup K_2$}};
    \draw[maparr] (ew) -- node[above=2pt, font=\tiny] {$(2u_1,v_1)$} (w1);
    \draw[maparr] (ew) -- node[above=2pt, font=\tiny] {$(v_2,2u_2)$} (w2);
  \end{scope}
\end{tikzpicture}"""


def build_fig_implication_hasse() -> str:
    """Clean TikZ Hasse diagram of direct implications among the finite T0 properties."""
    return r"""\begin{tikzpicture}[
  x=1cm, y=1cm,
  pnode/.style={draw=linknavy, fill=boxbg, rounded corners=2pt, line width=0.65pt,
                inner sep=3pt, font=\scriptsize\sffamily, align=center},
  hnode/.style={draw=accentteal, fill=accentteal!10, rounded corners=2pt, line width=0.65pt,
                inner sep=3pt, font=\scriptsize\sffamily, align=center},
  imp/.style={-{Stealth[length=4pt]}, linknavy!80, line width=0.65pt},
]
  % Left column: Discreteness, separation, symmetry
  \node[pnode] (ind) at (0.0, 5.4) {Indiscrete\\($|X|\le 1$)};
  \node[pnode] (uh)  at (0.0, 4.1) {Uniq.\ Homog.};
  \node[pnode] (disc) at (0.0, 2.8) {Discrete $\Leftrightarrow$ Almost Disc.};
  \node[pnode] (sr)  at (-1.7, 1.4) {Semiregular};
  \node[pnode] (cn)  at (0.2, 1.4) {Compl.\ Normal};
  \node[pnode] (ed)  at (2.2, 1.4) {Ext.\ Disconn.};
  \node[pnode] (norm) at (0.2, 0.2) {Normal ($\dim=0$)};
  \node[pnode] (dim1) at (0.2, -1.0) {$\dim \le 1$};

  \draw[imp] (ind) -- (uh);
  \draw[imp] (uh) -- (disc);
  \draw[imp] (disc) -- (sr);
  \draw[imp] (disc) -- (cn);
  \draw[imp] (disc) -- (ed);
  \draw[imp] (cn) -- (norm);
  \draw[imp] (norm) -- (dim1);

  % Middle column: Connectedness, fixed points, symmetry
  \node[pnode] (hc)  at (4.6, 5.4) {Her.\ Conn.\\(Chain)};
  \node[pnode] (rig) at (4.6, 4.1) {Rigid};
  \node[pnode] (ab)  at (4.6, 2.8) {Abelian $\mathrm{Aut}$};
  \node[pnode] (hyp) at (6.7, 4.1) {Hyperconn.};
  \node[pnode] (ult) at (8.7, 4.1) {Ultraconn.};
  \node[pnode] (disp) at (6.7, 2.8) {Disp.\ Point};
  \node[pnode] (bic) at (6.7, 1.4) {Biconnected};
  \node[pnode] (conn) at (6.7, 0.2) {Connected};
  \node[pnode] (fpp) at (4.6, 1.4) {$\mathrm{FPP}$};
  \node[pnode] (hfpp) at (4.6, 0.2) {$\mathrm{HFPP}$};

  \draw[imp] (hc) -- (rig);
  \draw[imp] (rig) -- (ab);
  \draw[imp] (uh) -- (ab);
  \draw[imp] (hc) -- (hyp);
  \draw[imp] (hc) -- (ult);
  \draw[imp] (hc) to[out=205,in=70] (cn);
  \draw[imp] (hyp) -- (ed);
  \draw[imp] (ult) to[out=230,in=15] (norm);
  \draw[imp] (hyp) -- (conn);
  \draw[imp] (ult) -- (conn);
  \draw[imp] (disp) -- (bic);
  \draw[imp] (bic) -- (conn);
  \draw[imp] (fpp) -- (conn);
  \draw[imp] (fpp) -- (hfpp);

  % Right column: Homotopy and Homology
  \node[hnode] (acyc) at (11.5, 5.4) {Acyclic};
  \node[hnode] (qacyc) at (11.5, 4.1) {$\mathbb{Q}$-Acyclic};
  \node[hnode] (tfh)  at (13.3, 4.1) {TF Homology};
  \node[hnode] (h1z)  at (13.3, 2.8) {$H_1 = 0$};
  \node[hnode] (sc)   at (10.3, 2.8) {Simply Conn.};
  \node[hnode] (asph) at (11.8, 1.4) {Aspherical};
  \node[hnode] (finpi) at (9.6, 1.4) {Finite $\pi_1$};
  \node[hnode] (tfpi) at (11.8, 0.2) {TF $\pi_1$};
  \node[hnode] (abpi) at (9.6, 0.2) {Abelian $\pi_1$};

  \draw[imp] (acyc) -- (qacyc);
  \draw[imp] (acyc) -- (tfh);
  \draw[imp] (acyc) -- (h1z);
  \draw[imp] (qacyc) to[out=205,in=35] (fpp);
  \draw[imp] (sc) -- (conn);
  \draw[imp] (sc) -- (finpi);
  \draw[imp] (sc) -- (abpi);
  \draw[imp] (sc) -- (tfpi);
  \draw[imp] (sc) -- (h1z);
  \draw[imp] (asph) -- (tfpi);
\end{tikzpicture}"""


def build_all_diagrams() -> dict[str, str]:
    """Return {filename: pure_ascii_tex_content} for all Monograph 3 figures."""
    return {
        "fig_elementary_zoo.tex": build_fig_elementary_zoo() + "\n",
        "fig_beat_dismantling.tex": build_fig_beat_dismantling() + "\n",
        "fig_implication_hasse.tex": build_fig_implication_hasse() + "\n",
        "fig_small_models_grid.tex": build_fig_small_models_grid() + "\n",
        "fig_rigid_and_surfaces.tex": build_fig_rigid_and_surfaces() + "\n",
        "fig_rp2_and_moore.tex": build_fig_rp2_and_moore() + "\n",
        "fig_s3b_and_genus2.tex": build_fig_s3b_and_genus2() + "\n",
        "fig_acyclic_complexes.tex": build_fig_acyclic_complexes() + "\n",
        "fig_seifert.tex": seifert() + "\n",
        "fig_acyclic84.tex": acyclic() + "\n",
        "fig_higman.tex": higman() + "\n",
        "fig_bundle.tex": bundle() + "\n",
        "fig_klein23.tex": klein_fans() + "\n",
        "fig_open_22851dff.tex": build_fig_open_22851dff() + "\n",
        "fig_graph_of_spaces.tex": build_fig_graph_of_spaces() + "\n",
    }


if __name__ == "__main__":
    out_dir = MONOGRAPH_DIR / "generated"
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, content in build_all_diagrams().items():
        (out_dir / name).write_text(content, encoding="utf-8")
        print(f"Wrote {name} ({len(content)} bytes)")
