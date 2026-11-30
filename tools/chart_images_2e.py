# /// script
# requires-python = ">=3.11"
# dependencies = ["pillow>=10.1", "numpy>=1.26", "scipy>=1.11"]
# ///
"""Image preparation for the reference charts of the second edition of Steen &
Seebach, *Counterexamples in Topology* (Springer 1978, Dover reprint 1995), read
from the project's PDF scan of that reprint (source id ``steen-seebach-2e``; single
pages, printed page = PDF page - 15; charts on PDF pages 202-218). The PDF's path
is given by ``--pdf`` (default ``references/counterexamples-in-topology-2.pdf``).

Produces, under ``work/steen-seebach-2e/charts/``:

* ``source/pdf-NNN.png``     lossless 1-bit page image (the scan's 600 ppi JBIG2
                             text mask, via ``pdfimages``; ink black)
* ``deskewed/<key>.png``     the page rotated so that the chart rules are level
* ``grid/<key>.json``        fitted cell grid (row/column extents, labels, flags)
* ``overlay/<key>.png``      deskewed page with the grid drawn on (checking)
* ``strips/<key>-sNN[-a|-b].png`` strips for vision transcription
* ``strips/index.json``      index of all strips

where ``<key>`` is ``<chart>-pNNN`` and NNN is the PDF page number of copy 2.

Usage::

    uv run tools/chart_images_2e.py prepare
    uv run tools/chart_images_2e.py --pdf path/to/copy.pdf prepare
    uv run tools/chart_images_2e.py crop general 23 t2 --context 2
    uv run tools/chart_images_2e.py crop compactness 66 compact --pdf-page 204
    uv run tools/chart_images_2e.py classify   # shape-based cell reading (needs prepare)

Requires ``pdfimages`` and ``pdftotext`` (poppler) on PATH. ``pdftotext`` is used
only to cross-check the printed row labels (example numbers) against the grid.

Page layout of copy 2: every chart page is a single upright page with three
horizontal rules (top, below the rotated column headers, bottom). The special
charts and the left (even) pages of the General Reference Chart print the example
numbers at the left; the right (odd) pages of the general chart have no row
labels and carry the same examples as the facing left page.

The ``half`` field in the grid/strip JSON is "L" for an even (left-hand) printed
page, "R" for odd (the side of the spread).
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import re
import shutil
import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_PDF = ROOT / "references" / "counterexamples-in-topology-2.pdf"
PDF = DEFAULT_PDF  # set from --pdf in main()
PDF_REL = "references/counterexamples-in-topology-2.pdf"  # PDF as recorded in grid files
OUT = ROOT / "work" / "steen-seebach-2e" / "charts"

# --------------------------------------------------------------------------
# Static description of the charts. Column headers as printed in copy 2 (checked
# by eye against every page's header band); property ids as in the project's
# property vocabulary. Row lists = the example numbers printed on each page
# (checked by eye and against the OCR layer at `prepare` time).
# --------------------------------------------------------------------------

GENERAL_LEFT = [
    ("t0", "T₀"), ("t1", "T₁"), ("t2", "T₂"), ("t2-half", "T₂½"), ("t3", "T₃"),
    ("t3-half", "T₃½"), ("t4", "T₄"), ("t5", "T₅"), ("urysohn", "Urysohn"),
    ("semiregular", "Semiregular"), ("regular", "Regular"),
    ("completely-regular", "Completely Regular"), ("normal", "Normal"),
    ("completely-normal", "Completely Normal"), ("perfectly-normal", "Perfectly Normal"),
    ("compact", "Compact"), ("sigma-compact", "σ-Compact"), ("lindelof", "Lindelöf"),
    ("countably-compact", "Countably Compact"),
    ("sequentially-compact", "Sequentially Compact"),
    ("weakly-countably-compact", "Weak. Count. Compact"), ("pseudocompact", "Pseudocompact"),
    ("locally-compact", "Locally Compact"), ("strongly-locally-compact", "Strong Loc. Compact"),
    ("sigma-locally-compact", "σ-Locally Compact"), ("separable", "Separable"),
    ("second-countable", "Second Countable"), ("first-countable", "First Countable"),
    ("countable-chain-condition", "Count. Chain Cond."), ("paracompact", "Paracompact"),
]
GENERAL_RIGHT = [
    ("metacompact", "Metacompact"), ("countably-paracompact", "Count. Paracompact"),
    ("countably-metacompact", "Count. Metacompact"), ("fully-normal", "Fully Normal"),
    ("fully-t4", "Fully T₄"), ("connected", "Connected"), ("path-connected", "Path Connected"),
    ("arc-connected", "Arc Connected"), ("hyperconnected", "Hyperconnected"),
    ("ultraconnected", "Ultraconnected"), ("locally-connected", "Locally Connected"),
    ("locally-path-connected", "Local Path Connected"),
    ("locally-arc-connected", "Local Arc Connected"), ("biconnected", "Biconnected"),
    ("has-dispersion-point", "Has Dispersion Point"),
    ("totally-path-disconnected", "Totally Path Disc."),
    ("totally-disconnected", "Totally Disconnected"), ("totally-separated", "Totally Separated"),
    ("extremally-disconnected", "Extremally Disc."), ("zero-dimensional", "Zero Dimensional"),
    ("scattered", "Scattered"), ("discrete", "Discrete"), ("metrizable", "Metrizable"),
    ("sigma-locally-finite-base", "σ-Locally Finite Base"),
    ("topologically-complete", "Topol. Complete"), ("second-category", "Second Category"),
    ("countable", "Countable"), ("cardinality-less-than-c", "Card Less Than c"),
    ("cardinality-c", "Card = c"), ("cardinality-at-most-2-to-c", "Card Not Exc. 2ᶜ"),
    ("strongly-connected", "Strongly Connected"),
]
SEPARATION = [
    ("t0", "T₀"), ("t1", "T₁"), ("t2", "T₂"), ("t2-half", "T₂½"), ("t3", "T₃"),
    ("t3-half", "T₃½"), ("t4", "T₄"), ("t5", "T₅"), ("semiregular", "Semiregular"),
    ("regular", "Regular"), ("urysohn", "Urysohn"), ("completely-regular", "Completely Regular"),
    ("normal", "Normal"), ("completely-normal", "Completely Normal"),
    ("perfectly-normal", "Perfectly Normal"),
]
COMPACTNESS = [
    ("compact", "Compact"), ("sigma-compact", "σ-Compact"), ("lindelof", "Lindelöf"),
    ("countably-compact", "Countably Compact"), ("sequentially-compact", "Sequentially Compact"),
    ("weakly-countably-compact", "Weakly Countably Compact"), ("pseudocompact", "Pseudocompact"),
    ("locally-compact", "Locally Compact"),
    ("strongly-locally-compact", "Strong Local Compactness"),
    ("sigma-locally-compact", "σ-Locally Compact"), ("separable", "Separable"),
    ("second-countable", "Second Countable"), ("first-countable", "First Countable"),
    ("countable-chain-condition", "Countable Chain"), ("metrizable", "Metrizable"),
]
PARACOMPACTNESS = [
    ("compact", "Compact"), ("paracompact", "Paracompact"), ("metacompact", "Metacompact"),
    ("countably-compact", "Countably Compact"),
    ("countably-paracompact", "Countably Paracompact"),
    ("countably-metacompact", "Countably Metacompact"), ("fully-normal", "Fully Normal"),
    ("fully-t4", "Fully T₄"), ("metrizable", "Metrizable"),
]
CONNECTEDNESS = [
    ("connected", "Connected"), ("path-connected", "Path Connected"),
    ("arc-connected", "Arc Connected"), ("hyperconnected", "Hyperconnected"),
    ("ultraconnected", "Ultraconnected"), ("locally-connected", "Locally Connected"),
    ("locally-path-connected", "Locally Path Connected"),
    ("locally-arc-connected", "Locally Arc Connected"), ("biconnected", "Biconnected"),
    ("has-dispersion-point", "Dispersion Point"),
]
DISCONNECTEDNESS = [
    ("t0", "T₀"), ("t1", "T₁"), ("t2", "T₂"), ("urysohn", "Urysohn"), ("regular", "Regular"),
    ("totally-path-disconnected", "Totally Path Disconnected"),
    ("totally-disconnected", "Totally Disconnected"), ("totally-separated", "Totally Separated"),
    ("extremally-disconnected", "Extremally Disconnected"),
    ("zero-dimensional", "Zero Dimensional"), ("scattered", "Scattered"),
]
METRIZABILITY = [
    ("metrizable", "Metrizable"), ("regular", "Regular"), ("second-countable", "Second Countable"),
    ("sigma-locally-finite-base", "σ-Locally Finite Base"),
    ("topologically-complete", "Topologically Complete"), ("second-category", "Second Category"),
    ("t2", "Hausdorff"), ("compact", "Compact"), ("locally-compact", "Locally Compact"),
    ("countably-compact", "Countably Compact"), ("paracompact", "Paracompact"),
]


def _rows(s: str) -> list[int]:
    return [int(x) for x in s.split()]


@dataclass
class Page:
    chart: str
    pdf_page: int
    rows: list[int]
    columns: list[tuple[str, str]]
    has_labels: bool  # printed row labels (example numbers) at the left
    notes: list[str] = field(default_factory=list)

    @property
    def printed_page(self) -> int:
        return self.pdf_page - 15

    @property
    def half(self) -> str:
        return "L" if self.printed_page % 2 == 0 else "R"

    @property
    def key(self) -> str:
        return f"{self.chart}-p{self.pdf_page:03d}"


GENERAL_NOTE = (
    "General Reference Chart: each two-page spread carries the same examples on both "
    "pages; the left (even) page has the example numbers and columns 1-30 (T₀ .. "
    "Paracompact), the right (odd) page has no row labels and columns 1-31 "
    "(Metacompact .. Strongly Connected). Right-page rows are assigned from the fitted "
    "row lattice (same row count as the facing page, first and last rows inked).")

PAGES: list[Page] = [
    Page("separation", 202,
         _rows("4 8 13 17 18 21 24 28 43 52 53 54 55 57 60 63 66 75 78 79 80 81 82 84 86 88 "
               "90 91 92 93 94 100 101 103 105 126"), SEPARATION, True),
    Page("compactness", 203,
         _rows("2 3 6 9 10 14 15 19 20 21 22 25 26 28 30 31 36 42 43 47 48 50 51 52 57 58 60 63 65"),
         COMPACTNESS, True),
    Page("compactness", 204,
         _rows("66 68 70 71 75 76 77 78 79 82 87 89 97 98 99 100 101 102 103 105 106 107 109 111 "
               "112 113 132 136 139 140 141"), COMPACTNESS, True,
         notes=["Table II (continued): header repeated."]),
    Page("paracompactness", 205,
         _rows("28 42 51 54 62 64 78 82 84 85 89 96 103 143"), PARACOMPACTNESS, True),
    Page("connectedness", 206,
         _rows("3 9 14 17 18 19 28 35 46 48 52 53 55 56 57 60 61 66 75 101 116 118 119 120 121 "
               "126 128 132"), CONNECTEDNESS, True),
    Page("disconnectedness", 207,
         _rows("6 8 23 26 27 29 30 35 42 51 57 58 60 65 66 70 72 79 80 90 91 95 96 99 102 111 "
               "127 129 136 139"), DISCONNECTEDNESS, True),
    Page("metrizability", 208,
         _rows("23 24 28 30 31 35 43 45 51 58 59 65 70 71 75 83 85 102 103 104 107 108 111 132 "
               "136 139 140 141"), METRIZABILITY, True),
]
for _pdf, _lo, _hi in ((209, 1, 22), (211, 23, 58), (213, 59, 94), (215, 95, 130),
                       (217, 131, 143)):
    PAGES.append(Page("general", _pdf, list(range(_lo, _hi + 1)), GENERAL_LEFT, True,
                      notes=[GENERAL_NOTE]))
    PAGES.append(Page("general", _pdf + 1, list(range(_lo, _hi + 1)), GENERAL_RIGHT, False,
                      notes=[GENERAL_NOTE]))

# Cells judged damaged by eye (zoomed views of the page image). These are the
# only defective glyphs found in the chart pages of copy 2.
EYE_DAMAGED: dict[str, list[tuple[int, str, str]]] = {
    "general-p213": [
        (81, "sigma-locally-compact", "damaged glyph: unidentifiable broken shape"),
        (82, "sigma-locally-compact", "damaged glyph: only the left arc (of a 0?) and a speck"),
    ],
}

# --------------------------------------------------------------------------
# Image helpers
# --------------------------------------------------------------------------


def extract_pages(dest: Path) -> dict[int, Path]:
    """Lossless 1-bit ink image of each chart page (the JBIG2 text mask)."""
    dest.mkdir(parents=True, exist_ok=True)
    if not shutil.which("pdfimages"):
        sys.exit("pdfimages (poppler) is required")
    out = {}
    for p in sorted({pg.pdf_page for pg in PAGES}):
        target = dest / f"pdf-{p:03d}.png"
        if not target.exists():
            with tempfile.TemporaryDirectory() as td:
                subprocess.run(["pdfimages", "-f", str(p), "-l", str(p), "-png", str(PDF),
                                f"{td}/x"], check=True)
                masks = [f for f in sorted(Path(td).glob("x-*.png"))
                         if Image.open(f).mode == "1"]
                if len(masks) != 1:
                    sys.exit(f"PDF page {p}: expected one 1-bit mask image, got {len(masks)}")
                m = Image.open(masks[0])
                # In this scan the mask is white where there is ink: invert so ink is black.
                a = ~np.asarray(m, dtype=bool)
                Image.fromarray(a).save(target, optimize=True)
        out[p] = target
    return out


def ink(img: Image.Image) -> np.ndarray:
    return np.asarray(img.convert("L")) < 128


def find_rules(m: np.ndarray, frac: float = 0.55) -> list[float]:
    s = m.sum(1)
    ys = np.where(s > frac * m.shape[1])[0]
    out: list[list[int]] = []
    for y in ys:
        if out and y - out[-1][1] <= 12:
            out[-1][1] = y
        else:
            out.append([y, y])
    return [(a + b) / 2 for a, b in out]


def rule_slope(m: np.ndarray, y: float) -> tuple[float, int]:
    """Slope of a horizontal rule near y (fit to per-column ink centroids)."""
    y0, y1 = int(y) - 20, int(y) + 21
    band = m[y0:y1]
    xs, cs = [], []
    for x in range(0, m.shape[1], 25):
        col = band[:, x]
        if 2 <= col.sum() <= 12:
            xs.append(x)
            cs.append(np.mean(np.where(col)[0]))
    if len(xs) < 20:
        return 0.0, 0
    xs, cs = np.array(xs), np.array(cs)
    for _ in range(2):
        k, b = np.polyfit(xs, cs, 1)
        res = cs - (k * xs + b)
        good = np.abs(res) < 2.5
        xs, cs = xs[good], cs[good]
    k, b = np.polyfit(xs, cs, 1)
    return float(k), len(xs)


def rotate_point(x: float, y: float, angle: float, c: tuple[float, float]) -> tuple[float, float]:
    """Where PIL's Image.rotate(angle, center=c) moves the point (x, y)."""
    t = math.radians(angle)
    dx, dy = x - c[0], y - c[1]
    return (c[0] + dx * math.cos(t) + dy * math.sin(t),
            c[1] - dx * math.sin(t) + dy * math.cos(t))


def cluster(vals: list[float], gap: float) -> list[list[int]]:
    order = np.argsort(vals)
    groups: list[list[int]] = []
    for i in order:
        if groups and vals[i] - vals[groups[-1][-1]] <= gap:
            groups[-1].append(int(i))
        else:
            groups.append([int(i)])
    return groups


def components(m: np.ndarray, y0: int, y1: int) -> list[dict]:
    """Connected ink components whose bbox lies inside rows y0..y1 (glyphs, dashes)."""
    from scipy import ndimage
    sub = m[y0:y1]
    lab, n = ndimage.label(sub)
    out = []
    for i, sl in enumerate(ndimage.find_objects(lab)):
        ys, xs = sl
        h, w = ys.stop - ys.start, xs.stop - xs.start
        area = int((lab[sl] == i + 1).sum())
        out.append({"x0": xs.start, "x1": xs.stop, "y0": ys.start + y0, "y1": ys.stop + y0,
                    "h": h, "w": w, "area": area,
                    "xc": (xs.start + xs.stop) / 2, "yc": (ys.start + ys.stop) / 2 + y0})
    return out


def is_glyph(c: dict) -> bool:
    """Glyph or dash (not a speck, not a rule fragment)."""
    if c["w"] >= 140:
        return False
    return c["h"] > 25 or (4 <= c["h"] <= 12 and 25 <= c["w"] <= 70)


def ocr_labels(pdf_page: int, angle: float, centre: tuple[float, float], W: int, H: int
               ) -> list[tuple[str, float, float]]:
    """OCR words of the page as (text, x, y) in deskewed pixel coordinates."""
    if not shutil.which("pdftotext"):
        return []
    html = subprocess.run(["pdftotext", "-f", str(pdf_page), "-l", str(pdf_page), "-bbox",
                           str(PDF), "-"], capture_output=True, text=True).stdout
    pm = re.search(r'<page width="([\d.]+)" height="([\d.]+)"', html)
    if not pm:
        return []
    sx, sy = W / float(pm.group(1)), H / float(pm.group(2))
    out = []
    for m in re.finditer(r'xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">'
                         r'([^<]*)<', html):
        x0, y0, x1, y1 = (float(m.group(i)) for i in range(1, 5))
        x, y = rotate_point((x0 + x1) / 2 * sx, (y0 + y1) / 2 * sy, angle, centre)
        out.append((m.group(5), x, y))
    return out


# --------------------------------------------------------------------------
# Grid fitting
# --------------------------------------------------------------------------


def analyse(pg: Page, page: Image.Image) -> tuple[Image.Image, dict]:
    m0 = ink(page)
    H, W = m0.shape
    rules0 = find_rules(m0)
    if len(rules0) != 3:
        raise SystemExit(f"{pg.key}: expected 3 rules, found {len(rules0)}: {rules0}")
    slopes = [rule_slope(m0, y) for y in rules0]
    k = float(np.average([s for s, n in slopes], weights=[max(n, 1) for s, n in slopes]))
    angle = math.degrees(math.atan(k))  # PIL rotates counter-clockwise; this levels the rules
    centre = (W / 2, H / 2)
    img = page.convert("L").rotate(angle, resample=Image.BICUBIC, center=centre,
                                   fillcolor=255)
    m = ink(img)
    rules = find_rules(m)
    if len(rules) != 3:
        raise SystemExit(f"{pg.key}: expected 3 rules after deskew, found {rules}")
    resid = [rule_slope(m, y)[0] for y in rules]
    r_top, r_sep, r_bot = (int(round(r)) for r in rules)
    d0, d1 = r_sep + 8, r_bot - 8
    problems: list[str] = []

    comps = [c for c in components(m, d0, d1) if is_glyph(c)]
    # ---- columns ----------------------------------------------------------
    ncol = len(pg.columns)
    groups = cluster([c["xc"] for c in comps], 22)
    if len(groups) < ncol:
        problems.append(f"only {len(groups)} x-clusters for {ncol} columns")
    data_groups = groups[-ncol:]
    label_groups = groups[:-ncol]
    xcent = [float(np.mean([comps[i]["xc"] for i in g])) for g in data_groups]
    cpitch = float(np.median(np.diff(xcent)))
    lat = np.polyfit(np.arange(ncol), xcent, 1)
    cres = np.array(xcent) - np.polyval(lat, np.arange(ncol))
    if np.abs(np.diff(xcent)).min() < 0.6 * cpitch or np.abs(np.diff(xcent)).max() > 1.4 * cpitch:
        problems.append("irregular column spacing")
    if pg.has_labels:
        if not label_groups:
            problems.append("no row-label clusters found")
    elif label_groups:
        problems.append(f"unexpected ink left of the data columns: {len(label_groups)} clusters")
    label_comps = [comps[i] for g in label_groups for i in g]
    data_comps = [comps[i] for g in data_groups for i in g]
    # header check: each column's x-centre should fall on inked header text
    hb0, hb1 = r_top + 6, r_sep - 6
    hprof = m[hb0:hb1].sum(0)
    header_ink = []
    for xc in xcent:
        a, b = int(xc - cpitch * 0.3), int(xc + cpitch * 0.3)
        header_ink.append(int(hprof[a:b].sum()))
    if min(header_ink) < 300:
        problems.append(f"a data column has no header text above it: {header_ink}")

    # ---- rows -------------------------------------------------------------
    nrow = len(pg.rows)
    ycs = [c["yc"] for c in data_comps + label_comps]
    rgroups = cluster(ycs, 25)
    rc = [float(np.mean([ycs[i] for i in g])) for g in rgroups]
    if nrow > 1:
        rpitch = (rc[-1] - rc[0]) / (nrow - 1)
    else:
        rpitch = 80.0
    rorigin = rc[0]
    slots = [(y - rorigin) / rpitch for y in rc]
    rfrac = max(abs(s - round(s)) for s in slots)
    if rfrac > 0.2:
        problems.append(f"row clusters off the lattice (max {rfrac:.2f} of a row)")
    if len({round(s) for s in slots}) != len(slots):
        problems.append("two row clusters fall in one lattice slot")
    if not 70 < rpitch < 90:
        problems.append(f"implausible row pitch {rpitch:.1f}")
    rows = []
    occupied = {round(s) for s in slots}
    for i, s in enumerate(pg.rows):
        yc = rorigin + i * rpitch
        rows.append({"index": i, "space": s, "y0": int(round(yc - rpitch / 2)),
                     "y1": int(round(yc + rpitch / 2)), "y_center": round(yc, 1),
                     "inked": i in occupied})
    # ---- printed row labels ----------------------------------------------
    label_x = None
    if label_comps:
        label_x = [min(c["x0"] for c in label_comps), max(c["x1"] for c in label_comps)]
        for r in rows:
            r["printed_label_ink"] = any(r["y0"] <= c["yc"] < r["y1"] for c in label_comps)
        nolab = [r["space"] for r in rows if not r["printed_label_ink"]]
        if nolab:
            problems.append(f"rows with no printed label ink: {nolab}")
        words = ocr_labels(pg.pdf_page, angle, centre, W, H)
        mism = []
        for r in rows:
            ws = [t for t, x, y in words if x < xcent[0] - cpitch * 0.5
                  and r["y0"] <= y < r["y1"] and d0 <= y <= d1]
            r["label_ocr"] = " ".join(ws) if ws else None
            if r["label_ocr"] != str(r["space"]):
                mism.append((r["space"], r["label_ocr"]))
        lab_check = {"ocr_matches": nrow - len(mism), "rows": nrow, "mismatches": mism}
    else:
        lab_check = None

    columns = []
    for j, (pid, label) in enumerate(pg.columns):
        xc = xcent[j]
        left = (xcent[j - 1] + xc) / 2 if j > 0 else xc - cpitch / 2
        right = (xcent[j + 1] + xc) / 2 if j + 1 < ncol else xc + cpitch / 2
        columns.append({"index": j, "property": pid, "label": label, "x0": int(round(left)),
                        "x1": int(round(right)), "x_center": round(xc, 1), "present": True,
                        "marks_on_page": len(data_groups[j]), "status": "ok",
                        "status_by_eye": "legible"})
    flagged = []
    for s, pid, why in EYE_DAMAGED.get(pg.key, []):
        flagged.append({"space": s, "property": pid, "status": "damaged", "source": "eye",
                        "note": why})
        for col in columns:
            if col["property"] == pid:
                col["status"] = "damaged in 1 row" if col["status"] == "ok" else col["status"]

    grid = {
        "chart": pg.chart, "pdf_page": pg.pdf_page, "half": pg.half,
        "printed_page": pg.printed_page,
        "image": f"deskewed/{pg.key}.png", "image_size": [W, H],
        "source": {"pdf": PDF_REL, "page_image": f"source/pdf-{pg.pdf_page:03d}.png",
                   "resolution_ppi": 600, "rotation_deg": round(angle, 4),
                   "rotation_centre": [centre[0], centre[1]],
                   "rotation_note": "PIL Image.rotate(angle, center, BICUBIC) of the 1-bit page "
                                    "image (as greyscale); residual rule slopes after: "
                                    + ", ".join(f"{r:+.5f}" for r in resid)},
        "rules_y": {"top": r_top, "header_bottom": r_sep, "bottom": r_bot},
        "header_band": [r_top + 14, r_sep - 8],
        "data_band": [d0, d1],
        "label_x": label_x,
        "row_lattice": {"origin": round(rorigin, 2), "pitch": round(rpitch, 3),
                        "detected_rows": len(rc), "max_offset_rows": round(rfrac, 3),
                        "offset_from_header_rule": round(rorigin - r_sep, 1)},
        "col_lattice": {"origin": round(float(lat[1]), 2), "pitch": round(float(lat[0]), 3),
                        "detected_cols": len(data_groups),
                        "residual_rms": round(float(np.sqrt(np.mean(cres ** 2))), 2),
                        "residual_max": round(float(np.abs(cres).max()), 2),
                        "note": "columns are the x-clusters of the glyphs; every column has "
                                "marks on every page and inked header text above it"},
        "label_check": lab_check,
        "rows": rows, "columns": columns,
        "flagged_cells": flagged,
        "flagged_cells_note": "cells judged damaged by eye; the classifier adds its own "
                              "low-confidence cells in transcriptions/cv/",
        "problems": problems, "notes": pg.notes,
    }
    return img, grid


# --------------------------------------------------------------------------
# Rendering
# --------------------------------------------------------------------------

ROW_TINT = (255, 243, 205)
GROUP_LINE = (90, 140, 230)
MAX_BODY_W = 1500  # strips are scaled down if wider than this (special charts)


def font(size: int) -> ImageFont.FreeTypeFont:
    return ImageFont.load_default(size=size)


def tinted(gray: Image.Image, tint_mask: np.ndarray, tint: tuple[int, int, int]) -> Image.Image:
    g = np.asarray(gray.convert("L"), dtype=np.float64) / 255.0
    rgb = np.stack([g * 255] * 3, axis=-1)
    t = np.array(tint, dtype=np.float64) / 255.0
    rgb[tint_mask] = rgb[tint_mask] * t
    return Image.fromarray(rgb.clip(0, 255).astype(np.uint8), "RGB")


def render_strip(img: Image.Image, grid: dict, row_idx: list[int], col_idx: list[int],
                 title: str) -> Image.Image:
    cols = [c for c in grid["columns"] if c["index"] in col_idx]
    rows = [grid["rows"][i] for i in row_idx]
    allc = grid["columns"]
    x0 = cols[0]["x0"] - (20 if cols[0] is allc[0] else 0)
    x1 = cols[-1]["x1"] + (20 if cols[-1] is allc[-1] else 0)
    if grid["label_x"] is not None and col_idx[0] == 0:
        x0 = min(x0, grid["label_x"][0] - 15)
    S = min(1.0, MAX_BODY_W / (x1 - x0))
    hy0, hy1 = grid["header_band"]
    hm = ink(img.crop((x0, hy0, x1, hy1)))
    inked = np.where(hm.sum(1) > 0)[0]
    if len(inked):
        hy0 = hy0 + max(0, int(inked[0]) - 10)
    ry0, ry1 = rows[0]["y0"], rows[-1]["y1"]

    def crop(xa, ya, xb, yb):
        c = img.crop((xa, ya, xb, yb))
        return c.resize((round((xb - xa) * S), round((yb - ya) * S)), Image.LANCZOS)

    head = crop(x0, hy0, x1, hy1).convert("RGB")
    body = crop(x0, ry0, x1, ry1)
    bm = np.zeros((body.height, body.width), dtype=bool)
    for k, r in enumerate(rows):
        if k % 2 == 1:
            bm[round((r["y0"] - ry0) * S):round((r["y1"] - ry0) * S), :] = True
    body = tinted(body, bm, ROW_TINT)
    margin_l = margin_r = 110
    top_idx, title_h, gap = 40, 36, 6
    Wt = margin_l + body.width + margin_r
    tw = int(ImageDraw.Draw(Image.new("RGB", (1, 1))).textlength(title, font=font(22))) + 20
    if tw > Wt:
        margin_r += tw - Wt
        Wt = tw
    Ht = title_h + top_idx + head.height + gap + body.height + top_idx
    out = Image.new("RGB", (Wt, Ht), (255, 255, 255))
    d = ImageDraw.Draw(out)
    d.text((10, 6), title, fill=(0, 0, 0), font=font(22))
    hy = title_h + top_idx
    by = hy + head.height + gap
    out.paste(head, (margin_l, hy))
    out.paste(body, (margin_l, by))

    def X(x):
        return margin_l + (x - x0) * S

    for c in cols:
        n = c["index"] + 1
        for yy in (title_h + 2, by + body.height + 4):
            d.text((X(c["x_center"]), yy + 17), str(n),
                   fill=(0, 0, 160) if n % 5 == 0 else (90, 90, 90),
                   font=font(24 if n % 5 == 0 else 20), anchor="mm")
        if n % 5 == 0 and c is not cols[-1]:
            bx = X(c["x1"])
            d.line([(bx, title_h), (bx, Ht - 4)], fill=GROUP_LINE, width=2)
    for k, r in enumerate(rows):
        ya, yb = by + (r["y0"] - ry0) * S, by + (r["y1"] - ry0) * S
        if k % 2 == 1:
            d.rectangle([0, ya, margin_l - 6, yb], fill=ROW_TINT)
            d.rectangle([margin_l + body.width + 6, ya, Wt, yb], fill=ROW_TINT)
        cy = by + (r["y_center"] - ry0) * S
        d.text((margin_l - 14, cy), str(r["space"]), fill=(180, 0, 0), font=font(30), anchor="rm")
        d.text((margin_l + body.width + 14, cy), str(r["space"]), fill=(180, 0, 0),
               font=font(30), anchor="lm")
    return out


def _ascii(s: str) -> str:
    """The default font lacks sub/superscripts: write them plainly in titles."""
    return s.translate(str.maketrans("₀₁₂₃₄₅ᶜ", "012345c")).replace("σ", "sigma")


def render_overlay(img: Image.Image, grid: dict) -> Image.Image:
    out = img.convert("RGB")
    d = ImageDraw.Draw(out)
    for r in grid["rows"]:
        d.line([(0, r["y0"]), (out.width, r["y0"])], fill=(255, 0, 0), width=2)
        d.text((8, r["y_center"]), str(r["space"]), fill=(255, 0, 0), font=font(36), anchor="lm")
    last = grid["rows"][-1]["y1"]
    d.line([(0, last), (out.width, last)], fill=(255, 0, 0), width=2)
    for c in grid["columns"]:
        d.line([(c["x0"], grid["header_band"][0]), (c["x0"], last)], fill=(0, 0, 255), width=2)
    c = grid["columns"][-1]
    d.line([(c["x1"], grid["header_band"][0]), (c["x1"], last)], fill=(0, 0, 255), width=2)
    for f in grid["flagged_cells"]:
        r = next(r for r in grid["rows"] if r["space"] == f["space"])
        c = next(c for c in grid["columns"] if c["property"] == f["property"])
        d.rectangle([c["x0"] + 3, r["y0"] + 3, c["x1"] - 3, r["y1"] - 3], outline=(255, 140, 0),
                    width=5)
    return out


def chunks(n: int, size: int) -> list[list[int]]:
    k = max(1, math.ceil(n / size))
    base, extra = divmod(n, k)
    out, i = [], 0
    for j in range(k):
        m = base + (1 if j < extra else 0)
        out.append(list(range(i, i + m)))
        i += m
    return out


def col_blocks(pg: Page) -> list[tuple[str, list[int]]]:
    idx = list(range(len(pg.columns)))
    if pg.chart != "general":
        return [("", idx)]
    return [("a", idx[:15]), ("b", idx[15:])]


def cmd_prepare(args: argparse.Namespace) -> None:
    out = OUT
    pages = extract_pages(out / "source")
    for sub in ("deskewed", "grid", "overlay", "strips"):
        d = out / sub
        d.mkdir(parents=True, exist_ok=True)
        for f in d.glob("*"):
            if f.is_file():
                f.unlink()
    index, summary = [], []
    grids = {}
    for pg in PAGES:
        img, grid = analyse(pg, Image.open(pages[pg.pdf_page]))
        grids[pg.pdf_page] = grid
        img.save(out / "deskewed" / f"{pg.key}.png", optimize=True)
        render_overlay(img, grid).save(out / "overlay" / f"{pg.key}.png")
        rl, cl = grid["row_lattice"], grid["col_lattice"]
        lc = grid["label_check"]
        summary.append(
            f"{pg.key} (p.{pg.printed_page}): rot {grid['source']['rotation_deg']:+.3f}°  "
            f"rows {len(pg.rows)} pitch {rl['pitch']:.2f} (clusters {rl['detected_rows']}, "
            f"max off-lattice {rl['max_offset_rows']})  cols {cl['detected_cols']}/"
            f"{len(pg.columns)} pitch {cl['pitch']:.2f} (rms {cl['residual_rms']}, max "
            f"{cl['residual_max']})  blank rows {[r['space'] for r in grid['rows'] if not r['inked']]}"
            + (f"  labels OCR {lc['ocr_matches']}/{lc['rows']} {lc['mismatches'] or ''}" if lc else
               "  (no printed labels)")
            + (f"  PROBLEMS {grid['problems']}" if grid["problems"] else ""))
        for si, ridx in enumerate(chunks(len(pg.rows), args.rows_per_strip), start=1):
            for tag, cidx in col_blocks(pg):
                name = f"{pg.key}-s{si:02d}{'-' + tag if tag else ''}.png"
                cols = [grid["columns"][i] for i in cidx]
                spaces = [grid["rows"][i]["space"] for i in ridx]
                title = _ascii(f"{pg.chart} chart (2nd ed.), printed p.{pg.printed_page} (PDF "
                         f"{pg.pdf_page}), spaces {spaces[0]}-{spaces[-1]}, columns "
                         f"{cols[0]['index'] + 1}-{cols[-1]['index'] + 1} "
                         f"({cols[0]['label']} .. {cols[-1]['label']})")
                render_strip(img, grid, ridx, cidx, title).save(out / "strips" / name,
                                                                 optimize=True)
                index.append({
                    "file": name, "chart": pg.chart, "pdf_page": pg.pdf_page, "half": pg.half,
                    "printed_page": pg.printed_page, "spaces": spaces,
                    "properties": [c["property"] for c in cols],
                    "column_numbers": [c["index"] + 1 for c in cols],
                    "labels": [c["label"] for c in cols],
                    "absent_properties": [],
                    "flagged_cells": [f for f in grid["flagged_cells"] if f["space"] in spaces
                                      and f["property"] in [c["property"] for c in cols]],
                })
        (out / "grid" / f"{pg.key}.json").write_text(json.dumps(grid, indent=1,
                                                                ensure_ascii=False))
    # spread consistency for the general chart (right pages have no labels)
    for L in (209, 211, 213, 215, 217):
        a, b = grids[L], grids[L + 1]
        summary.append(
            f"spread {L}/{L + 1}: row pitch {a['row_lattice']['pitch']:.2f}/"
            f"{b['row_lattice']['pitch']:.2f}, first row below header rule "
            f"{a['row_lattice']['offset_from_header_rule']}/"
            f"{b['row_lattice']['offset_from_header_rule']} px, data band height "
            f"{a['rules_y']['bottom'] - a['rules_y']['header_bottom']}/"
            f"{b['rules_y']['bottom'] - b['rules_y']['header_bottom']} px")
    (out / "strips" / "index.json").write_text(json.dumps(index, indent=1, ensure_ascii=False))
    (out / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    print(f"{len(index)} strips written to {out / 'strips'}")


def find_grid(chart: str, space: int, prop: str, pdf_page: int | None) -> list[Path]:
    hits = []
    for g in sorted((OUT / "grid").glob(f"{chart}-p*.json")):
        grid = json.loads(g.read_text())
        if pdf_page and grid["pdf_page"] != pdf_page:
            continue
        if any(r["space"] == space for r in grid["rows"]) and any(
                c["property"] == prop for c in grid["columns"]):
            hits.append(g)
    return hits


def cmd_crop(args: argparse.Namespace) -> None:
    hits = find_grid(args.chart, args.space, args.property, args.pdf_page)
    if not hits:
        sys.exit("no grid contains that cell (run `prepare` first?)")
    if len(hits) > 1:
        sys.exit(f"ambiguous, give --pdf-page: {[h.name for h in hits]}")
    grid = json.loads(hits[0].read_text())
    img = Image.open(OUT / grid["image"]).convert("L")
    rows, cols = grid["rows"], grid["columns"]
    ri = next(i for i, r in enumerate(rows) if r["space"] == args.space)
    ci = next(i for i, c in enumerate(cols) if c["property"] == args.property)
    col = cols[ci]
    n = args.context
    rsel = rows[max(0, ri - n):ri + n + 1]
    csel = cols[max(0, ci - n):ci + n + 1]
    S = args.scale
    x0, x1 = csel[0]["x0"] - 6, csel[-1]["x1"] + 6
    y0, y1 = rsel[0]["y0"], rsel[-1]["y1"]
    hy0, hy1 = grid["header_band"]
    lab = None
    if grid["label_x"]:
        lx0, lx1 = grid["label_x"][0] - 10, grid["label_x"][1] + 10

    def crop(xa, ya, xb, yb):
        c = img.crop((xa, ya, xb, yb))
        return c.resize((round((xb - xa) * S), round((yb - ya) * S)), Image.LANCZOS).convert("RGB")

    head = crop(x0, hy0, x1, hy1)
    body = crop(x0, y0, x1, y1)
    if grid["label_x"]:
        lab = crop(lx0, y0, lx1, y1)
    hl = Image.new("RGB", body.size, (255, 255, 255))
    hd = ImageDraw.Draw(hl)
    ry = ((rows[ri]["y0"] - y0) * S, (rows[ri]["y1"] - y0) * S)
    cx = ((col["x0"] - x0) * S, (col["x1"] - x0) * S)
    hd.rectangle([0, ry[0], body.width, ry[1]], fill=(255, 235, 150))
    hd.rectangle([cx[0], 0, cx[1], body.height], fill=(190, 225, 255))
    hd.rectangle([cx[0], ry[0], cx[1], ry[1]], fill=(255, 190, 120))
    body = Image.fromarray((np.asarray(body, dtype=np.float64) * np.asarray(hl) / 255)
                           .astype(np.uint8))
    hh = Image.new("RGB", head.size, (255, 255, 255))
    ImageDraw.Draw(hh).rectangle([cx[0], 0, cx[1], head.height], fill=(190, 225, 255))
    head = Image.fromarray((np.asarray(head, dtype=np.float64) * np.asarray(hh) / 255)
                           .astype(np.uint8))
    ml = 90 + (lab.width + 10 if lab else 0)
    title = _ascii(f"{grid['chart']} p.{grid['printed_page']} (PDF {grid['pdf_page']}): space "
                   f"{args.space}, {col['label']} ({args.property})")
    tw = int(ImageDraw.Draw(Image.new("RGB", (1, 1))).textlength(title, font=font(22))) + 12
    out = Image.new("RGB", (max(ml + body.width, tw), 40 + head.height + body.height), "white")
    d = ImageDraw.Draw(out)
    d.text((6, 6), title, fill="black", font=font(22))
    out.paste(head, (ml, 40))
    out.paste(body, (ml, 40 + head.height))
    if lab:
        out.paste(lab, (90, 40 + head.height))
    for r in rsel:
        cy = 40 + head.height + (r["y_center"] - y0) * S
        d.text((80, cy), str(r["space"]), fill=(180, 0, 0), font=font(26), anchor="rm")
    dest = Path(args.out) if args.out else (
        OUT / "crops" / f"{grid['chart']}-p{grid['pdf_page']:03d}-{args.space}-{args.property}.png")
    dest.parent.mkdir(parents=True, exist_ok=True)
    out.save(dest)
    flags = [f for f in grid["flagged_cells"]
             if f["space"] == args.space and f["property"] == args.property]
    print(dest)
    if flags:
        print("flags:", flags)


# --------------------------------------------------------------------------
# Automatic cell classification (pure reading of copy 2's page images)
# --------------------------------------------------------------------------
#
# Every cell is cut from the deskewed page by its grid box; the ink components
# whose centre lies in the box (minus isolated specks) form the glyph. A glyph is
# classified by shape: a dash is short and wide; a "0" is wide (and usually has a
# closed counter), a "1" narrow (the two widths are far apart: the bold "1" is
# still much narrower than any "0"). As a second, independent check each glyph is
# matched by normalised correlation against 1/0/dash templates averaged from the
# geometrically unambiguous cells of the same chart group; geometry and template
# must agree and the match must be good, otherwise the cell is "?". Nothing but
# the page image is used.

WIN = 72  # template window (px, 600 ppi)
LOW_CONF = 0.5
GROUPS = ("general", "special")
SPECK_AREA = 60


def _group(chart: str) -> str:
    return "general" if chart == "general" else "special"


def _ncc(a: np.ndarray, b: np.ndarray) -> float:
    a = a - a.mean()
    b = b - b.mean()
    d = math.sqrt(float((a * a).sum() * (b * b).sum()))
    return float((a * b).sum() / d) if d else 0.0


def extract_cells() -> list[dict]:
    from scipy import ndimage

    cells = []
    for gpath in sorted((OUT / "grid").glob("*.json")):
        g = json.loads(gpath.read_text())
        key = gpath.stem
        m = np.asarray(Image.open(OUT / g["image"]).convert("L")) < 128
        lab, n = ndimage.label(m)
        objs = ndimage.find_objects(lab)
        areas = np.asarray(ndimage.sum(m, lab, np.arange(1, n + 1)))
        H, W = m.shape
        eye = {(f["space"], f["property"]): f["note"] for f in g["flagged_cells"]
               if f.get("source") == "eye"}
        for col in g["columns"]:
            for row in g["rows"]:
                x0, x1, y0, y1 = col["x0"], col["x1"], row["y0"], row["y1"]
                cell = {"key": key, "chart": g["chart"], "pdf_page": g["pdf_page"],
                        "half": g["half"], "space": row["space"], "property": col["property"],
                        "col_number": col["index"] + 1, "box": [x0, y0, x1, y1],
                        "eye_damaged": eye.get((row["space"], col["property"]))}
                ids = [int(i) for i in np.unique(lab[y0:y1, x0:x1]) if i]
                comps = []
                for i in ids:
                    o = objs[i - 1]
                    cy, cx = (o[0].start + o[0].stop) / 2, (o[1].start + o[1].stop) / 2
                    if x0 <= cx < x1 and y0 <= cy < y1:
                        comps.append(i)
                # ink of neighbouring glyphs reaching into the box (should not happen)
                cell["foreign_ink"] = int(sum(areas[i - 1] for i in ids if i not in comps))
                specks = [i for i in comps if areas[i - 1] < SPECK_AREA and not (
                    objs[i - 1][1].stop - objs[i - 1][1].start >= 25)]
                main = [i for i in comps if i not in specks]
                cell["specks"] = int(sum(areas[i - 1] for i in specks))
                cell["n_parts"] = len(main)
                if not main:
                    cell.update(area=0, h=0, w=0)
                    cells.append(cell)
                    continue
                ya = min(objs[i - 1][0].start for i in main)
                yb = max(objs[i - 1][0].stop for i in main)
                xa = min(objs[i - 1][1].start for i in main)
                xb = max(objs[i - 1][1].stop for i in main)
                sel = np.isin(lab[ya:yb, xa:xb], main)
                filled = ndimage.binary_fill_holes(sel)
                hole = int(filled.sum() - sel.sum())
                area = int(sel.sum())
                cy, cx = (ya + yb) // 2, (xa + xb) // 2
                py0, px0 = cy - WIN // 2, cx - WIN // 2
                win = np.zeros((WIN, WIN), dtype=np.float64)
                sy0, sx0 = max(0, py0), max(0, px0)
                sy1, sx1 = min(H, py0 + WIN), min(W, px0 + WIN)
                win[sy0 - py0:sy1 - py0, sx0 - px0:sx1 - px0] = np.isin(
                    lab[sy0:sy1, sx0:sx1], main)
                cell.update(area=area, h=yb - ya, w=xb - xa, hole=hole, patch=win,
                            stroke=round(area / max(1, yb - ya), 2),
                            glyph_box=[int(xa), int(ya), int(xb), int(yb)])
                cells.append(cell)
    return cells


# Glyph widths (px at 600 ppi) measured over all cells. General chart: "1" 17-28
# (bold "1"s reach 28), "0" 28-36 with a closed counter, broken "0"s 29-35 without
# one. Special charts (larger type): "1" 22-28, "0" 31-37.
WIDTHS = {"general": {"one_max": 28, "one_sure": 26, "zero_min": 29},
          "special": {"one_max": 29, "one_sure": 28, "zero_min": 30}}


def _geom(c: dict) -> tuple[str | None, float]:
    """Shape class and how clearly it is so (0..1)."""
    h, w = c["h"], c["w"]
    t = WIDTHS[_group(c["chart"])]
    if h <= 12:
        if 25 <= w <= 70 and h >= 3:
            return "-", 1.0 if 28 <= w <= 45 else 0.5
        return None, 0.0
    if not 34 <= h <= 62:
        return None, 0.0
    if c["hole"] > 50:  # closed counter: a "0" (a "1" never has one)
        if w >= t["zero_min"] - 2 and w <= 40:
            return "0", 1.0 if w >= t["zero_min"] else 0.7
        return None, 0.0
    if w <= t["one_max"]:
        if w < 16:
            return "1", 0.3  # fragment
        return "1", 1.0 if w <= t["one_sure"] else 0.6
    if t["zero_min"] <= w <= 40:
        return "0", 0.7  # open (broken) counter
    return None, 0.0


def classify_cells(cells: list[dict]) -> dict:
    templates: dict[str, dict[str, np.ndarray]] = {}
    for grp in GROUPS:
        templates[grp] = {}
        for k in ("1", "0", "-"):
            ps = [c["patch"] for c in cells if c.get("patch") is not None and
                  _group(c["chart"]) == grp and c["n_parts"] == 1 and _geom(c) == (k, 1.0)
                  and (k != "0" or c["hole"] > 200) and not c["eye_damaged"]]
            templates[grp][k] = np.mean(ps, axis=0)
    for c in cells:
        if c["area"] == 0:
            c.update(mark="", confidence=1.0 if not c["specks"] else 0.9, runner_up="",
                     reason="speck" if c["specks"] else "")
            continue
        t = templates[_group(c["chart"])]
        scores = {k: max(_ncc(np.roll(np.roll(c["patch"], dy, 0), dx, 1), tm)
                         for dy in (-2, 0, 2) for dx in (-2, 0, 2)) for k, tm in t.items()}
        ranked = sorted(scores.items(), key=lambda kv: -kv[1])
        (best, sb), (second, ss) = ranked[0], ranked[1]
        g, gconf = _geom(c)
        c.update(scores={k: round(v, 3) for k, v in scores.items()}, fit=round(sb, 3),
                 geom=g)
        tconf = max(0.0, min(1.0, (sb - 0.55) / 0.3)) * max(0.0, min(1.0, (sb - ss) / 0.3))
        conf = round(min(gconf, tconf), 3)
        if c["eye_damaged"]:
            c.update(mark="?", confidence=0.0, runner_up=g or best,
                     reason=f"damaged (eye): {c['eye_damaged']}")
        elif g is None:
            c.update(mark="?", confidence=0.0, runner_up=best,
                     reason=f"shape fits no mark (h={c['h']}, w={c['w']}, hole={c['hole']})")
        elif g != best:
            c.update(mark="?", confidence=0.0, runner_up=g,
                     reason=f"shape says {g}, template says {best}")
        elif sb < 0.6:
            c.update(mark="?", confidence=conf, runner_up=best, reason=f"poor match ({sb:.2f})")
        else:
            notes = []
            if c["n_parts"] > 1:
                notes.append(f"{c['n_parts']} pieces (broken glyph)")
            if g == "0" and c["hole"] <= 50:
                notes.append("open counter")
            if (g == "1" and c["w"] >= 23) or (g == "0" and c["w"] >= 33):
                notes.append("bold")
            c.update(mark=best, confidence=conf, runner_up=second, reason="; ".join(notes))
    return templates


def contact_sheets(cells: list[dict], dest: Path) -> list[Path]:
    dest.mkdir(parents=True, exist_ok=True)
    for f in dest.glob("*.png"):
        f.unlink()
    imgs: dict[str, Image.Image] = {}
    out = []
    Z = 0.5
    TW, TH, PER, NC = 60, 64, 20 * 25, 25
    groups = {
        "1": lambda c: c["mark"] == "1", "0": lambda c: c["mark"] == "0",
        "dash": lambda c: c["mark"] == "-",
        "blank-with-ink": lambda c: c["mark"] == "" and c["specks"] > 0,
        "unknown": lambda c: c["mark"] == "?",
    }
    for grp in GROUPS:
        for name, pred in groups.items():
            sel = [c for c in cells if _group(c["chart"]) == grp and pred(c)]
            sel.sort(key=lambda c: (c["confidence"], c.get("fit", 0), c["key"], c["space"],
                                    c["col_number"]))
            for pg in range(0, len(sel), PER):
                chunk = sel[pg:pg + PER]
                nrow = math.ceil(len(chunk) / NC)
                sheet = Image.new("RGB", (NC * TW, nrow * TH + 24), "white")
                d = ImageDraw.Draw(sheet)
                d.text((4, 4), f"{grp} / predicted {name} / {pg + 1}-{pg + len(chunk)} of "
                               f"{len(sel)} (lowest confidence first)", fill="black",
                       font=font(16))
                for i, c in enumerate(chunk):
                    if c["key"] not in imgs:
                        imgs[c["key"]] = Image.open(
                            OUT / "deskewed" / f"{c['key']}.png").convert("L")
                    x0, y0, x1, y1 = c["box"]
                    cx, cy = (x0 + x1) // 2, (y0 + y1) // 2  # fixed window on the cell centre
                    tile = imgs[c["key"]].crop((cx - 50, cy - 38, cx + 50, cy + 38))
                    tile = tile.resize((round(tile.width * Z), round(tile.height * Z)),
                                       Image.LANCZOS)
                    tx, ty = (i % NC) * TW, 24 + (i // NC) * TH
                    sheet.paste(tile, (tx + 8, ty + 2))
                    d.text((tx + 2, ty + TH - 14), f"{c['pdf_page']}:{c['space']}:{c['col_number']}",
                           fill=(160, 0, 0), font=font(10))
                p = dest / f"{grp}-{name}-{pg // PER + 1:02d}.png"
                sheet.save(p, optimize=True)
                out.append(p)
    return out


def cmd_classify(args: argparse.Namespace) -> None:
    dest = OUT / "transcriptions" / "cv"
    dest.mkdir(parents=True, exist_ok=True)
    cells = extract_cells()
    classify_cells(cells)
    by_key: dict[str, list[dict]] = {}
    for c in cells:
        by_key.setdefault(c["key"], []).append(c)
    low, summary = [], []
    for key, cs in by_key.items():
        g = json.loads((OUT / "grid" / f"{key}.json").read_text())
        props = [col["property"] for col in g["columns"]]
        lookup = {(c["space"], c["property"]): c for c in cs}
        lines = ["space," + ",".join(props)]
        conf = {"chart": g["chart"], "pdf_page": g["pdf_page"], "half": g["half"],
                "printed_page": g["printed_page"], "low_confidence_threshold": LOW_CONF,
                "cells": {}}
        for row in g["rows"]:
            vals = []
            for pid in props:
                c = lookup[(row["space"], pid)]
                vals.append(c["mark"])
                conf["cells"].setdefault(str(row["space"]), {})[pid] = {
                    "mark": c["mark"], "confidence": c["confidence"],
                    "runner_up": c["runner_up"], "reason": c["reason"],
                    **({"scores": c["scores"], "h": c["h"], "w": c["w"], "hole": c["hole"]}
                       if "scores" in c else {})}
                if c["confidence"] < LOW_CONF or c["mark"] == "?":
                    low.append([g["chart"], g["pdf_page"], g["printed_page"], row["space"], pid,
                                c["mark"], c["confidence"], c["runner_up"], c["reason"]])
            lines.append(f"{row['space']}," + ",".join(vals))
        (dest / f"{key}.csv").write_text("\n".join(lines) + "\n")
        (dest / f"{key}.confidence.json").write_text(json.dumps(conf, indent=1,
                                                                ensure_ascii=False))
        cnt = {k: sum(1 for c in cs if c["mark"] == k) for k in ("1", "0", "-", "", "?")}
        nlow = sum(1 for c in cs if c["confidence"] < LOW_CONF and c["mark"] != "?")
        summary.append(f"{key}: 1={cnt['1']} 0={cnt['0']} -={cnt['-']} blank={cnt['']} "
                       f"?={cnt['?']} low_conf(non-?)={nlow}")
    with open(dest / "low_confidence.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["chart", "pdf_page", "printed_page", "space", "property", "mark",
                    "confidence", "runner_up", "reason"])
        w.writerows(low)
    sheets = contact_sheets(cells, dest / "contact")
    (dest / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    print(f"{len(low)} low-confidence or '?' cells; {len(sheets)} contact sheets in "
          f"{dest / 'contact'}")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--pdf", type=Path, default=DEFAULT_PDF,
                    help="the PDF of the second edition (default: %(default)s)")
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("prepare", help="build deskewed pages, grids, overlays and strips")
    p.add_argument("--rows-per-strip", type=int, default=12)
    p.set_defaults(func=cmd_prepare)
    c = sub.add_parser("crop", help="crop one cell with context, highlighted")
    c.add_argument("chart")
    c.add_argument("space", type=int)
    c.add_argument("property")
    c.add_argument("--context", type=int, default=2)
    c.add_argument("--pdf-page", type=int, default=None)
    c.add_argument("--scale", type=float, default=1.0)
    c.add_argument("--out", default=None)
    c.set_defaults(func=cmd_crop)
    k = sub.add_parser("classify", help="classify every cell (1/0/-/blank/?)")
    k.set_defaults(func=cmd_classify)
    args = ap.parse_args()
    global PDF, PDF_REL
    PDF = args.pdf.resolve()
    if args.cmd == "prepare" and not PDF.is_file():
        sys.exit(f"PDF not found: {PDF} (give its path with --pdf)")
    PDF_REL = PDF.relative_to(ROOT).as_posix() if PDF.is_relative_to(ROOT) else str(PDF)
    args.func(args)


if __name__ == "__main__":
    main()
