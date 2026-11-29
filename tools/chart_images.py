# /// script
# requires-python = ">=3.11"
# dependencies = ["pillow>=10.1", "numpy>=1.26", "scipy>=1.11"]
# ///
"""Image preparation for the reference charts of Steen & Seebach,
*Counterexamples in Topology* (1970), PDF pages 88-96.

Produces, under ``work/steen-seebach/charts/``:

* ``source/pdf-NNN.png``        lossless 1-bit page image (``pdfimages``)
* ``deskewed/<key>.png``        one deskewed page-half per chart page
* ``grid/<key>.json``           fitted cell grid (row/column extents, flags)
* ``overlay/<key>.png``         deskewed half with the grid drawn on (checking)
* ``strips/<key>-sNN[-cX].png`` strips for vision transcription
* ``strips/index.json``         index of all strips

where ``<key>`` is ``<chart>-pNNN-<L|R>`` and NNN is the *PDF* page number.

Usage::

    uv run tools/chart_images.py prepare
    uv run tools/chart_images.py crop general 23 t2 --context 2
    uv run tools/chart_images.py crop separation 24 t3 --pdf-page 88
    uv run tools/chart_images.py classify     # automatic cell transcription (needs prepare)

Requires ``pdfimages`` (poppler) on PATH.
"""

from __future__ import annotations

import argparse
import json
import math
import shutil
import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
PDF = ROOT / "references" / "counterexamples-in-topology.pdf"
OUT = ROOT / "work" / "steen-seebach" / "charts"

# --------------------------------------------------------------------------
# Static description of the charts (verified by eye against the scans).
# --------------------------------------------------------------------------

GENERAL_LEFT = [
    ("t0", "T0"), ("t1", "T1"), ("t2", "T2"), ("t2-half", "T2½"), ("t3", "T3"),
    ("t3-half", "T3½"), ("t4", "T4"), ("t5", "T5"), ("urysohn", "Urysohn"),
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
    ("fully-t4", "Fully T4"), ("connected", "Connected"), ("path-connected", "Path Connected"),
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
    ("cardinality-c", "Card = c"), ("cardinality-at-most-2-to-c", "Card Not Exc. 2^c"),
    ("strongly-connected", "Strongly Connected"),
]
SEPARATION = [
    ("t0", "T0"), ("t1", "T1"), ("t2", "T2"), ("t2-half", "T2½"), ("t3", "T3"),
    ("t3-half", "T3½"), ("t4", "T4"), ("t5", "T5"), ("semiregular", "Semiregular"),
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
    ("fully-t4", "Fully T4"), ("metrizable", "Metrizable"),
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
    ("t0", "T0"), ("t1", "T1"), ("t2", "T2"), ("urysohn", "Urysohn"), ("regular", "Regular"),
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
class Half:
    chart: str
    pdf_page: int
    half: str  # "L" or "R"
    printed_page: int
    rows: list[int]
    columns: list[tuple[str, str]]
    has_labels: bool  # printed row labels (example numbers) at the left
    anchor: str  # "first": leftmost data column is reliable; "last": rightmost
    absent: list[str] = field(default_factory=list)  # columns not in the scan at all
    notes: list[str] = field(default_factory=list)

    @property
    def key(self) -> str:
        return f"{self.chart}-p{self.pdf_page:03d}-{self.half}"


# Extra source pixels each half extends past the split line (see analyse()).
GUTTER_MARGIN = 80

# x position (in the 1-bit pdfimages original, 2129 px wide) of the gutter.
SPLIT_X = {88: 1020, 89: 1020, 90: 1023, 91: 1036, 92: 1080, 93: 1043, 94: 1051, 95: 1118, 96: 979}

GENERAL_NOTE = (
    "General Reference Chart: the spread is split by columns; the right page has no "
    "row labels, its rows are the same spaces as the left page of the same spread."
)

HALVES: list[Half] = [
    Half("separation", 88, "R", 163,
         _rows("4 8 13 17 18 21 24 28 43 52 53 54 55 57 60 63 66 75 78 79 80 81 82 84 86 88 "
               "90 91 92 93 94 100 101 103 105 126"), SEPARATION, True, "first"),
    Half("compactness", 89, "L", 164,
         _rows("2 3 6 9 10 14 15 19 20 21 22 25 26 28 30 31 36 42 43 47 48 50 51 52 57 58 60 63 65"),
         COMPACTNESS, True, "first"),
    Half("compactness", 89, "R", 165,
         _rows("66 68 70 71 75 76 77 78 79 82 87 89 97 98 99 100 101 102 103 105 106 107 109 111 "
               "112 113 132 136 139 140 141"), COMPACTNESS, True, "first"),
    Half("paracompactness", 90, "L", 166,
         _rows("28 42 51 54 62 64 78 82 84 85 89 96 103 143"), PARACOMPACTNESS, True, "first"),
    Half("connectedness", 90, "R", 167,
         _rows("3 9 14 17 18 19 28 35 46 48 52 53 55 56 57 60 61 66 75 101 116 118 119 120 121 "
               "126 128 132"), CONNECTEDNESS, True, "first"),
    Half("disconnectedness", 91, "L", 168,
         _rows("6 8 23 26 27 29 30 35 42 51 57 58 60 65 66 70 72 79 80 90 91 95 96 99 102 111 "
               "127 129 136 139"), DISCONNECTEDNESS, True, "first"),
    Half("metrizability", 91, "R", 169,
         _rows("23 24 28 30 31 35 43 45 51 58 59 65 70 71 75 83 85 102 103 104 107 108 111 132 "
               "136 139 140 141"), METRIZABILITY, True, "first"),
]
for _pdf, _lo, _hi in ((92, 1, 22), (93, 23, 58), (94, 59, 94), (95, 95, 130), (96, 131, 143)):
    _pp = 2 * _pdf - 14
    HALVES.append(Half("general", _pdf, "L", _pp, list(range(_lo, _hi + 1)), GENERAL_LEFT,
                       _pdf != 96, "first", notes=[GENERAL_NOTE]))
    HALVES.append(Half("general", _pdf, "R", _pp + 1, list(range(_lo, _hi + 1)), GENERAL_RIGHT,
                       False, "last", absent=["metacompact"] if _pdf == 96 else [],
                       notes=[GENERAL_NOTE]))
HALVES[-4].notes.append(
    "PDF 94 right page: the Metacompact column (and its header) is lost in the binding "
    "fold for spaces 59-77 (cells '?'); for 78-94 it is visible one step left of the "
    "smeared 'Count. Paracompact' column, partly blotted. Count. Metacompact is legible.")
HALVES[-2].notes.append(
    "PDF 96 left page: the printed row labels are cut off in the scan; rows assigned "
    "from the lattice (13 slots, first and last slots inked).")
HALVES[-1].notes.append(
    "PDF 96 right page: the Metacompact column is not in the scan at all (the page "
    "starts with a clipped 'Count. Paracompact' header). Metacompact has no x-extent.")

# Hand-set x centres (deskewed coordinates) for columns that sit in the gutter
# shadow and cannot be detected; verified by eye against the overlays.
COLUMN_OVERRIDES: dict[str, dict[str, float]] = {
    "general-p094-R": {"metacompact": 104},
    "general-p092-L": {"countable-chain-condition": 1042, "paracompact": 1060},
    "general-p093-L": {"countable-chain-condition": 993, "paracompact": 1014},
    "general-p094-L": {"countable-chain-condition": 1003, "paracompact": 1022},
    "general-p095-L": {"countable-chain-condition": 1086, "paracompact": 1103},
}

# Legibility of the gutter columns as judged by eye (zoomed views of the deskewed
# halves). The automatic per-cell flags are only a shadow/ink heuristic; these are
# the authoritative column-level notes. Unlisted columns are cleanly legible.
COLUMN_EYE_STATUS: dict[str, dict[str, str]] = {
    "general-p092-L": {
        "countable-chain-condition": "legible (compressed towards the gutter)",
        "paracompact": "damaged: at the gutter-shadow edge; mostly legible, rows 2-3 are blobs"},
    "general-p092-R": {"metacompact": "legible, just right of the black gutter shadow"},
    "general-p093-L": {
        "countable-chain-condition": "legible",
        "paracompact": "damaged: at the edge of the black gutter shadow (column slants "
                       "towards the gutter lower down); most glyphs legible"},
    "general-p093-R": {
        "metacompact": "obscured: entirely inside the black gutter shadow (header too)",
        "countably-paracompact": "damaged: glyphs bold/smeared by the shadow but readable"},
    "general-p094-L": {
        "countable-chain-condition": "legible (column of mostly '1')",
        "paracompact": "obscured: smeared black blobs, header lost"},
    "general-p094-R": {
        "metacompact": "obscured for spaces 59-77 (lost in the binding fold, header too); "
                       "damaged but partly legible for 78-94",
        "countably-paracompact": "obscured: mostly black blobs; a few rows show a readable 1/0",
        "countably-metacompact": "legible"},
    "general-p095-L": {
        "countable-chain-condition": "legible",
        "paracompact": "obscured: glyphs cut in half by the gutter shadow edge"},
    "general-p095-R": {
        "metacompact": "damaged: immediately right of the black gutter shadow; legible in "
                       "the widened crop (spaces 113-130 were cut off before the margin fix)"},
    "general-p096-R": {"metacompact": "absent: not in the scan (page starts at Count. Paracompact)"},
}

# Row-range refinements of COLUMN_EYE_STATUS: (first space, last space, status).
CELL_EYE_STATUS: dict[str, dict[str, list[tuple[int, int, str]]]] = {
    "general-p094-R": {"metacompact": [
        (59, 77, "obscured: lost in the binding fold"),
        (78, 94, "damaged: visible beside the fold, some cells blotted")]},
}

# --------------------------------------------------------------------------
# Image helpers
# --------------------------------------------------------------------------


def ink(img: Image.Image) -> np.ndarray:
    """Boolean ink mask (True = black)."""
    return np.asarray(img.convert("L")) < 128


def extract_pages(dest: Path) -> dict[int, Path]:
    dest.mkdir(parents=True, exist_ok=True)
    pages = sorted({h.pdf_page for h in HALVES})
    out = {p: dest / f"pdf-{p:03d}.png" for p in pages}
    if all(p.exists() for p in out.values()):
        return out
    if shutil.which("pdfimages") is None:
        sys.exit("pdfimages (poppler) is required: brew install poppler")
    if not PDF.exists():
        sys.exit(f"missing {PDF}")
    with tempfile.TemporaryDirectory() as td:
        for p in pages:
            subprocess.run(["pdfimages", "-f", str(p), "-l", str(p), "-png", str(PDF),
                            f"{td}/x{p}"], check=True)
            got = sorted(Path(td).glob(f"x{p}-*.png"))
            if len(got) != 1:
                sys.exit(f"expected one image on PDF page {p}, got {len(got)}")
            shutil.move(got[0], out[p])
    return out


def _sharpness(inv: Image.Image, angle: float) -> float:
    r = np.asarray(inv.rotate(angle, resample=Image.BILINEAR, fillcolor=0), dtype=np.float64)
    p = r.sum(1)
    return float(((p[1:] - p[:-1]) ** 2).sum())


def find_skew(img: Image.Image) -> float:
    """Angle (degrees, PIL convention) maximising horizontal projection sharpness."""
    inv = Image.eval(img.convert("L"), lambda v: 255 - v)
    small = inv.resize((inv.width // 2, inv.height // 2), Image.BOX)
    coarse = max((_sharpness(small, a / 10), a / 10) for a in range(-60, 61))[1]
    fine = max((_sharpness(inv, coarse + d / 100), coarse + d / 100) for d in range(-12, 13))[1]
    return round(fine, 2)


def rotate(img: Image.Image, angle: float) -> Image.Image:
    inv = Image.eval(img.convert("L"), lambda v: 255 - v)
    r = inv.rotate(angle, resample=Image.BICUBIC, fillcolor=0)
    return Image.eval(r, lambda v: 255 - v)


def find_rules(mask: np.ndarray) -> list[int]:
    """y positions of long horizontal rules (runs > 30% of width, gaps <= 3px)."""
    H, W = mask.shape
    # OR together 5 adjacent rows so that slightly tilted/curved rules still count
    thick = mask.copy()
    for k in (1, 2):
        thick[k:] |= mask[:-k]
        thick[:-k] |= mask[k:]
    ys = []
    for y in np.where(mask.mean(1) > 0.2)[0]:
        row = thick[y]
        best = cur = gap = 0
        for v in row:
            if v:
                cur += 1 + gap if cur else 1
                gap = 0
            elif cur:
                gap += 1
                if gap > 3:
                    best, cur, gap = max(best, cur), 0, 0
        if max(best, cur) > 0.3 * W:
            ys.append(int(y))
    groups: list[list[int]] = []
    for y in ys:
        if groups and y - groups[-1][-1] <= 3:
            groups[-1].append(y)
        else:
            groups.append([y])
    return [round(sum(g) / len(g)) for g in groups]


def cell_x(col: dict, row: dict) -> tuple[int, int, float]:
    """x0, x1, x_centre of a cell (gutter-side columns may vary row by row)."""
    xb = col.get("x_by_row")
    if xb and str(row["space"]) in xb:
        a, b, c = xb[str(row["space"])]
        return a, b, c
    return col["x0"], col["x1"], col["x_center"]


def refine_gutter_columns(m: np.ndarray, rows: list[dict], columns: list[dict], h: "Half",
                          pitch: float, n: int = 4) -> None:
    """Near the binding the columns are not vertical: the page curves away and the
    gutter-side columns drift sideways by up to ~20 px from top to bottom (worst on
    PDF 94 left). For the n columns nearest the gutter, walk each row from a reliable
    column towards the gutter snapping to glyph-sized ink runs, fit a line x(y) per
    column to the detections, and store per-row cell extents in "x_by_row"."""
    pres = [c for c in columns if c["present"]]
    if h.half == "L":
        anchor, targets, sign = pres[-n - 1], pres[-n:], 1
    else:
        anchor, targets, sign = pres[n], list(reversed(pres[:n])), -1
    det: dict[str, list[tuple[float, float]]] = {c["property"]: [] for c in targets}
    for r in rows:
        band = m[r["y0"] + 3:r["y1"] - 3]
        cents = [((a + b) / 2, b - a + 1) for a, b in bands(band.sum(0), 0, 1)]
        cents = [c for c in cents if c[1] <= 16]  # glyphs; wide runs are shadow
        pos, step = anchor["x_center"], pitch
        near = [c[0] for c in cents if abs(c[0] - pos) < 0.4 * pitch]
        if near:
            pos = min(near, key=lambda x: abs(x - anchor["x_center"]))
        for col in targets:
            pred = pos + sign * step
            cand = [c[0] for c in cents
                    if abs(c[0] - pred) < 0.45 * step and sign * (c[0] - pos) > 0.5 * step]
            if cand:
                x = min(cand, key=lambda v: abs(v - pred))
                det[col["property"]].append((r["y_center"], x))
                step = min(max(abs(x - pos), 0.6 * pitch), 1.1 * pitch)
                pos = x
            else:
                pos = pred
    lines = {}
    for col in targets:
        pts = det[col["property"]]
        if len(pts) >= 8:  # fewer detections (mostly-blank or shadowed column): keep x
            ys = np.array([p[0] for p in pts])
            xs = np.array([p[1] for p in pts])
            keep = np.ones(len(pts), dtype=bool)
            for _ in range(3):
                b, a = np.polyfit(ys[keep], xs[keep], 1)
                res = xs - (a + b * ys)
                keep = np.abs(res) <= 3
                if keep.sum() < 5:
                    keep = np.abs(res) <= np.sort(np.abs(res))[4]
            rms = float(np.sqrt(np.mean(res[keep] ** 2)))
            if keep.sum() < 8:  # detections disagree: keep the column vertical
                continue
            lines[col["property"]] = (float(a), float(b))
            col["x_line"] = {"x_at_y0": round(float(a), 2), "dx_dy": round(float(b), 5),
                             "points": int(keep.sum()), "rms": round(rms, 2)}
    if not lines:
        return
    order = pres  # left to right

    def xc_at(col, y):
        if col["property"] in lines:
            a, b = lines[col["property"]]
            return a + b * y
        return col["x_center"]

    affected = {c["property"] for c in targets} | {anchor["property"]}
    for col in order:
        if col["property"] not in affected:
            continue
        j = order.index(col)
        xb = {}
        for r in rows:
            y = r["y_center"]
            xc = xc_at(col, y)
            left = (xc_at(order[j - 1], y) + xc) / 2 if j > 0 else xc - (xc_at(order[1], y) - xc) / 2
            right = ((xc_at(order[j + 1], y) + xc) / 2 if j + 1 < len(order)
                     else xc + (xc - xc_at(order[j - 1], y)) / 2)
            xb[str(r["space"])] = [int(round(left)), int(round(right)), round(xc, 1)]
        col["x_by_row"] = xb
        mid = xb[str(rows[len(rows) // 2]["space"])]
        col["x0"], col["x1"], col["x_center"] = mid


def track_columns(centers: list[float], pitch0: float, n: int, anchor: str,
                  overrides: dict) -> tuple[list[float], list[bool]]:
    """Walk n columns from the anchor side, snapping to detected glyph columns."""
    cs = sorted(centers) if anchor == "first" else sorted(centers, reverse=True)
    sign = 1 if anchor == "first" else -1
    pos = [cs[0]]
    det = [True]
    for j in range(1, n):
        if len(pos) >= 3:
            step = (pos[-1] - pos[-3]) / 2
        else:
            step = sign * pitch0
        pred = pos[-1] + step
        near = min(cs, key=lambda c: abs(c - pred))
        if abs(near - pred) < 0.3 * abs(step) and sign * (near - pos[-1]) > 0:
            pos.append(near)
            det.append(True)
        else:
            pos.append(pred)
            det.append(False)
    if anchor == "last":
        pos.reverse()
        det.reverse()
    # explicit per-page positions (index -> x) for columns hidden in the gutter
    for j, x in overrides.items():
        pos[j] = float(x)
        det[j] = False
    return pos, det


def peaks(prof: np.ndarray, half_window: int = 9) -> list[float]:
    """Centres of glyph columns: local maxima of the smoothed projection."""
    k = np.ones(7) / 7
    sm = np.convolve(prof, k, mode="same")
    nz = sm[sm > 0]
    if not len(nz):
        return []
    thr = 0.15 * np.percentile(nz, 90)
    out = []
    n = len(sm)
    for x in range(n):
        v = sm[x]
        if v <= thr:
            continue
        lo, hi = max(0, x - half_window), min(n, x + half_window + 1)
        win = sm[lo:hi]
        if v == win.max() and (not out or x - out[-1] > half_window):
            # centre of the plateau
            xe = x
            while xe + 1 < n and sm[xe + 1] == v:
                xe += 1
            out.append((x + xe) / 2)
    return [float(x) for x in out]


def strip_rules(mask: np.ndarray, maxrun: int = 40) -> np.ndarray:
    """Remove horizontal ink runs longer than maxrun (rules), keeping glyphs."""
    out = mask.copy()
    H, W = mask.shape
    for y in range(H):
        row = mask[y]
        if row.sum() < maxrun:
            continue
        d = np.diff(np.concatenate([[0], row.astype(np.int8), [0]]))
        starts, ends = np.where(d == 1)[0], np.where(d == -1)[0]
        for a, b in zip(starts, ends):
            if b - a > maxrun:
                out[y, a:b] = False
    return out


def longest_vertical_run(mask: np.ndarray) -> np.ndarray:
    """Per x column, the longest run of consecutive ink pixels."""
    H, W = mask.shape
    best = np.zeros(W, dtype=np.int32)
    cur = np.zeros(W, dtype=np.int32)
    for y in range(H):
        cur = np.where(mask[y], cur + 1, 0)
        np.maximum(best, cur, out=best)
    return best


def bands(prof: np.ndarray, thr: float = 0, mingap: int = 1) -> list[tuple[int, int]]:
    on = prof > thr
    out: list[tuple[int, int]] = []
    start = None
    for i, v in enumerate(on):
        if v and start is None:
            start = i
        elif not v and start is not None:
            out.append((start, i - 1))
            start = None
    if start is not None:
        out.append((start, len(on) - 1))
    merged: list[tuple[int, int]] = []
    for b in out:
        if merged and b[0] - merged[-1][1] <= mingap:
            merged[-1] = (merged[-1][0], b[1])
        else:
            merged.append(b)
    return merged


def fit_lattice(centers: list[float], pitch0: float, anchor: float, anchor_index: int,
                n: int) -> tuple[float, float, list[tuple[int, float]]]:
    """Fit c = origin + pitch*i to detected centers; returns origin, pitch, matched."""
    origin = anchor - anchor_index * pitch0
    pitch = pitch0
    matched: list[tuple[int, float]] = []
    for _ in range(6):
        matched = []
        for c in centers:
            i = round((c - origin) / pitch)
            if 0 <= i < n and abs(c - (origin + i * pitch)) < 0.3 * pitch:
                matched.append((i, c))
        if len(matched) < 2:
            break
        idx = np.array([m[0] for m in matched], dtype=float)
        cs = np.array([m[1] for m in matched])
        pitch, origin = np.polyfit(idx, cs, 1)
    return float(origin), float(pitch), matched


# --------------------------------------------------------------------------
# Analysis of one half page
# --------------------------------------------------------------------------


def analyse(h: Half, page: Image.Image) -> tuple[Image.Image, dict]:
    W, H = page.size
    sx = SPLIT_X[h.pdf_page]
    narrow = (0, 0, sx, H) if h.half == "L" else (sx, 0, W, H)
    angle = find_skew(page.crop(narrow).convert("L"))
    # The two halves are skewed differently, so a vertical split line cuts the
    # gutter-side column of one page near the top or bottom. Each half is therefore
    # cropped GUTTER_MARGIN px past the split and rotated about the centre of the
    # narrow crop: left halves keep their narrow-crop coordinates, right halves are
    # shifted right by GUTTER_MARGIN.
    M = GUTTER_MARGIN
    if h.half == "L":
        box = (0, 0, min(W, sx + M), H)
        centre = (sx / 2, H / 2)
    else:
        box = (sx - M, 0, W, H)
        centre = (M + (W - sx) / 2, H / 2)
    raw = page.crop(box).convert("L")
    inv = Image.eval(raw, lambda v: 255 - v)
    img = Image.eval(inv.rotate(angle, resample=Image.BICUBIC, fillcolor=0, center=centre),
                     lambda v: 255 - v)
    m = ink(img)
    Hh, Wh = m.shape
    rules = find_rules(m)
    if len(rules) != 3:
        raise SystemExit(f"{h.key}: expected 3 rules, found {rules}")
    r_top, r_sep, r_bot = rules
    d0, d1 = r_sep + 4, r_bot - 3
    data = m[d0:d1]

    # Gutter shadow: x columns that are mostly black within the data band.
    # Glyph strokes never run vertically for more than about one row height, so a
    # long vertical ink run (> 1.6 row pitches) or a mostly-black column is shadow.
    colfrac = data.mean(0)
    shadow = (colfrac > 0.75) | (longest_vertical_run(data) > 45)
    # widen by a few px
    sh = shadow.copy()
    for k in range(1, 4):
        sh[k:] |= shadow[:-k]
        sh[:-k] |= shadow[k:]
    shadow = sh

    # ---- columns -------------------------------------------------------
    cprof = data.sum(0).astype(float)
    cprof[shadow] = 0
    cc = peaks(cprof)
    if h.half == "R" and h.chart != "general":
        # the margin past the split holds only the other page's edge / gutter specks
        cc = [x for x in cc if x >= GUTTER_MARGIN - 10]
    ncol = len(h.columns)
    present_cols = [c for c in h.columns if c[0] not in h.absent]
    npres = len(present_cols)
    diffs = np.diff(cc)
    pitch0 = float(np.median([d for d in diffs if d > 20])) if len(diffs) else 30.0
    label_x = None
    if h.has_labels:
        # labels: leading bands before the first gap >= 1.2 pitch
        first = None
        for i in range(1, len(cc)):
            if cc[i] - cc[i - 1] >= 1.1 * pitch0:
                first = i
                break
        if first is None:
            raise SystemExit(f"{h.key}: could not find the label column {cc} {pitch0}")
        label_x = (int(cc[0] - 25), int(cc[first - 1] + 12))
        data_cc = cc[first:]
    else:
        data_cc = cc
    # Columns are tracked from the reliable side (away from the gutter): each column
    # is the detected glyph column nearest to the previous one plus the local pitch,
    # because the page curves into the binding and columns compress near the gutter.
    ov = {[c[0] for c in present_cols].index(pid): x
          for pid, x in COLUMN_OVERRIDES.get(h.key, {}).items()}
    xcent, xdet = track_columns(data_cc, pitch0, npres, h.anchor, ov)
    cmatched = [(j, x) for j, x in enumerate(xcent) if xdet[j]]
    if h.chart == "general":
        # fit the lattice away from the gutter (5 columns), where the page is flat
        cmatched = [(j, x) for j, x in cmatched
                    if (j < npres - 5 if h.half == "L" else j >= 5)]
    idx = np.array([j for j, _ in cmatched], dtype=float)
    cpitch, corigin = (float(v) for v in np.polyfit(idx, [x for _, x in cmatched], 1))
    cres = [c - (corigin + i * cpitch) for i, c in cmatched]

    # ---- rows ----------------------------------------------------------
    xs0 = int(max(0, min(xcent) - cpitch * 0.6))
    xs1 = int(min(Wh, max(xcent) + cpitch * 0.6))
    keep = ~shadow
    keep[:xs0] = False
    keep[xs1:] = False
    if h.chart == "general":  # stay clear of the gutter shadow when finding rows
        if h.half == "L":
            keep[int(xcent[-4]):] = False
        else:
            keep[:int(xcent[3])] = False
    rprof = strip_rules(data)[:, keep].sum(1).astype(float)
    rb = [b for b in bands(rprof, 0, 1) if 8 <= b[1] - b[0] <= 26]
    rc = [(b[0] + b[1]) / 2 + d0 for b in rb]
    nrow = len(h.rows)
    rdiffs = [d for d in np.diff(rc) if 20 < d < 40]
    rpitch0 = float(np.median(rdiffs))
    rorigin, rpitch, rmatched = fit_lattice(rc, rpitch0, rc[0], 0, nrow)
    rres = [c - (rorigin + i * rpitch) for i, c in rmatched]
    # sanity: the last detected row must be the last slot
    last_slot = round((rc[-1] - rorigin) / rpitch)
    problems = []
    if last_slot != nrow - 1:
        problems.append(f"last inked row falls in slot {last_slot}, expected {nrow - 1}")

    # ---- assemble grid --------------------------------------------------
    rows = []
    for i, s in enumerate(h.rows):
        yc = rorigin + i * rpitch
        y0, y1 = int(round(yc - rpitch / 2)), int(round(yc + rpitch / 2))
        cellsink = m[max(0, y0 + 3):y1 - 3, xs0:xs1] & keep[xs0:xs1][None, :]
        lab = None
        if label_x:
            lab = bool(m[max(0, y0 + 3):y1 - 3, label_x[0]:label_x[1] + 1].any())
        rows.append({"index": i, "space": s, "y0": y0, "y1": y1, "y_center": round(yc, 1),
                     "inked": bool(cellsink.sum() > 15), "printed_label_ink": lab})
    if label_x:
        nolab = [r["space"] for r in rows if not r["printed_label_ink"]]
        if nolab:
            problems.append(f"slots with no printed label ink: {nolab}")
    columns = []
    j = 0
    for k, (pid, label) in enumerate(h.columns):
        if pid in h.absent:
            columns.append({"index": k, "property": pid, "label": label, "x0": None,
                            "x1": None, "x_center": None, "present": False,
                            "status": "absent-from-scan"})
            continue
        xc = xcent[j]
        left = (xcent[j - 1] + xc) / 2 if j > 0 else xc - (xcent[1] - xc) / 2
        right = (xcent[j + 1] + xc) / 2 if j + 1 < npres else xc + (xc - xcent[j - 1]) / 2
        x0, x1 = int(round(left)), int(round(right))
        columns.append({"index": k, "property": pid, "label": label, "x0": x0, "x1": x1,
                        "x_center": round(xc, 1), "present": True,
                        "lattice_dev": round(xc - (corigin + j * cpitch), 1),
                        "x_source": "detected" if xdet[j] else (
                            "override" if pid in COLUMN_OVERRIDES.get(h.key, {}) else
                            "extrapolated"),
                        "status": "ok"})
        j += 1

    # ---- per-row positions of the gutter-side columns -------------------
    if h.chart == "general":
        refine_gutter_columns(m, rows, columns, h, cpitch)
    eye_rows = CELL_EYE_STATUS.get(h.key, {})
    for col in columns:
        if col["property"] in eye_rows:
            col["status_by_eye_rows"] = [{"from": a, "to": b, "status": st}
                                         for a, b, st in eye_rows[col["property"]]]

    # ---- damage flags ----------------------------------------------------
    flagged = []
    col_damage: dict[str, list[str]] = {}
    for col in columns:
        if not col["present"]:
            for r in rows:
                flagged.append({"space": r["space"], "property": col["property"],
                                "status": "absent-from-scan"})
            continue
        for r in rows:
            x0, x1, xc = cell_x(col, r)
            clip = max(0, -x0) + max(0, x1 - Wh)
            # the glyph sits in the central 60% of the cell
            gx0 = int(round(xc - cpitch * 0.3))
            gx1 = int(round(xc + cpitch * 0.3))
            sh_frac = float(shadow[max(0, gx0):min(Wh, gx1)].sum()) / max(1, gx1 - gx0)
            y0, y1 = r["y0"], r["y1"]
            gy0 = int(round(r["y_center"] - rpitch * 0.35))
            gy1 = int(round(r["y_center"] + rpitch * 0.35))
            cell = m[gy0:gy1, max(0, gx0):min(Wh, gx1)]
            inkf = float(cell.mean()) if cell.size else 0.0
            status = None
            if clip > 0.4 * cpitch:
                status = "clipped"
            elif sh_frac > 0.5 or inkf > 0.45:
                status = "obscured"
            elif sh_frac > 0.05 or inkf > 0.36:
                status = "damaged"
            if status:
                flagged.append({"space": r["space"], "property": col["property"],
                                "status": status, "shadow_overlap": round(sh_frac, 2),
                                "ink_fraction": round(inkf, 2)})
                col_damage.setdefault(col["property"], []).append(status)
    eye = COLUMN_EYE_STATUS.get(h.key, {})
    for col in columns:
        col["status_by_eye"] = eye.get(col["property"], "legible")
    for col in columns:
        st = col_damage.get(col["property"])
        if st:
            worst = max(st, key=["damaged", "obscured", "clipped"].index)
            col["status"] = f"{worst} in {len(st)}/{len(rows)} rows"

    grid = {
        "chart": h.chart,
        "pdf_page": h.pdf_page,
        "half": h.half,
        "printed_page": h.printed_page,
        "image": f"deskewed/{h.key}.png",
        "image_size": [Wh, Hh],
        "source": {
            "pdf": "references/counterexamples-in-topology.pdf",
            "page_image": f"source/pdf-{h.pdf_page:03d}.png",
            "crop_box": list(box),
            "rotation_deg": angle,
            "rotation_centre": [round(centre[0], 2), round(centre[1], 2)],
            "rotation_note": "PIL Image.rotate(angle, center=rotation_centre) of crop_box, "
                             "no expand; deskewed x = crop x after rotation",
        },
        "rules_y": {"top": r_top, "header_bottom": r_sep, "bottom": r_bot},
        "header_band": [r_top + 3, r_sep - 2],
        "data_band": [d0, d1],
        "label_x": list(label_x) if label_x else None,
        "row_lattice": {
            "origin": round(rorigin, 2), "pitch": round(rpitch, 3),
            "detected_rows": len(rc), "matched_rows": len(rmatched),
            "residual_rms": round(float(np.sqrt(np.mean(np.square(rres)))), 2),
            "residual_max": round(float(np.max(np.abs(rres))), 2),
        },
        "col_lattice": {
            "origin": round(corigin, 2), "pitch": round(cpitch, 3),
            "detected_cols": len(data_cc), "fitted_cols": len(cmatched),
            "note": ("uniform lattice fitted to detected columns; for the general chart the "
                     "5 columns nearest the gutter are excluded from the fit (the page curves "
                     "into the binding there, compressing them); column x-extents in "
                     "'columns' come from tracking, not from this lattice"),
            "residual_rms": round(float(np.sqrt(np.mean(np.square(cres)))), 2),
            "residual_max": round(float(np.max(np.abs(cres))), 2),
        },
        "rows": rows,
        "columns": columns,
        "flagged_cells": flagged,
        "flagged_cells_note": ("automatic heuristic: 'obscured' = glyph box >50% inside the "
                               "detected gutter shadow or >45% ink; 'damaged' = touches the "
                               "shadow or is unusually inky; see columns[].status_by_eye"),
        "problems": problems,
        "notes": h.notes,
    }
    return img, grid


# --------------------------------------------------------------------------
# Rendering
# --------------------------------------------------------------------------

SCALE = 2
ROW_TINT = (255, 246, 214)  # alternate rows
GROUP_LINE = (90, 140, 230)
COL_LINE = (200, 215, 240)


def font(size: int) -> ImageFont.FreeTypeFont:
    return ImageFont.load_default(size=size)


def tinted(gray: Image.Image, tint_mask: np.ndarray, tint: tuple[int, int, int]) -> Image.Image:
    """Multiply a grayscale image by a tint where tint_mask is True."""
    g = np.asarray(gray.convert("L"), dtype=np.float64) / 255.0
    rgb = np.stack([g * 255] * 3, axis=-1)
    t = np.array(tint, dtype=np.float64) / 255.0
    rgb[tint_mask] = rgb[tint_mask] * t
    return Image.fromarray(rgb.clip(0, 255).astype(np.uint8), "RGB")


def render_strip(img: Image.Image, grid: dict, row_idx: list[int], col_idx: list[int],
                 title: str) -> Image.Image:
    """Render a strip: header band + selected rows, columns col_idx (present columns)."""
    S = SCALE
    cols = [c for c in grid["columns"] if c["present"] and c["index"] in col_idx]
    rows = [grid["rows"][i] for i in row_idx]
    cp = grid["col_lattice"]["pitch"]
    rp = grid["row_lattice"]["pitch"]
    # crop exactly at the outer column boundaries so no neighbouring column shows,
    # except at the outer edges of the page half (and the printed label column)
    allp = [c for c in grid["columns"] if c["present"]]
    x0 = cols[0]["x0"] - (int(cp * 0.4) if cols[0] is allp[0] else 0)
    x1 = cols[-1]["x1"] + (int(cp * 0.4) if cols[-1] is allp[-1] else 0)
    show_labels = grid["label_x"] is not None and col_idx and col_idx[0] == 0
    if show_labels:
        x0 = min(x0, grid["label_x"][0] - 8)
    hy0, hy1 = grid["header_band"]
    # trim blank paper above the rotated header text
    hm = strip_rules(ink(img.crop((max(0, x0), hy0, min(img.width, x1), hy1))))
    inked = np.where(hm[12:].sum(1) > 0)[0]
    if len(inked):
        hy0 = max(hy0, hy0 + 12 + int(inked[0]) - 10)
    ry0, ry1 = rows[0]["y0"], rows[-1]["y1"]
    W = img.width

    def crop(xa, ya, xb, yb):
        c = Image.new("L", (xb - xa, yb - ya), 255)
        c.paste(img.crop((max(0, xa), ya, min(W, xb), yb)), (max(0, xa) - xa, 0))
        return c.resize(((xb - xa) * S, (yb - ya) * S), Image.LANCZOS)

    head = crop(x0, hy0, x1, hy1)
    body = crop(x0, ry0, x1, ry1)
    # row tint for alternate rows
    bm = np.zeros((body.height, body.width), dtype=bool)
    for k, r in enumerate(rows):
        if k % 2 == 1:
            bm[(r["y0"] - ry0) * S:(r["y1"] - ry0) * S, :] = True
    body = tinted(body, bm, ROW_TINT)
    head = head.convert("RGB")

    margin_l = 150
    margin_r = 150
    top_idx = 44
    title_h = 40
    gap = 6
    Wt = margin_l + body.width + margin_r
    tw = int(ImageDraw.Draw(Image.new("RGB", (1, 1))).textlength(title, font=font(22))) + 20
    if tw > Wt:  # widen the right margin so the title fits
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

    def X(x):  # deskewed x -> strip x
        return margin_l + (x - x0) * S

    # column guides: thin line at every column boundary in index bands and between header
    # and body, stronger line every 5 columns (drawn through the whole strip).
    fidx = font(20)
    fidx_b = font(22)
    for c in cols:
        n = c["index"] + 1
        cx = X(c["x_center"])
        for yy in (title_h + 4, by + body.height + 6):
            f = fidx_b if n % 5 == 0 else fidx
            d.text((cx, yy + 16), str(n), fill=(0, 0, 160) if n % 5 == 0 else (90, 90, 90),
                   font=f, anchor="mm")
    for c in cols:
        n = c["index"] + 1
        if n % 5 == 0 and c is not cols[-1]:
            bx = X(c["x1"])
            d.line([(bx, title_h), (bx, Ht - 4)], fill=GROUP_LINE, width=2)
    # row labels on both sides
    flab = font(30)
    for k, r in enumerate(rows):
        cy = by + (r["y_center"] - ry0) * S
        txt = str(r["space"])
        if k % 2 == 1:
            d.rectangle([0, by + (r["y0"] - ry0) * S, margin_l - 8, by + (r["y1"] - ry0) * S],
                        fill=ROW_TINT)
            d.rectangle([margin_l + body.width + 8, by + (r["y0"] - ry0) * S, Wt,
                         by + (r["y1"] - ry0) * S], fill=ROW_TINT)
        d.text((margin_l - 18, cy), txt, fill=(180, 0, 0), font=flab, anchor="rm")
        d.text((margin_l + body.width + 18, cy), txt, fill=(180, 0, 0), font=flab, anchor="lm")
    return out


def render_overlay(img: Image.Image, grid: dict) -> Image.Image:
    out = img.convert("RGB")
    d = ImageDraw.Draw(out)
    for r in grid["rows"]:
        d.line([(0, r["y0"]), (out.width, r["y0"])], fill=(255, 0, 0))
        d.text((2, r["y_center"]), str(r["space"]), fill=(255, 0, 0), font=font(14), anchor="lm")
    for c in grid["columns"]:
        if c["present"]:
            if c.get("x_by_row"):
                for r in grid["rows"]:
                    x0 = cell_x(c, r)[0]
                    d.line([(x0, r["y0"]), (x0, r["y1"])], fill=(0, 0, 255))
            else:
                d.line([(c["x0"], grid["header_band"][0]), (c["x0"], out.height)],
                       fill=(0, 0, 255))
    for f in grid["flagged_cells"]:
        if f["status"] == "absent-from-scan":
            continue
        r = next(r for r in grid["rows"] if r["space"] == f["space"])
        c = next(c for c in grid["columns"] if c["property"] == f["property"])
        col = {"damaged": (255, 160, 0), "obscured": (255, 0, 255), "clipped": (0, 160, 0)}
        cx0, cx1, _ = cell_x(c, r)
        d.rectangle([cx0 + 2, r["y0"] + 2, cx1 - 2, r["y1"] - 2],
                    outline=col[f["status"]], width=2)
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


# column blocks for the general chart.  Column "index" is the position in the
# chart half's full column list (0-based), so numbering is the same on every page
# even where a column is absent from the scan.
def col_blocks(h: Half, grid: dict) -> list[tuple[str, list[int]]]:
    present = [c["index"] for c in grid["columns"] if c["present"]]
    if h.chart != "general":
        return [("", present)]
    return [("a", [i for i in present if i < 15]), ("b", [i for i in present if i >= 15])]


def cmd_prepare(args: argparse.Namespace) -> None:
    out = OUT
    pages = extract_pages(out / "source")
    for sub in ("deskewed", "grid", "overlay", "strips"):
        d = out / sub
        d.mkdir(parents=True, exist_ok=True)
        for f in d.glob("*"):
            if f.is_file():
                f.unlink()
    index = []
    summary = []
    for h in HALVES:
        page = Image.open(pages[h.pdf_page])
        img, grid = analyse(h, page)
        img.save(out / "deskewed" / f"{h.key}.png", optimize=True)
        (out / "grid" / f"{h.key}.json").write_text(json.dumps(grid, indent=1, ensure_ascii=False))
        render_overlay(img, grid).save(out / "overlay" / f"{h.key}.png")
        rl, cl = grid["row_lattice"], grid["col_lattice"]
        summary.append(
            f"{h.key}: rot {grid['source']['rotation_deg']:+.2f}°  rows {len(h.rows)} "
            f"pitch {rl['pitch']:.2f} (det {rl['detected_rows']}, match {rl['matched_rows']}, "
            f"rms {rl['residual_rms']}, max {rl['residual_max']})  cols pitch {cl['pitch']:.2f} "
            f"(det {cl['detected_cols']}, fit {cl['fitted_cols']}, rms {cl['residual_rms']}, "
            f"max {cl['residual_max']})  blank {[r['space'] for r in grid['rows'] if not r['inked']]}"
            + (f"  PROBLEMS {grid['problems']}" if grid["problems"] else ""))
        for si, ridx in enumerate(chunks(len(h.rows), args.rows_per_strip), start=1):
            for tag, cidx in col_blocks(h, grid):
                name = f"{h.key}-s{si:02d}{'-' + tag if tag else ''}.png"
                cols = [c for c in grid["columns"] if c["present"] and c["index"] in cidx]
                spaces = [grid["rows"][i]["space"] for i in ridx]
                title = (f"{h.chart} chart, printed p.{h.printed_page} (PDF {h.pdf_page} "
                         f"{'left' if h.half == 'L' else 'right'}), spaces {spaces[0]}-{spaces[-1]}, "
                         f"columns {cols[0]['index'] + 1}-{cols[-1]['index'] + 1} "
                         f"({cols[0]['label']} .. {cols[-1]['label']})")
                strip = render_strip(img, grid, ridx, cidx, title)
                strip.save(out / "strips" / name, optimize=True)
                absent = [c["property"] for c in grid["columns"] if not c["present"]]
                index.append({
                    "file": name, "chart": h.chart, "pdf_page": h.pdf_page, "half": h.half,
                    "printed_page": h.printed_page, "spaces": spaces,
                    "properties": [c["property"] for c in cols],
                    "column_numbers": [c["index"] + 1 for c in cols],
                    "labels": [c["label"] for c in cols],
                    "absent_properties": absent,
                    "flagged_cells": [f for f in grid["flagged_cells"]
                                      if f["space"] in spaces and
                                      f["property"] in [c["property"] for c in cols]],
                })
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
    col = next(c for c in cols if c["property"] == args.property)
    if not col["present"]:
        sys.exit(f"{args.property} is not present in the scan of {hits[0].stem}")
    present = [c for c in cols if c["present"]]
    ci = present.index(col)
    n = args.context
    rsel = rows[max(0, ri - n):ri + n + 1]
    csel = present[max(0, ci - n):ci + n + 1]
    S = args.scale
    x0 = min(cell_x(csel[0], r)[0] for r in rsel) - 4
    x1 = max(cell_x(csel[-1], r)[1] for r in rsel) + 4
    y0, y1 = rsel[0]["y0"], rsel[-1]["y1"]
    hy0, hy1 = grid["header_band"]
    W = img.width

    def crop(xa, ya, xb, yb):
        c = Image.new("L", (xb - xa, yb - ya), 255)
        c.paste(img.crop((max(0, xa), ya, min(W, xb), yb)), (max(0, xa) - xa, 0))
        return c.resize(((xb - xa) * S, (yb - ya) * S), Image.LANCZOS).convert("RGB")

    head = crop(x0, hy0, x1, hy1)
    body = crop(x0, y0, x1, y1)
    hl = Image.new("RGB", body.size, (255, 255, 255))
    hd = ImageDraw.Draw(hl)
    ry = ((rows[ri]["y0"] - y0) * S, (rows[ri]["y1"] - y0) * S)
    hd.rectangle([0, ry[0], body.width, ry[1]], fill=(255, 235, 150))
    for r in rsel:  # the column may drift sideways row by row near the gutter
        a, b, _ = cell_x(col, r)
        hd.rectangle([(a - x0) * S, (r["y0"] - y0) * S, (b - x0) * S, (r["y1"] - y0) * S - 1],
                     fill=(190, 225, 255))
    a, b, _ = cell_x(col, rows[ri])
    cx = ((a - x0) * S, (b - x0) * S)
    hd.rectangle([cx[0], ry[0], cx[1], ry[1]], fill=(255, 190, 120))
    ta, tb, _ = cell_x(col, rows[0])
    cxh = ((ta - x0) * S, (tb - x0) * S)
    body = Image.fromarray((np.asarray(body, dtype=np.float64) * np.asarray(hl) / 255)
                           .astype(np.uint8))
    hhead = Image.new("RGB", head.size, (255, 255, 255))
    ImageDraw.Draw(hhead).rectangle([cxh[0], 0, cxh[1], head.height], fill=(190, 225, 255))
    head = Image.fromarray((np.asarray(head, dtype=np.float64) * np.asarray(hhead) / 255)
                           .astype(np.uint8))
    ml = 110
    out = Image.new("RGB", (ml + body.width, 40 + head.height + body.height), "white")
    d = ImageDraw.Draw(out)
    d.text((6, 6), f"{grid['chart']} p.{grid['printed_page']}: space {args.space}, "
                   f"{col['label']} ({args.property})", fill="black", font=font(22))
    out.paste(head, (ml, 40))
    out.paste(body, (ml, 40 + head.height))
    for r in rsel:
        cy = 40 + head.height + (r["y_center"] - y0) * S
        d.text((ml - 12, cy), str(r["space"]), fill=(180, 0, 0), font=font(26), anchor="rm")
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
# Automatic cell classification
# --------------------------------------------------------------------------
#
# Every cell is cut from the deskewed half by its grid box (which doubles as the
# registration search window: any connected ink component whose centroid falls in
# the box belongs to the cell). Inked cells are matched by normalised correlation
# against 1 / 0 / dash templates averaged from geometrically unambiguous cells of
# the same chart type (general chart vs special charts: different type sizes).

WIN = 28
GROUPS = ("general", "special")
LOW_CONF = 0.25  # cells below this confidence go to low_confidence.csv


def _group(chart: str) -> str:
    return "general" if chart == "general" else "special"


def _ncc(a: np.ndarray, b: np.ndarray) -> float:
    a = a - a.mean()
    b = b - b.mean()
    d = math.sqrt(float((a * a).sum() * (b * b).sum()))
    return float((a * b).sum() / d) if d else 0.0


def _shift(a: np.ndarray, dy: int, dx: int) -> np.ndarray:
    return np.roll(np.roll(a, dy, 0), dx, 1)


def extract_cells() -> list[dict]:
    from scipy import ndimage

    cells = []
    for gpath in sorted((OUT / "grid").glob("*.json")):
        g = json.loads(gpath.read_text())
        key = gpath.stem
        m = np.asarray(Image.open(OUT / g["image"]).convert("L")) < 128
        lab, n = ndimage.label(m)
        idx = np.arange(1, n + 1)
        cents = np.array(ndimage.center_of_mass(m, lab, idx)) if n else np.zeros((0, 2))
        areas = np.asarray(ndimage.sum(m, lab, idx)) if n else np.zeros(0)
        objs = ndimage.find_objects(lab)
        H, W = m.shape
        autoflag = {(f["space"], f["property"]): f["status"] for f in g["flagged_cells"]}
        for col in g["columns"]:
            for row in g["rows"]:
                cell = {"autoflag": autoflag.get((row["space"], col["property"])), "key": key, "chart": g["chart"], "pdf_page": g["pdf_page"],
                        "half": g["half"], "space": row["space"], "property": col["property"],
                        "col_number": col["index"] + 1, "present": col["present"],
                        "eye": col.get("status_by_eye", "legible")}
                if not col["present"]:
                    cells.append(cell)
                    continue
                cx0, cx1, _ = cell_x(col, row)
                x0, x1, y0, y1 = max(0, cx0), min(W, cx1), row["y0"], row["y1"]
                for rng in col.get("status_by_eye_rows", []):
                    if rng["from"] <= row["space"] <= rng["to"]:
                        cell["eye"] = rng["status"]
                cell["box"] = [x0, y0, x1, y1]
                band = m[y0 + 4:y1 - 4, x0 + 2:x1 - 2]
                xs_ink = np.where(band.any(0))[0]
                cell["ink_span"] = int(xs_ink.max() - xs_ink.min() + 1) if len(xs_ink) else 0
                ids = np.unique(lab[y0:y1, x0:x1])
                ids = [int(i) for i in ids if i]
                comps = [i for i in ids if x0 <= cents[i - 1][1] < x1 and y0 <= cents[i - 1][0] < y1]
                big = max([areas[i - 1] for i in ids], default=0)
                cell["max_touching_area"] = float(big)
                # keep the main component plus pieces close to it (a broken "0" prints
                # as "()"); drop isolated specks, but remember them
                if comps:
                    main = max(comps, key=lambda i: areas[i - 1])
                    ms = objs[main - 1]
                    keep = []
                    for i in comps:
                        o = objs[i - 1]
                        gapx = max(0, o[1].start - ms[1].stop, ms[1].start - o[1].stop)
                        gapy = max(0, o[0].start - ms[0].stop, ms[0].start - o[0].stop)
                        if i == main or (areas[i - 1] >= 4 and gapx <= 5 and gapy <= 3):
                            keep.append(i)
                    cell["specks"] = int(sum(areas[i - 1] for i in comps if i not in keep))
                    comps = keep
                if not comps:
                    cell.update(area=0, h=0, w=0)
                    cells.append(cell)
                    continue
                ya = min(objs[i - 1][0].start for i in comps)
                yb = max(objs[i - 1][0].stop for i in comps)
                xa = min(objs[i - 1][1].start for i in comps)
                xb = max(objs[i - 1][1].stop for i in comps)
                area = int(sum(areas[i - 1] for i in comps))
                cy, cx = (ya + yb) // 2, (xa + xb) // 2
                py0, px0 = cy - WIN // 2, cx - WIN // 2
                win = np.zeros((WIN, WIN), dtype=np.float64)
                sy0, sx0 = max(0, py0), max(0, px0)
                sy1, sx1 = min(H, py0 + WIN), min(W, px0 + WIN)
                sel = np.isin(lab[sy0:sy1, sx0:sx1], comps)
                win[sy0 - py0:sy1 - py0, sx0 - px0:sx1 - px0] = sel
                cell.update(area=area, h=yb - ya, w=xb - xa, patch=win,
                            fill=area / max(1, (yb - ya) * (xb - xa)))
                cells.append(cell)
    return cells


def _geom_class(c: dict) -> str | None:
    """Unambiguous geometric class used only to seed templates."""
    h, w = c["h"], c["w"]
    if c["area"] < 8:
        return None
    if h <= 4 and 8 <= w <= 14:
        return "-"
    if not 14 <= h <= 21 or c["fill"] > 0.65:
        return None
    if _group(c["chart"]) == "general":
        if w <= 6:
            return "1"
        if 11 <= w <= 13:
            return "0"
    else:
        if w <= 8:
            return "1"
        if 11 <= w <= 13:
            return "0"
    return None


def classify_cells(cells: list[dict]) -> dict:
    templates: dict[str, dict[str, np.ndarray]] = {}
    for grp in GROUPS:
        templates[grp] = {}
        for k in ("1", "0", "-"):
            ps = [c["patch"] for c in cells if c.get("patch") is not None
                  and _group(c["chart"]) == grp and c["eye"] == "legible" and _geom_class(c) == k]
            templates[grp][k] = np.mean(ps, axis=0)
    for c in cells:
        if not c["present"]:
            c.update(mark="?", confidence=0.0, runner_up="", reason="column absent from scan")
            continue
        eye = c["eye"]
        obscured = eye.startswith("obscured")
        damaged = eye.startswith("damaged")
        if c["area"] == 0 or (c["area"] < 10 and not (c["h"] <= 4 and c["w"] >= 6)):
            # blank (possibly with a speck); in shadow columns a "blank" may be a
            # glyph swallowed by the shadow
            if obscured or (damaged and (c["max_touching_area"] > 300 or c["autoflag"])):
                c.update(mark="?", confidence=0.0, runner_up="", reason="blank inside shadow")
            elif c.get("ink_span", 0) >= 6:
                c.update(mark="?", confidence=0.0, runner_up="-",
                         reason="faint fragment (possibly a broken dash)")
            else:
                c.update(mark="", confidence=1.0 if c["area"] == 0 else 0.8, runner_up="",
                         reason="speck" if c["area"] else "")
            continue
        t = templates[_group(c["chart"])]
        scores = {}
        for k, tm in t.items():
            scores[k] = max(_ncc(_shift(c["patch"], dy, dx), tm)
                            for dy in (-1, 0, 1) for dx in (-1, 0, 1))
        ranked = sorted(scores.items(), key=lambda kv: -kv[1])
        (best, sb), (second, ss) = ranked[0], ranked[1]
        margin = sb - ss
        conf = max(0.0, min(1.0, margin / 0.6)) * max(0.0, min(1.0, (sb - 0.45) / 0.45))
        h, w, fill = c["h"], c["w"], c["fill"]
        if _group(c["chart"]) == "general":
            shape_ok = {"1": 12 <= h <= 21 and 3 <= w <= 9 and fill >= 0.3,
                        "0": 12 <= h <= 21 and 8 <= w <= 14,
                        "-": h <= 5 and 5 <= w <= 15}[best]
        else:  # special charts are set larger, with wider serifs on the 1
            shape_ok = {"1": 14 <= h <= 23 and 3 <= w <= 11 and fill >= 0.3,
                        "0": 14 <= h <= 23 and 9 <= w <= 15,
                        "-": h <= 5 and 5 <= w <= 16}[best]
        c.update(scores={k: round(v, 3) for k, v in scores.items()}, fit=round(sb, 3))
        blob = c["fill"] > 0.65 and c["area"] > 60 and c["w"] >= 8  # a "1" is a solid bar
        oversize = c["h"] > 22 or c["w"] > 15
        if blob or oversize:
            c.update(mark="?", confidence=0.0, runner_up=best,
                     reason="blob" if blob else "oversized ink (smudge/shadow)")
        elif obscured and not (sb >= 0.85 and margin >= 0.3):
            c.update(mark="?", confidence=round(conf, 3), runner_up=best, reason="obscured column")
        elif not shape_ok:
            c.update(mark="?", confidence=round(conf, 3), runner_up=best,
                     reason=f"shape implausible for {best} (h={h}, w={w})")
        elif damaged and not (sb >= 0.75 and margin >= 0.3):
            c.update(mark="?", confidence=round(conf, 3), runner_up=best, reason="damaged column")
        elif sb < 0.5 or margin < 0.08:
            c.update(mark="?", confidence=round(conf, 3), runner_up=best, reason="ambiguous match")
        else:
            c.update(mark=best, confidence=round(conf, 3), runner_up=second, reason="")
    return templates


def contact_sheets(cells: list[dict], dest: Path) -> list[Path]:
    """One montage (paged) per chart group per predicted class, sorted by confidence."""
    dest.mkdir(parents=True, exist_ok=True)
    for f in dest.glob("*.png"):
        f.unlink()
    imgs: dict[str, Image.Image] = {}
    out = []
    TW, TH, Z, PER = 96, 92, 2, 15 * 15
    f = font(13)
    groups = {
        "1": lambda c: c["mark"] == "1", "0": lambda c: c["mark"] == "0",
        "dash": lambda c: c["mark"] == "-",
        "blank-with-ink": lambda c: c["mark"] == "" and c.get("area", 0) > 0,
        "unknown": lambda c: c["mark"] == "?" and c["present"],
    }
    for grp in GROUPS:
        for name, pred in groups.items():
            sel = [c for c in cells if _group(c["chart"]) == grp and pred(c)]
            sel.sort(key=lambda c: (c["confidence"], c.get("fit", 0), c["key"], c["space"],
                                    c["col_number"]))
            for pg in range(0, max(1, len(sel)), PER):
                chunk = sel[pg:pg + PER]
                if not chunk:
                    continue
                ncol = 15
                nrow = math.ceil(len(chunk) / ncol)
                sheet = Image.new("RGB", (ncol * TW, nrow * TH + 24), "white")
                d = ImageDraw.Draw(sheet)
                d.text((4, 4), f"{grp} / predicted {name} / {pg + 1}-{pg + len(chunk)} of "
                               f"{len(sel)} (sorted by confidence, lowest first)",
                       fill="black", font=font(16))
                for i, c in enumerate(chunk):
                    if c["key"] not in imgs:
                        g = json.loads((OUT / "grid" / f"{c['key']}.json").read_text())
                        imgs[c["key"]] = Image.open(OUT / g["image"]).convert("L")
                    x0, y0, x1, y1 = c["box"]
                    tile = imgs[c["key"]].crop((x0, y0, x1, y1))
                    tile = tile.resize((tile.width * Z, tile.height * Z), Image.NEAREST)
                    tx, ty = (i % ncol) * TW, 24 + (i // ncol) * TH
                    sheet.paste(tile, (tx + 2, ty + 2))
                    d.rectangle([tx + 1, ty + 1, tx + 2 + tile.width, ty + 2 + tile.height],
                                outline=(200, 200, 255))
                    cap = f"{c['pdf_page']}{c['half']} {c['space']} c{c['col_number']}"
                    d.text((tx + 2, ty + TH - 16), cap, fill=(160, 0, 0), font=f)
                    d.text((tx + TW - 4, ty + 4), f"{c['confidence']:.2f}", fill=(0, 100, 0),
                           font=font(11), anchor="ra")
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
    low = []
    summary = []
    for key, cs in by_key.items():
        g = json.loads((OUT / "grid" / f"{key}.json").read_text())
        props = [col["property"] for col in g["columns"]]
        lookup = {(c["space"], c["property"]): c for c in cs}
        lines = ["space," + ",".join(props)]
        conf = {"chart": g["chart"], "pdf_page": g["pdf_page"], "half": g["half"],
                "low_confidence_threshold": LOW_CONF, "cells": {}}
        for row in g["rows"]:
            vals = []
            for pid in props:
                c = lookup[(row["space"], pid)]
                vals.append(c["mark"])
                conf["cells"].setdefault(str(row["space"]), {})[pid] = {
                    "mark": c["mark"], "confidence": c["confidence"],
                    "runner_up": c["runner_up"], "reason": c["reason"],
                    **({"scores": c["scores"]} if "scores" in c else {})}
                if c["confidence"] < LOW_CONF:
                    low.append([g["chart"], g["pdf_page"], g["half"], row["space"], pid,
                                c["mark"], c["confidence"], c["runner_up"], c["reason"]])
            lines.append(f"{row['space']}," + ",".join(vals))
        (dest / f"{key}.csv").write_text("\n".join(lines) + "\n")
        (dest / f"{key}.confidence.json").write_text(json.dumps(conf, indent=1))
        cnt = {k: sum(1 for c in cs if c["mark"] == k) for k in ("1", "0", "-", "", "?")}
        nlow = sum(1 for c in cs if c["confidence"] < LOW_CONF)
        summary.append(f"{key}: 1={cnt['1']} 0={cnt['0']} -={cnt['-']} blank={cnt['']} "
                       f"?={cnt['?']} low_conf={nlow}")
    import csv
    with open(dest / "low_confidence.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["chart", "pdf_page", "half", "space", "property", "mark", "confidence",
                    "runner_up", "reason"])
        w.writerows(low)
    sheets = contact_sheets(cells, dest / "contact")
    (dest / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    print(f"{len(low)} low-confidence cells; {len(sheets)} contact sheets in {dest / 'contact'}")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("prepare", help="build deskewed halves, grids, overlays and strips")
    p.add_argument("--rows-per-strip", type=int, default=12)
    p.set_defaults(func=cmd_prepare)
    c = sub.add_parser("crop", help="crop one cell with context, highlighted")
    c.add_argument("chart")
    c.add_argument("space", type=int)
    c.add_argument("property")
    c.add_argument("--context", type=int, default=2)
    c.add_argument("--pdf-page", type=int, default=None)
    c.add_argument("--scale", type=int, default=3)
    c.add_argument("--out", default=None)
    c.set_defaults(func=cmd_crop)
    k = sub.add_parser("classify", help="classify every cell (1/0/-/blank/?)")
    k.set_defaults(func=cmd_classify)
    args = ap.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
