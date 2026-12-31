"""Build the illustrated notes in a temporary directory. Dependencies are in README.md."""

import argparse
import itertools
import os
import shutil
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from reportlab.lib.colors import HexColor
from reportlab.pdfgen.canvas import Canvas

SOURCE = Path(__file__).resolve().parent
TITLES = [
    "arcs",
    "boundary",
    "branches",
    "cutting",
    "dimension",
    "directions",
    "heat",
    "koch",
    "poles",
    "shield",
    "spacing",
    "surface",
    "three",
    "tori",
    "triangle",
    "wasserstein",
]


def embed_labels():
    """Keep widths of Helvetica labels while avoiding reader font substitutions."""
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont

    for side, suffix in (("", "Regular"), ("-Bold", "Bold"), ("-Oblique", "Italic")):
        location = (
            Path("/usr/share/fonts/truetype/liberation")
            / f"LiberationSans-{suffix}.ttf"
        )
        if location.exists():
            pdfmetrics.registerFont(TTFont("Helvetica" + side, str(location)))


ink = HexColor("#172C42")
pool = HexColor("#006659")
mint = HexColor("#E3F4EF")
line = HexColor("#B6C9CB")
gray = HexColor("#535F6B")
copper = HexColor("#A34D20")


def drawtent(tmp):
    p = Canvas(str(tmp / "tents.pdf"), pagesize=(440, 115), invariant=1)
    for j in range(2):
        p.saveState()
        p.translate(j * 228 + 4, 7)
        p.setLineWidth(0.7)
        w = 201
        p.setFillColor(mint)
        p.rect(w * 0.30, 17, w * 0.40, 60, fill=1, stroke=0)
        p.setFont("Helvetica-Bold", 9.5)
        p.setFillColor(ink)
        p.drawString(0, 95, ["Closed strip", "Open strip"][j])
        p.setFont("Helvetica", 9)
        p.setFillColor(gray)
        p.drawString(
            0,
            83,
            [
                "The tent vanishes on the Cantor set.",
                "Most of the mass sees the full angle.",
            ][j],
        )
        p.setStrokeColor(line)
        p.line(0, 17, w, 17)
        p.setFont("Helvetica", 8)
        p.drawCentredString(w * 0.5, 5, "gap")
        p.setStrokeColor(ink)
        p.setLineWidth(2)

        def cantor(x, width, n):
            if not n:
                p.line(x, 13, x + width, 13)
            else:
                cantor(x, 0.39 * width, n - 1)
                cantor(x + 0.61 * width, 0.39 * width, n - 1)

        cantor(0, 0.30 * w, 3)
        cantor(0.70 * w, 0.30 * w, 3)
        p.setLineWidth(1.7)
        p.setStrokeColor(pool)
        pts = (
            [(0, 0), (1 / 3, 0), (0.5, 1), (2 / 3, 0), (1, 0)]
            if j == 0
            else [
                (0, 0),
                (0.080, 0),
                (0.125, 0.94),
                (0.5, 1),
                (0.875, 0.94),
                (0.92, 0),
                (1, 0),
            ]
        )
        for (x0, y0), (x1, y1) in itertools.pairwise(pts):
            p.line(x0 * w, 17 + 56 * y0, x1 * w, 17 + 56 * y1)
        p.restoreState()
    p.showPage()
    p.save()


def draw_carpet(tmp):
    size = 81
    page = Canvas(str(tmp / "carpet.pdf"), pagesize=(size, size), invariant=1)
    page.setFillColor(HexColor("#006659"))
    page.rect(0, 0, size, size, fill=1, stroke=0)
    page.setFillColorRGB(1, 1, 1)

    def carpet(x, y, s):
        t = s // 3
        page.rect(x + t, y + t, t, t, fill=1, stroke=0)
        if t >= 3:
            for i in range(3):
                for j in range(3):
                    if i != 1 or j != 1:
                        carpet(x + t * i, y + t * j, t)

    carpet(0, 0, size)
    page.showPage()
    page.save()


def draw(name, tmp):
    if name == "dimension":
        draw_carpet(tmp)
    if name == "surface":
        from surfdraw import figures

        figures(tmp)
    if name == "poles":
        from polesdraw import figures

        figures(tmp)
    if name == "triangle":
        from pairdraw import figures

        figures(tmp)
    if name == "shield":
        from shielddraw import figures

        figures(tmp)
    if name == "branches":
        from treedraw import figures

        figures(tmp)
    if name == "arcs":
        from arcplate import draw

        draw(tmp)
    if name == "heat":
        from heatdraw import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "cutting":
        from cuttingdraw import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "boundary":
        from chorddraw import figures

        figures(tmp)
    if name == "spacing":
        from polydraw import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "wasserstein":
        from wdraw import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "koch":
        from kochdraw import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "three":
        from threearts import figures

        figures(tmp, ink, pool, mint, line, gray, copper)
    if name == "directions":
        drawtent(tmp)


def compile_note(name, destination):
    with TemporaryDirectory(prefix="topology-") as folder:
        tmp = Path(folder)
        draw(name, tmp)
        env = os.environ.copy()
        env["TEXINPUTS"] = os.pathsep.join((str(SOURCE), env.get("TEXINPUTS", ""), ""))
        for _ in range(2):
            proc = subprocess.run(
                [
                    "pdflatex",
                    "-no-shell-escape",
                    "-halt-on-error",
                    "-interaction=nonstopmode",
                    SOURCE / (name + ".tex"),
                ],
                cwd=tmp,
                check=False,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                env=env,
            )
            if proc.returncode:
                raise RuntimeError(proc.stdout.decode(errors="replace")[-2000:])
        for line_ in proc.stdout.decode(errors="replace").splitlines():
            if any(k in line_ for k in ("Warning", "Overfull", "Missing character")):
                print(f"{name}: {line_}")
        shutil.copyfile(tmp / (name + ".pdf"), destination / (name + ".pdf"))
        print(f"Built {name}", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="directory for the PDFs")
    parser.add_argument("titles", nargs="*", help="optional note names without .tex")
    args = parser.parse_args()
    unknown = set(args.titles) - set(TITLES)
    if unknown:
        parser.error("Unknown note. Choose from " + ", ".join(TITLES))
    args.output.mkdir(parents=True, exist_ok=True)
    embed_labels()
    for name in args.titles or TITLES:
        compile_note(name, args.output)


if __name__ == "__main__":
    main()
