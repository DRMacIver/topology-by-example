"""Deterministic Hasse diagram layout, crossing minimization, and layered
force-directed / hub-confluent edge bundling for Monograph 3: Finite T0 Spaces.

Generates pure-ASCII TikZ figures for the base finite T0 spaces, beat-point
dismantling, and graph-of-spaces constructions. Uses only the Python standard
library plus repository tools, so it is 100% deterministic and CI-safe.
"""
from __future__ import annotations

import math
import re
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
TOOLS_DIR = ROOT / "tools"
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

import finite_poset_constructions as fpc  # noqa: E402
import finite_poset_search as fps  # noqa: E402
import finite_t0_fpp_models as fpp  # noqa: E402

# Palette matching monographs/preamble.tex (muted academic tones)
PALETTE = [
    "1B3A5C",  # linknavy
    "1F5C5C",  # accentteal
    "B45309",  # deep amber
    "5B4B8A",  # muted indigo
    "7C2D12",  # rust/burgundy
    "2D6A4F",  # forest
]


@dataclass
class PosetGraph:
    n: int
    covers: list[tuple[int, int]]  # (u, v) with u < v (u covered by v)
    heights: list[int]
    layers: list[list[int]]


def poset_from_order(order: tuple[int, ...]) -> PosetGraph:
    """Extract Hasse cover graph and height layers from a lower-set bitmask Order."""
    n = len(order)
    cov_list = sorted(fps.covers(order))
    # Compute heights (longest path from minimal elements)
    parents: list[list[int]] = [[] for _ in range(n)]
    children: list[list[int]] = [[] for _ in range(n)]
    for u, v in cov_list:
        parents[v].append(u)
        children[u].append(v)

    heights = [0] * n
    # Topological relaxation
    changed = True
    while changed:
        changed = False
        for u, v in cov_list:
            if heights[v] < heights[u] + 1:
                heights[v] = heights[u] + 1
                changed = True

    max_h = max(heights) if heights else 0
    layers: list[list[int]] = [[] for _ in range(max_h + 1)]
    for v in range(n):
        layers[heights[v]].append(v)
    return PosetGraph(n=n, covers=cov_list, heights=heights, layers=layers)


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
    return fpc.order_from_cover_list(93, covers)


# ---------------------------------------------------------------------------
# Sugiyama crossing minimization + Brandes-Kopf style coordinate assignment
# ---------------------------------------------------------------------------

def _count_crossings_between(
    lower: list[int], upper: list[int], adj_up: dict[int, list[int]]
) -> int:
    pos_u = {v: i for i, v in enumerate(upper)}
    edges: list[tuple[int, int]] = []
    for i, u in enumerate(lower):
        for v in adj_up.get(u, ()):
            if v in pos_u:
                edges.append((i, pos_u[v]))
    # Sort by lower index, then upper index; count inversions in upper index
    edges.sort()
    crossings = 0
    m = len(edges)
    for a in range(m):
        u1, v1 = edges[a]
        for b in range(a + 1, m):
            u2, v2 = edges[b]
            if u1 < u2 and v1 > v2:
                crossings += 1
    return crossings


def total_crossings(layers: list[list[int]], adj_up: dict[int, list[int]]) -> int:
    total = 0
    for k in range(len(layers) - 1):
        total += _count_crossings_between(layers[k], layers[k + 1], adj_up)
    return total


def _order_by_barycenter(
    layer: list[int],
    ref_layer: list[int],
    adj: dict[int, list[int]],
    use_median: bool = False,
) -> list[int]:
    ref_pos = {v: float(i) for i, v in enumerate(ref_layer)}
    cur_pos = {v: float(i) for i, v in enumerate(layer)}
    scored: list[tuple[float, float, int]] = []
    for v in layer:
        nbrs = sorted(ref_pos[u] for u in adj.get(v, ()) if u in ref_pos)
        if not nbrs:
            key = cur_pos[v]
        elif use_median:
            mid = len(nbrs) // 2
            key = nbrs[mid] if len(nbrs) % 2 == 1 else 0.5 * (nbrs[mid - 1] + nbrs[mid])
        else:
            key = sum(nbrs) / len(nbrs)
        scored.append((key, cur_pos[v], v))
    scored.sort()
    return [v for _, _, v in scored]


def _sift_adjacent(
    layers: list[list[int]],
    adj_up: dict[int, list[int]],
    adj_down: dict[int, list[int]],
    max_rounds: int = 8,
) -> list[list[int]]:
    layers = [list(L) for L in layers]
    H = len(layers)
    for _ in range(max_rounds):
        improved = False
        for k in range(H):
            L = layers[k]
            if len(L) <= 1:
                continue
            for i in range(len(L) - 1):
                u, v = L[i], L[i + 1]
                # Compare local crossings before/after swap
                before = 0
                if k > 0:
                    before += _count_crossings_between(layers[k - 1], L, adj_up)
                if k + 1 < H:
                    before += _count_crossings_between(L, layers[k + 1], adj_up)
                L[i], L[i + 1] = v, u
                after = 0
                if k > 0:
                    after += _count_crossings_between(layers[k - 1], L, adj_up)
                if k + 1 < H:
                    after += _count_crossings_between(L, layers[k + 1], adj_up)
                if after < before:
                    improved = True
                else:
                    L[i], L[i + 1] = u, v
        if not improved:
            break
    return layers


def minimize_crossings(pg: PosetGraph) -> list[list[int]]:
    """Multi-start Sugiyama crossing minimization (barycenter, median, top-down, sifting)."""
    adj_up: dict[int, list[int]] = defaultdict(list)
    adj_down: dict[int, list[int]] = defaultdict(list)
    for u, v in pg.covers:
        adj_up[u].append(v)
        adj_down[v].append(u)

    def run_from(init_layers: list[list[int]], use_median: bool) -> list[list[int]]:
        cur = [list(L) for L in init_layers]
        H = len(cur)
        best = [list(L) for L in cur]
        best_c = total_crossings(best, adj_up)
        for sweep in range(10):
            # Upward sweep
            for k in range(1, H):
                cur[k] = _order_by_barycenter(cur[k], cur[k - 1], adj_down, use_median=use_median)
            c = total_crossings(cur, adj_up)
            if c < best_c:
                best, best_c = [list(L) for L in cur], c
            # Downward sweep
            for k in range(H - 2, -1, -1):
                cur[k] = _order_by_barycenter(cur[k], cur[k + 1], adj_up, use_median=use_median)
            c = total_crossings(cur, adj_up)
            if c < best_c:
                best, best_c = [list(L) for L in cur], c
        best = _sift_adjacent(best, adj_up, adj_down, max_rounds=6)
        return best

    # Candidate initializations:
    # 1. Original order
    starts = [pg.layers]
    # 2. Top-down neighborhood signature (groups relator crowns together!)
    top_down = [list(L) for L in pg.layers]
    if top_down:
        top_down[-1].sort(key=lambda v: (-len(adj_down[v]), v))
        for k in range(len(top_down) - 2, -1, -1):
            pos_above = {v: i for i, v in enumerate(top_down[k + 1])}
            top_down[k].sort(
                key=lambda u: (
                    tuple(sorted(pos_above[v] for v in adj_up[u] if v in pos_above)),
                    len(adj_up[u]),
                    u,
                )
            )
    starts.append(top_down)
    # 3. Bottom-up neighborhood signature
    bot_up = [list(L) for L in pg.layers]
    if bot_up:
        bot_up[0].sort(key=lambda v: (-len(adj_up[v]), v))
        for k in range(1, len(bot_up)):
            pos_below = {v: i for i, v in enumerate(bot_up[k - 1])}
            bot_up[k].sort(
                key=lambda v: (
                    tuple(sorted(pos_below[u] for u in adj_down[v] if u in pos_below)),
                    len(adj_down[v]),
                    v,
                )
            )
    starts.append(bot_up)
    # 4. Reversed top-down
    starts.append([list(reversed(L)) for L in top_down])

    best_layers = pg.layers
    best_score = total_crossings(best_layers, adj_up)
    for st in starts:
        for use_med in (False, True):
            cand = run_from(st, use_median=use_med)
            sc = total_crossings(cand, adj_up)
            if sc < best_score:
                best_layers, best_score = cand, sc
    return best_layers


def assign_coordinates(
    layers: list[list[int]],
    covers: list[tuple[int, int]],
    width: float,
    height: float,
) -> dict[int, tuple[float, float]]:
    """Assign balanced (x, y) coordinates with barycentric relaxation and minimum spacing."""
    H = len(layers)
    adj: dict[int, list[int]] = defaultdict(list)
    for u, v in covers:
        adj[u].append(v)
        adj[v].append(u)

    coords: dict[int, list[float]] = {}
    for k, L in enumerate(layers):
        y = 0.0 if H == 1 else height * (k / (H - 1))
        m = len(L)
        for i, v in enumerate(L):
            x = 0.5 * width if m == 1 else width * (i / (m - 1))
            coords[v] = [x, y]

    # Iterative horizontal barycentric relaxation preserving layer order & spacing
    for _ in range(18):
        for k, L in enumerate(layers):
            m = len(L)
            if m <= 1:
                if m == 1:
                    nbrs = [coords[u][0] for u in adj[L[0]] if u in coords]
                    if nbrs:
                        target = sum(nbrs) / len(nbrs)
                        coords[L[0]][0] = 0.5 * coords[L[0]][0] + 0.5 * max(0.0, min(width, target))
                continue
            min_gap = width / (m - 1) * 0.72 if m > 1 else width
            # Desired x from neighbors
            desired = []
            for i, v in enumerate(L):
                nbrs = [coords[u][0] for u in adj[v] if u in coords]
                if nbrs:
                    tx = 0.65 * (sum(nbrs) / len(nbrs)) + 0.35 * coords[v][0]
                else:
                    tx = coords[v][0]
                desired.append(max(0.0, min(width, tx)))
            # Forward & backward isotonic spacing enforcement
            xs = list(desired)
            for i in range(1, m):
                if xs[i] < xs[i - 1] + min_gap:
                    xs[i] = xs[i - 1] + min_gap
            if xs[-1] > width:
                shift = xs[-1] - width
                xs = [x - shift for x in xs]
            for i in range(m - 2, -1, -1):
                if xs[i] > xs[i + 1] - min_gap:
                    xs[i] = xs[i + 1] - min_gap
            if xs[0] < 0.0:
                # Rescale uniformly if over-compressed
                span = xs[-1] - xs[0]
                if span > 1e-6:
                    xs = [(x - xs[0]) / span * width for x in xs]
                else:
                    xs = [width * (i / (m - 1)) for i in range(m)]
            for i, v in enumerate(L):
                coords[v][0] = xs[i]

    # Final centering pass: stretch dense layers across [0, width] and center sparse layers
    for k, L in enumerate(layers):
        m = len(L)
        if m <= 1:
            continue
        xs = [coords[v][0] for v in L]
        lo, hi = min(xs), max(xs)
        span = hi - lo
        if m >= 12 and span > 1e-6:
            # Stretch dense layers to use the full width [0, width]
            for v, x in zip(L, xs):
                coords[v][0] = (x - lo) / span * width
        elif span < 0.85 * width:
            # Center medium/sparse layers symmetrically around width/2
            shift = 0.5 * width - 0.5 * (lo + hi)
            for v, x in zip(L, xs):
                coords[v][0] = max(0.0, min(width, x + shift))

    return {v: (xy[0], xy[1]) for v, xy in coords.items()}


# ---------------------------------------------------------------------------
# Layered Force-Directed + Hub-Confluent Edge Bundling (FDEB)
# ---------------------------------------------------------------------------

def bundle_edges_layered(
    covers: list[tuple[int, int]],
    coords: dict[int, tuple[float, float]],
    heights: list[int],
    *,
    num_subdiv: int = 5,
    iterations: int = 22,
    strength: float = 0.32,
    hub_boost: float = 1.8,
) -> dict[tuple[int, int], list[tuple[float, float]]]:
    """Compute strictly y-monotone bundled polylines for each Hasse cover edge.

    Groups edges by their layer band (h(u), h(v)) and runs Holten-style
    force-directed edge bundling along horizontal coordinates only, with a
    confluent boost for edges sharing a high-degree upper or lower hub.
    """
    # Group by layer band
    bands: dict[tuple[int, int], list[tuple[int, int]]] = defaultdict(list)
    for u, v in covers:
        bands[(heights[u], heights[v])].append((u, v))

    # Degree counts for hub-confluent attraction
    deg_in: dict[int, int] = defaultdict(int)
    deg_out: dict[int, int] = defaultdict(int)
    for u, v in covers:
        deg_out[u] += 1
        deg_in[v] += 1

    result: dict[tuple[int, int], list[tuple[float, float]]] = {}
    M = num_subdiv + 2  # endpoints + interior points

    for (h0, h1), edges in bands.items():
        # Long-span edges (skipping a layer): route with gentle outward arc
        if h1 - h0 >= 2:
            xs_all = [coords[v][0] for v in coords]
            x_mid_all = 0.5 * (min(xs_all) + max(xs_all))
            for u, v in edges:
                x0, y0 = coords[u]
                x1, y1 = coords[v]
                xm = 0.5 * (x0 + x1)
                side = -1.0 if xm < x_mid_all else 1.0
                bow = side * 0.45
                pts = []
                for t_idx in range(M):
                    t = t_idx / (M - 1)
                    xt = (1 - t) * x0 + t * x1 + bow * math.sin(math.pi * t)
                    yt = (1 - t) * y0 + t * y1
                    pts.append((xt, yt))
                result[(u, v)] = pts
            continue

        # Sparse band: straight or minimal bundling
        if len(edges) <= 8:
            for u, v in edges:
                result[(u, v)] = [coords[u], coords[v]]
            continue

        # Initialize straight polylines with M points
        E = len(edges)
        poly_x: list[list[float]] = []
        poly_y: list[list[float]] = []
        vecs: list[tuple[float, float, float, float, float]] = []
        for u, v in edges:
            x0, y0 = coords[u]
            x1, y1 = coords[v]
            xs = [(1 - t / (M - 1)) * x0 + (t / (M - 1)) * x1 for t in range(M)]
            ys = [(1 - t / (M - 1)) * y0 + (t / (M - 1)) * y1 for t in range(M)]
            poly_x.append(xs)
            poly_y.append(ys)
            dx, dy = x1 - x0, y1 - y0
            length = math.hypot(dx, dy) + 1e-9
            vecs.append((dx / length, dy / length, 0.5 * (x0 + x1), 0.5 * (y0 + y1), length))

        # Characteristic horizontal scale for proximity compatibility
        band_xs = [coords[u][0] for u, _ in edges] + [coords[v][0] for _, v in edges]
        span_x = max(band_xs) - min(band_xs) + 1e-6
        sigma = max(0.55, 0.14 * span_x)

        # Precompute sparse compatibility lists
        compat: list[list[tuple[int, float]]] = [[] for _ in range(E)]
        for i in range(E):
            u1, v1 = edges[i]
            ux1, uy1, mx1, _, _ = vecs[i]
            for j in range(i + 1, E):
                u2, v2 = edges[j]
                ux2, uy2, mx2, _, _ = vecs[j]
                cos_a = abs(ux1 * ux2 + uy1 * uy2)
                if cos_a < 0.55:
                    continue
                dist = abs(mx1 - mx2)
                c_pos = math.exp(-(dist * dist) / (2.0 * sigma * sigma))
                c = cos_a * c_pos
                # Hub-confluent boost when sharing a high-degree endpoint
                if v1 == v2 and deg_in[v1] >= 4:
                    c = min(1.0, c * hub_boost + 0.35)
                elif u1 == u2 and deg_out[u1] >= 4:
                    c = min(1.0, c * hub_boost + 0.25)
                if c >= 0.14:
                    compat[i].append((j, c))
                    compat[j].append((i, c))

        # Iterative damped FDEB (horizontal only => strictly y-monotone!)
        k_spring = 0.35
        step = 0.085
        for it in range(iterations):
            cooling = 1.0 - 0.55 * (it / max(1, iterations - 1))
            new_x = [list(xs) for xs in poly_x]
            for i in range(E):
                xs = poly_x[i]
                nbrs = compat[i]
                if not nbrs:
                    continue
                w_sum = sum(w for _, w in nbrs)
                for p in range(1, M - 1):
                    # Spring force toward neighbors along the same edge
                    f_spring = k_spring * (xs[p - 1] - 2.0 * xs[p] + xs[p + 1])
                    # Bundling attraction toward compatible edges at the same y-level
                    avg_x = sum(w * poly_x[j][p] for j, w in nbrs) / w_sum
                    # Stronger attraction near middle & hub ends
                    t = p / (M - 1)
                    envelope = math.sin(math.pi * t)
                    f_bundle = strength * envelope * (avg_x - xs[p])
                    new_x[i][p] = xs[p] + cooling * step * (f_spring + 4.5 * f_bundle)
            poly_x = new_x

        for i, (u, v) in enumerate(edges):
            result[(u, v)] = [(poly_x[i][p], poly_y[i][p]) for p in range(M)]

    return result


# ---------------------------------------------------------------------------
# TikZ renderer for a single layered Hasse diagram
# ---------------------------------------------------------------------------

def _assign_edge_colors(
    pg: PosetGraph, layers: list[list[int]]
) -> dict[tuple[int, int], int]:
    """Color edges by top-layer cluster so bundled highways are visually distinct."""
    top_layer = layers[-1]
    top_idx = {v: i % len(PALETTE) for i, v in enumerate(top_layer)}
    # Propagate dominant top-layer ancestor downward
    node_color: dict[int, int] = dict(top_idx)
    adj_up: dict[int, list[int]] = defaultdict(list)
    for u, v in pg.covers:
        adj_up[u].append(v)
    for k in range(len(layers) - 2, -1, -1):
        for u in layers[k]:
            cols = [node_color[v] for v in adj_up[u] if v in node_color]
            node_color[u] = cols[0] if cols else (u % len(PALETTE))
    return {(u, v): node_color.get(v, 0) for u, v in pg.covers}


def render_poset_tikz(
    pg: PosetGraph,
    *,
    width: float = 6.2,
    height: float = 3.2,
    title: str = "",
    subtitle: str = "",
    use_bundling: bool = True,
    show_layer_counts: bool = True,
    node_radius_pt: float = 2.0,
    edge_opacity: float = 0.55,
    edge_width_pt: float = 0.55,
    custom_coords: dict[int, tuple[float, float]] | None = None,
    node_labels: dict[int, str] | None = None,
) -> str:
    """Render a PosetGraph as a pure-ASCII TikZ picture."""
    if custom_coords is not None:
        coords = custom_coords
        layers = pg.layers
    else:
        layers = minimize_crossings(pg)
        coords = assign_coordinates(layers, pg.covers, width=width, height=height)

    if use_bundling and len(pg.covers) > 20:
        paths = bundle_edges_layered(pg.covers, coords, pg.heights)
    else:
        paths = {}
        for u, v in pg.covers:
            if pg.heights[v] - pg.heights[u] >= 2:
                x0, y0 = coords[u]
                x1, y1 = coords[v]
                xm = 0.5 * (x0 + x1)
                bow = 0.35 if xm >= 0.5 * width else -0.35
                paths[(u, v)] = [(x0, y0), (xm + bow, 0.5 * (y0 + y1)), (x1, y1)]
            else:
                paths[(u, v)] = [coords[u], coords[v]]

    edge_colors = _assign_edge_colors(pg, layers)
    lines: list[str] = []
    lines.append(r"\begin{tikzpicture}[x=1cm,y=1cm]")
    for idx, hx in enumerate(PALETTE):
        lines.append(rf"  \definecolor{{hpal{idx}}}{{HTML}}{{{hx}}}")

    # Subtle horizontal rank guide lines
    H = len(layers)
    if show_layer_counts:
        for k, L in enumerate(layers):
            y = 0.0 if H == 1 else height * (k / (H - 1))
            lines.append(
                rf"  \draw[black!10, line width=0.35pt] (-0.25,{y:.3f}) -- ({width + 0.25:.3f},{y:.3f});"
            )
            lines.append(
                rf"  \node[anchor=east, font=\scriptsize\sffamily, text=black!55] "
                rf"at (-0.30,{y:.3f}) {{$h={k}$ ({len(L)})}};"
            )

    # Edges (bundled smooth curves or crisp segments)
    for u, v in pg.covers:
        pts = paths[(u, v)]
        cidx = edge_colors[(u, v)]
        is_long = (pg.heights[v] - pg.heights[u]) >= 2
        style = (
            rf"hpal{cidx}, line width={edge_width_pt:.2f}pt, opacity={edge_opacity:.2f}"
            + (", densely dashed" if is_long else "")
        )
        if len(pts) == 2:
            (x0, y0), (x1, y1) = pts
            lines.append(rf"  \draw[{style}] ({x0:.3f},{y0:.3f}) -- ({x1:.3f},{y1:.3f});")
        else:
            coord_str = " ".join(f"({x:.3f},{y:.3f})" for x, y in pts)
            lines.append(rf"  \draw[{style}] plot[smooth, tension=0.65] coordinates {{{coord_str}}};")

    # Nodes (minimal = filled navy, interior = teal tint, maximal = open white with navy ring)
    max_h = max(pg.heights) if pg.heights else 0
    for v in range(pg.n):
        x, y = coords[v]
        h = pg.heights[v]
        if h == 0 and h == max_h:
            nstyle = "draw=linknavy, fill=linknavy, line width=0.55pt"
        elif h == 0:
            nstyle = "draw=linknavy, fill=linknavy, line width=0.55pt"
        elif h == max_h:
            nstyle = "draw=linknavy, fill=white, line width=0.7pt"
        else:
            nstyle = "draw=accentteal, fill=accentteal!25, line width=0.55pt"
        lines.append(rf"  \filldraw[{nstyle}] ({x:.3f},{y:.3f}) circle ({node_radius_pt:.2f}pt);")
        if node_labels and v in node_labels:
            lines.append(
                rf"  \node[font=\tiny\sffamily, text=black!75, anchor=west] "
                rf"at ({x + 0.08:.3f},{y:.3f}) {{{node_labels[v]}}};"
            )

    if title:
        ty = height + 0.48
        lines.append(
            rf"  \node[anchor=south, font=\small\sffamily\bfseries, text=linknavy] "
            rf"at ({0.5 * width:.3f},{ty:.3f}) {{{title}}};"
        )
    if subtitle:
        sy = height + 0.14
        lines.append(
            rf"  \node[anchor=south, font=\scriptsize\sffamily, text=black!65] "
            rf"at ({0.5 * width:.3f},{sy:.3f}) {{{subtitle}}};"
        )
    lines.append(r"\end{tikzpicture}")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Curated Figures for Monograph 3
# ---------------------------------------------------------------------------

def build_fig_elementary_zoo() -> str:
    """2x5 grid of the 10 elementary canonical finite T0 spaces."""
    # Exact symmetric Hasse layouts for n <= 8
    specs: list[tuple[str, str, list[tuple[float, float, int]], list[tuple[int, int]]]] = [
        (r"$\emptyset$", "0 pts", [], []),
        (r"$\{*\}$", "1 pt", [(0.5, 0.5, 0)], []),
        (r"$D_2$", "2 pts, disc.", [(0.2, 0.5, 0), (0.8, 0.5, 0)], []),
        (r"$\mathbb{S}$ (Sierpi\'nski)", "2 pts, chain", [(0.5, 0.1, 0), (0.5, 0.9, 2)], [(0, 1)]),
        (r"$V$ (3-pt normal)", "3 pts, ultraconn.", [(0.5, 0.1, 0), (0.15, 0.9, 2), (0.85, 0.9, 2)], [(0, 1), (0, 2)]),
        (r"$\Lambda$ (3-pt ED)", "3 pts, hyperconn.", [(0.15, 0.1, 0), (0.85, 0.1, 0), (0.5, 0.9, 2)], [(0, 2), (1, 2)]),
        (r"$C_3$ (3-chain)", r"3 pts, her.\ conn.", [(0.5, 0.05, 0), (0.5, 0.5, 1), (0.5, 0.95, 2)], [(0, 1), (1, 2)]),
        (r"$C_4 \simeq S^1$", "4 pts, minimal $S^1$", [(0.2, 0.1, 0), (0.8, 0.1, 0), (0.2, 0.9, 2), (0.8, 0.9, 2)],
         [(0, 2), (0, 3), (1, 2), (1, 3)]),
        (r"$\Sigma C_4 \simeq S^2$", "6 pts, minimal $S^2$",
         [(0.2, 0.05, 0), (0.8, 0.05, 0), (0.2, 0.5, 1), (0.8, 0.5, 1), (0.2, 0.95, 2), (0.8, 0.95, 2)],
         [(0, 2), (0, 3), (1, 2), (1, 3), (2, 4), (2, 5), (3, 4), (3, 5)]),
        (r"$\Sigma^2 C_4 \simeq S^3$", "8 pts, minimal $S^3$",
         [(0.2, 0.0, 0), (0.8, 0.0, 0), (0.2, 0.33, 1), (0.8, 0.33, 1),
          (0.2, 0.67, 1), (0.8, 0.67, 1), (0.2, 1.0, 2), (0.8, 1.0, 2)],
         [(0, 2), (0, 3), (1, 2), (1, 3), (2, 4), (2, 5), (3, 4), (3, 5), (4, 6), (4, 7), (5, 6), (5, 7)]),
    ]
    out = [r"\begin{tikzpicture}[x=1cm,y=1cm]"]
    cell_w, cell_h = 2.8, 2.5
    for idx, (title, sub, pts, edges) in enumerate(specs):
        row = idx // 5
        col = idx % 5
        ox = col * cell_w
        oy = -row * cell_h
        out.append(rf"  \begin{{scope}}[shift={{({ox:.2f},{oy:.2f})}}]")
        out.append(r"    \draw[boxrule, rounded corners=2pt, fill=boxbg!60] (0,0) rectangle (2.5,2.15);")
        if not pts:
            out.append(r"    \node[font=\footnotesize\itshape, text=black!45] at (1.25,1.05) {(empty)};")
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
                out.append(rf"    \filldraw[{st}] ({bx + sx * x0:.3f},{by + sy * y0:.3f}) circle (2.3pt);")
        out.append(rf"    \node[font=\scriptsize\sffamily\bfseries, text=linknavy] at (1.25,1.93) {{{title}}};")
        out.append(rf"    \node[font=\tiny\sffamily, text=black!65] at (1.25,0.18) {{{sub}}};")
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
    \node[font=\tiny\sffamily, text=black!65] at (1.8,0.22) {$x_2$ is down-beat ($\hat{D}_{x_2}=\{x_1\}$)};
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


def build_fig_small_models_grid() -> str:
    """2x2 grid of small homotopy base models (11-14 points)."""
    p_c11 = poset_from_order(fpc.order_from_cover_list(11, fpp.CIRCLE_ELEVEN_COVERS))
    p_rp2 = poset_from_order(fpc.build({"op": "presentation", "name": "z2"}))
    p_cm = poset_from_order(fpc.build("circle-model"))
    p_sw = poset_from_order(fpc.build({"op": "stored", "name": "z3-sweep-242"}))

    t1 = render_poset_tikz(
        p_c11, width=5.1, height=2.5, title=r"11-Point Fixed-Point Circle ($C_{11}$)",
        subtitle=r"11 pts, 17 covers; $S^1$ with FPP, $\pi_1=\mathbb{Z}$, $\chi=0$",
        use_bundling=False, node_radius_pt=2.1, edge_opacity=0.72, edge_width_pt=0.65,
    )
    t2 = render_poset_tikz(
        p_rp2, width=5.1, height=2.5, title=r"Minimal $\mathbb{R}P^2$ ($\langle a \mid a^2\rangle$)",
        subtitle=r"13 pts, 24 covers; $\pi_1=\mathbb{Z}/2$, $\mathbb{Q}$-acyclic, $\chi=1$",
        use_bundling=True, node_radius_pt=2.1, edge_opacity=0.62, edge_width_pt=0.65,
    )
    t3 = render_poset_tikz(
        p_cm, width=5.1, height=2.5, title=r"Double Mapping Cylinder Circle",
        subtitle=r"14 pts, 26 covers; $S^1$ with FPP, $\pi_1=\mathbb{Z}$, $\chi=0$",
        use_bundling=True, node_radius_pt=2.1, edge_opacity=0.62, edge_width_pt=0.65,
    )
    t4 = render_poset_tikz(
        p_sw, width=5.1, height=2.5, title=r"14-Point Two-Circle Model ($S^1 \sqcup S^1$)",
        subtitle=r"14 pts, 14 covers; disconnected, aspherical, $\chi=0$",
        use_bundling=False, node_radius_pt=2.1, edge_opacity=0.75, edge_width_pt=0.65,
    )
    return (
        "\\begin{tabular}{cc}\n"
        f"{t1} &\n{t2} \\\\[10pt]\n"
        f"{t3} &\n{t4}\n"
        "\\end{tabular}"
    )


def build_fig_rigid_and_surfaces() -> str:
    """2x2 grid of rigid posets and classical surface models (14-24 points)."""
    p_tree = poset_from_order(fpc.build("rooted-tree"))
    p_torus = poset_from_order(fpc.build({"op": "product", "of": ["circle-4", "circle-4"]}))
    p_bike = poset_from_order(fpc.build("bicycle"))
    p_klein = poset_from_order(fpc.build({"op": "presentation", "name": "klein-bottle"}))

    t1 = render_poset_tikz(
        p_tree, width=5.1, height=2.5, title=r"Rigid Rooted Tree",
        subtitle=r"14 pts, 18 covers; contractible, rigid, $\chi=1$",
        use_bundling=False, node_radius_pt=2.0, edge_opacity=0.75, edge_width_pt=0.65,
    )
    t2 = render_poset_tikz(
        p_torus, width=5.1, height=2.5, title=r"Product Torus $T^2 = C_4 \times C_4$",
        subtitle=r"16 pts, 32 covers; aspherical, $\pi_1=\mathbb{Z}^2$, $\chi=0$",
        use_bundling=True, node_radius_pt=2.0, edge_opacity=0.58, edge_width_pt=0.60,
    )
    t3 = render_poset_tikz(
        p_bike, width=5.1, height=2.5, title=r"Rigid Bicycle ($S^1 \vee S^1$)",
        subtitle=r"17 pts, 18 covers; $\dim\le 1$, $\pi_1=F_2$, rigid",
        use_bundling=False, node_radius_pt=1.9, edge_opacity=0.75, edge_width_pt=0.65,
    )
    t4 = render_poset_tikz(
        p_klein, width=5.1, height=2.5, title=r"Klein Bottle Presentation Complex",
        subtitle=r"24 pts, 48 covers; aspherical, nonabelian $\pi_1$, $\chi=0$",
        use_bundling=True, node_radius_pt=1.8, edge_opacity=0.55, edge_width_pt=0.55,
    )
    return (
        "\\begin{tabular}{cc}\n"
        f"{t1} &\n{t2} \\\\[10pt]\n"
        f"{t3} &\n{t4}\n"
        "\\end{tabular}"
    )


def build_fig_rp2_and_moore() -> str:
    """Side-by-side bundled Hasse diagrams of 31-pt RP^2 face poset and 33-pt Moore M(Z/2,2)."""
    p_rp2_face = poset_from_order(fpc.build({"op": "face-poset", "complex": "projective-plane-6"}))
    p_moore = poset_from_order(fpc.build({"op": "stored", "name": "z3-trial-dimension-one"}))

    t1 = render_poset_tikz(
        p_rp2_face, width=5.6, height=3.1,
        title=r"6-Vertex $\mathbb{R}P^2$ Face Poset",
        subtitle=r"31 pts, 60 covers; FPP, $\mathbb{Q}$-acyclic, $\pi_1=\mathbb{Z}/2$, $\dim=2$",
        use_bundling=True, node_radius_pt=1.7, edge_opacity=0.52, edge_width_pt=0.52,
    )
    t2 = render_poset_tikz(
        p_moore, width=5.6, height=3.1,
        title=r"33-Point Moore Space $M(\mathbb{Z}/2,2) = \Sigma\mathbb{R}P^2$",
        subtitle=r"33 pts, 72 covers; FPP, simply conn., $\dim\le 1$, $H_2=\mathbb{Z}/2$",
        use_bundling=True, node_radius_pt=1.7, edge_opacity=0.50, edge_width_pt=0.50,
    )
    return f"\\begin{{tabular}}{{cc}}\n{t1} &\n{t2}\n\\end{{tabular}}"


def build_fig_s3b_and_genus2() -> str:
    """Side-by-side bundled Hasse diagrams of 37-pt S3b and 46-pt genus-2 surface."""
    p_s3b = poset_from_order(fpc.presentation_complex(2, [[1, 1], [1, 2, 1, -2, -2]]))
    p_g2 = poset_from_order(fpc.build({"op": "presentation", "name": "genus-two"}))

    t1 = render_poset_tikz(
        p_s3b, width=5.6, height=3.1,
        title=r"Balanced $S_3$ Complex ($S_{3b}$)",
        subtitle=r"37 pts, 80 covers; $\mathbb{Q}$-acyclic, $\pi_1\cong S_3$, $\chi=1$",
        use_bundling=True, node_radius_pt=1.6, edge_opacity=0.48, edge_width_pt=0.50,
    )
    t2 = render_poset_tikz(
        p_g2, width=5.6, height=3.1,
        title=r"Genus-2 Surface Presentation Complex",
        subtitle=r"46 pts, 96 covers; aspherical, nonabelian $\pi_1$, $\chi=-2$",
        use_bundling=True, node_radius_pt=1.5, edge_opacity=0.46, edge_width_pt=0.48,
    )
    return f"\\begin{{tabular}}{{cc}}\n{t1} &\n{t2}\n\\end{{tabular}}"


def build_fig_acyclic_complexes() -> str:
    """Stacked wide bundled Hasse diagrams of 77-pt P(2I) and 97-pt Higman K."""
    p_2i = poset_from_order(fpc.build({"op": "presentation", "name": "binary-icosahedral"}))
    p_hig = poset_from_order(fpc.build({"op": "presentation", "name": "higman"}))

    t1 = render_poset_tikz(
        p_2i, width=12.6, height=3.2,
        title=r"Binary Icosahedral Complex $P(2I)$ (77 pts, 178 covers)",
        subtitle=r"Integrally acyclic, finite nonabelian $\pi_1 \cong 2I$ ($|\pi_1|=120$), not aspherical",
        use_bundling=True, node_radius_pt=1.45, edge_opacity=0.42, edge_width_pt=0.45,
    )
    t2 = render_poset_tikz(
        p_hig, width=12.6, height=3.2,
        title=r"Higman Presentation Complex $K$ (97 pts, 216 covers)",
        subtitle=r"Integrally acyclic, infinite torsion-free nonabelian $\pi_1 = G$ (aspherical 161-pt block model)",
        use_bundling=True, node_radius_pt=1.35, edge_opacity=0.38, edge_width_pt=0.42,
    )
    return f"{t1}\n\n\\vspace{{10pt}}\n\n{t2}"


def build_fig_open_22851dff() -> str:
    """Wide bundled Hasse diagram of the 93-point open-problem space X_93."""
    p_93 = poset_from_order(sample_22851dff_order())
    return render_poset_tikz(
        p_93, width=12.6, height=3.4,
        title=r"The 93-Point Acyclic Presentation Space $X_{93}$ (93 pts, 213 covers)",
        subtitle=r"Integrally acyclic, $\pi_1 = \langle a,b \mid AbbAbAABBA,\, AAAbbABAbaB\rangle$ (triviality open)",
        use_bundling=True, node_radius_pt=1.35, edge_opacity=0.38, edge_width_pt=0.42,
    )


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
    \node[espace] (eb) at (3.45, 0.25) {$T^2 = C_4^2$\\[-2pt]{\tiny 16 pts}};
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


def _load_lean_code(rel_path: str, def_name: str) -> tuple[int, ...]:
    txt = (ROOT / rel_path).read_text(encoding="utf-8")
    m = re.search(rf"def {def_name}\s*:\s*Code\s*:=\s*.\s*\[([^\]]*)\]", txt, re.S)
    if not m:
        raise ValueError(f"Code definition {def_name!r} not found in {rel_path}")
    return tuple(int(x.strip()) for x in m.group(1).split(",") if x.strip())


def build_fig_seifert_and_bundle() -> str:
    """Stacked wide bundled Hasse diagrams of the 70-pt torus bundle and 80-pt Seifert sphere."""
    p_b70 = poset_from_order(_load_lean_code("lean/TopologyByExample/Wip/FiniteT0SmallOrders.lean", "bundle"))
    p_s80 = poset_from_order(_load_lean_code("lean/TopologyByExample/Wip/FiniteT0SmallOrders.lean", "sphere"))

    t1 = render_poset_tikz(
        p_b70, width=12.6, height=3.5,
        title=r"70-Point Torus Bundle (70 pts, 213 covers)",
        subtitle=r"Aspherical (periodic fence cover), nonabelian torsion-free $\pi_1$, homology torsion",
        use_bundling=True, node_radius_pt=1.45, edge_opacity=0.38, edge_width_pt=0.42,
    )
    t2 = render_poset_tikz(
        p_s80, width=12.6, height=3.5,
        title=r"80-Point Seifert Homology Sphere (80 pts, 255 covers)",
        subtitle=r"Aspherical (dual-link 540-tetrahedron proof), $\pi_1=\langle a,b\mid aba=bab,\,(ab)^3=a^7\rangle$, layers 10--30--30--10",
        use_bundling=True, node_radius_pt=1.40, edge_opacity=0.36, edge_width_pt=0.40,
    )
    return f"{t1}\n\n\\vspace{{10pt}}\n\n{t2}"


def build_fig_klein23_and_acyclic84() -> str:
    """Bundled Hasse diagrams of the 23-pt FPP Klein bottle and 84-pt acyclic non-aspherical Higman order."""
    p_k23 = poset_from_order(_load_lean_code("lean/TopologyByExample/Wip/FiniteT0SmallKlein.lean", "core00"))
    p_a84 = poset_from_order(_load_lean_code("lean/TopologyByExample/Wip/FiniteT0Acyclic84.lean", "code"))

    t1 = render_poset_tikz(
        p_k23, width=5.6, height=3.6,
        title=r"23-Point Fixed-Point Klein Bottle",
        subtitle=r"23 pts, 46 covers; FPP, aspherical, $\pi_1=\mathbb{Z}\rtimes\mathbb{Z}$",
        use_bundling=True, node_radius_pt=1.8, edge_opacity=0.52, edge_width_pt=0.55,
    )
    t2 = render_poset_tikz(
        p_a84, width=6.4, height=3.6,
        title=r"84-Point Acyclic Non-Aspherical Higman Space",
        subtitle=r"84 pts, 231 covers; acyclic, Higman $\pi_1$, $\pi_2\neq 0$ ($\mathbb{Z}/3$ cocycle)",
        use_bundling=True, node_radius_pt=1.35, edge_opacity=0.36, edge_width_pt=0.40,
    )
    return f"\\begin{{tabular}}{{cc}}\n{t1} &\n{t2}\n\\end{{tabular}}"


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
        "fig_seifert_and_bundle.tex": build_fig_seifert_and_bundle() + "\n",
        "fig_klein23_and_acyclic84.tex": build_fig_klein23_and_acyclic84() + "\n",
        "fig_open_22851dff.tex": build_fig_open_22851dff() + "\n",
        "fig_graph_of_spaces.tex": build_fig_graph_of_spaces() + "\n",
    }


if __name__ == "__main__":
    out_dir = MONOGRAPH_DIR / "generated"
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, content in build_all_diagrams().items():
        (out_dir / name).write_text(content, encoding="utf-8")
        print(f"Wrote {name} ({len(content)} bytes)")
