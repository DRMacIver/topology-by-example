"""A small layered (Sugiyama-style) layout of a directed acyclic graph, drawn as inline SVG.

Used to draw the implications between single properties (a Hasse diagram of the properties by
strength). Everything is computed at build time: the page needs no script and loads nothing.

The steps:

1. :func:`transitive_reduction`: an edge that follows from a path of other edges is dropped
   from the drawing (the caller lists it separately).
2. Layering (:func:`assign_layers`): every edge points from one layer to a later one. Nodes are
   placed by list scheduling in the manner of Coffman and Graham: a node goes into the first
   layer after all its predecessors that has room within a budget, strongest (longest path
   below) first, so that a long row of weak properties is spread over several layers; then
   (:func:`_improve_layers`) nodes move within the layers their edges allow to shorten edges.
3. Edges that span several layers are routed through dummy nodes, one per layer crossed, so
   that they never run under a box.
4. Crossing reduction: alternating downward and upward barycentre sweeps, each followed by
   swaps of neighbours that remove crossings; the ordering with the fewest crossings is kept.
5. Coordinates: each layer is placed by least squares (pool-adjacent-violators) towards the mean
   position of its neighbours in the adjacent layers, subject to the minimum spacing.
6. Edges leave the far side of a box and enter the near side of the next at ports spread along
   the box, drawn as cubic curves tangent to the flow, with an explicit arrowhead.

The layers are rows (strongest at the top) or columns (strongest at the left): ``layout`` with
``direction="auto"`` draws both and keeps the rows unless they are too wide for a phone at three
quarters of their size, or have more crossings or long edges than the columns.

Label widths are estimated from a per-character table (the page's sans-serif font is not known
at build time); boxes are padded generously. Long labels wrap onto two lines.

The layout is deterministic: ties are broken by the nodes' given order.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from html import escape

# ----- label metrics (in em, for a typical system sans-serif)

_NARROW = set("iljtfrI.,:;'’!|() ")
_WIDE = set("mwMW")
_CAPS = set("ABCDEFGHJKLNOPQRSTUVXYZ")


def text_width(text: str, size: float) -> float:
    """An estimate of the rendered width of ``text`` at font size ``size`` (generous)."""
    w = 0.0
    for ch in text:
        if ch in _NARROW:
            w += 0.32
        elif ch in _WIDE:
            w += 0.86
        elif ch in _CAPS:
            w += 0.68
        elif "₀" <= ch <= "₟" or "²" == ch or "³" == ch or "⁰" <= ch <= "ⁿ":
            w += 0.42  # sub- and superscript digits
        else:
            w += 0.56
    return w * size


def wrap_label(text: str, size: float, max_width: float) -> list[str]:
    """``text`` as one line, or as two lines split at the space that best balances them when it is
    wider than ``max_width``."""
    # Explicit lines are separately linked members of an equivalence class.
    if "\n" in text:
        return text.split("\n")
    if text_width(text, size) <= max_width or " " not in text:
        return [text]
    words = text.split(" ")
    best = None
    for i in range(1, len(words)):
        a, b = " ".join(words[:i]), " ".join(words[i:])
        w = max(text_width(a, size), text_width(b, size))
        if best is None or w < best[0]:
            best = (w, [a, b])
    return best[1]


# ----- the graph


def transitive_reduction(nodes: list[str], edges: list[tuple[str, str]]) -> tuple[list[tuple[str, str]], list[tuple[str, str]]]:
    """The edges of the transitive reduction, and the others (duplicates and edges implied by a
    path of at least two edges), each in the given order. The graph must be acyclic."""
    succ: dict[str, set[str]] = {n: set() for n in nodes}
    for a, b in edges:
        succ[a].add(b)

    def reachable_avoiding(a: str, b: str) -> bool:
        """Is ``b`` reachable from ``a`` by a path of length at least two?"""
        stack = [x for x in succ[a] if x != b]
        seen = set(stack)
        while stack:
            x = stack.pop()
            if b in succ[x]:
                return True
            for y in succ[x]:
                if y not in seen:
                    seen.add(y)
                    stack.append(y)
        return False

    kept: list[tuple[str, str]] = []
    other: list[tuple[str, str]] = []
    seen_pairs: set[tuple[str, str]] = set()
    for e in edges:
        if e in seen_pairs or reachable_avoiding(*e):
            other.append(e)
        else:
            kept.append(e)
        seen_pairs.add(e)
    return kept, other


def _topological(nodes: list[str], edges: list[tuple[str, str]]) -> list[str]:
    indeg = {n: 0 for n in nodes}
    for _, b in edges:
        indeg[b] += 1
    out, ready = [], [n for n in nodes if indeg[n] == 0]
    while ready:
        n = ready.pop(0)
        out.append(n)
        for a, b in edges:
            if a == n:
                indeg[b] -= 1
                if indeg[b] == 0:
                    ready.append(b)
        ready.sort(key=nodes.index)
    if len(out) != len(nodes):
        raise ValueError("the graph has a cycle")
    return out


def assign_layers(nodes: list[str], edges: list[tuple[str, str]], widths: dict[str, float],
                  budget: float, gap: float) -> dict[str, int]:
    """Each node's layer: every edge goes from a lower layer number to a higher one; a layer holds
    nodes of total width (with gaps) at most ``budget`` unless a single node is wider."""
    order = {n: i for i, n in enumerate(nodes)}
    topo = _topological(nodes, edges)
    preds: dict[str, list[str]] = {n: [] for n in nodes}
    succs: dict[str, list[str]] = {n: [] for n in nodes}
    for a, b in edges:
        preds[b].append(a)
        succs[a].append(b)
    height: dict[str, int] = {}
    for n in reversed(topo):
        height[n] = 1 + max((height[m] for m in succs[n]), default=-1)
    layer: dict[str, int] = {}
    used: dict[int, float] = {}
    # strongest (longest path below) first, then the given order; a node is placed once all its
    # predecessors are
    pending = sorted(nodes, key=lambda n: (-height[n], order[n]))
    while pending:
        for n in pending:
            if all(p in layer for p in preds[n]):
                break
        pending.remove(n)
        k = 1 + max((layer[p] for p in preds[n]), default=-1)
        while used.get(k, 0.0) > 0 and used[k] + gap + widths[n] > budget:
            k += 1
        used[k] = used.get(k, 0.0) + (gap if used.get(k, 0.0) > 0 else 0.0) + widths[n]
        layer[n] = k
    return layer


def _crossings(layers: list[list[str]], adj: dict[str, list[str]]) -> int:
    total = 0
    for i in range(len(layers) - 1):
        pos = {n: j for j, n in enumerate(layers[i + 1])}
        segs = [(a, pos[b]) for a, n in enumerate(layers[i]) for b in adj[n] if b in pos]
        for x in range(len(segs)):
            for y in range(x + 1, len(segs)):
                (a1, b1), (a2, b2) = segs[x], segs[y]
                if (a1 - a2) * (b1 - b2) < 0:
                    total += 1
    return total


def _pav(desired: list[float], offsets: list[float]) -> list[float]:
    """Positions closest (least squares) to ``desired`` with ``x[i+1] - x[i] >= offsets[i+1] -
    offsets[i]`` (``offsets`` cumulative minimum separations)."""
    ys = [d - o for d, o in zip(desired, offsets)]
    blocks: list[list[float]] = []  # [sum, count]
    for y in ys:
        blocks.append([y, 1])
        while len(blocks) > 1 and blocks[-2][0] / blocks[-2][1] > blocks[-1][0] / blocks[-1][1]:
            s, c = blocks.pop()
            blocks[-1][0] += s
            blocks[-1][1] += c
    out = []
    for s, c in blocks:
        out += [s / c] * int(c)
    return [y + o for y, o in zip(out, offsets)]


# ----- the layout


@dataclass
class Box:
    id: str
    lines: list[str]
    x: float  # centre
    y: float  # top
    w: float
    h: float


@dataclass
class Route:
    source: str
    target: str
    path: str  # SVG path data of the line (ending just above the arrowhead)
    head: str  # SVG path data of the arrowhead
    points: list[tuple[float, float]] = field(default_factory=list)


@dataclass
class Layout:
    width: float
    height: float
    boxes: dict[str, Box]
    routes: list[Route]
    layers: list[list[str]]  # the real nodes of each layer, in order along the layer
    isolated: list[str]  # the nodes in no edge, in the row beneath
    font_size: float
    direction: str  # "down" (layers are rows) or "right" (layers are columns)
    crossings: int = 0
    dummies: int = 0

    def layer_of(self, n: str) -> int:
        return next(i for i, row in enumerate(self.layers) if n in row)


@dataclass(frozen=True)
class Style:
    font_size: float = 14.0
    pad_x: float = 10.0
    pad_y: float = 6.0
    line_height: float = 1.25
    min_box: float = 64.0
    wrap: float = 100.0  # labels wider than this wrap onto two lines
    gap: float = 16.0  # between boxes in a layer (and isolated boxes)
    layer_gap_down: float = 40.0  # between rows
    layer_gap_right: float = 52.0  # between columns
    dummy: float = 6.0  # a dummy node's extent along its layer
    budget_down: float = 430.0  # the most extent of boxes along one row
    budget_right: float = 420.0  # the most extent of boxes along one column
    margin: float = 6.0
    isolated_gap: float = 26.0  # above the row of isolated nodes
    port_spacing: float = 12.0
    head_len: float = 8.0
    head_half: float = 4.5
    #: the widest diagram that still fits a phone's screen at three quarters of its size
    target_width: float = 460.0


def _improve_layers(nodes: list[str], edges: list[tuple[str, str]], layer: dict[str, int],
                    extent: dict[str, float], budget: float, gap: float) -> dict[str, int]:
    """Move nodes between the layers their edges allow to shorten the edges (a source sinks
    towards its successors, a sink rises towards its predecessors), within the budget."""
    layer = dict(layer)
    preds: dict[str, list[str]] = {n: [] for n in nodes}
    succs: dict[str, list[str]] = {n: [] for n in nodes}
    for a, b in edges:
        preds[b].append(a)
        succs[a].append(b)
    top = max(layer.values(), default=0)

    def used(k: int, without: str) -> float:
        xs = [extent[m] for m in nodes if layer[m] == k and m != without]
        return sum(xs) + gap * max(0, len(xs) - 1)

    for _ in range(2 * len(nodes)):
        changed = False
        for n in nodes:
            lo = 1 + max((layer[p] for p in preds[n]), default=-1)
            hi = min((layer[s] for s in succs[n]), default=top + 1) - 1

            def cost(k: int) -> int:
                return sum(k - layer[p] for p in preds[n]) + sum(layer[s] - k for s in succs[n])

            best = layer[n]
            for k in range(lo, hi + 1):
                u = used(k, n)
                if k != layer[n] and u > 0 and u + gap + extent[n] > budget:
                    continue
                if cost(k) < cost(best):
                    best = k
            if best != layer[n]:
                layer[n] = best
                changed = True
        if not changed:
            break
    # close up empty layers
    ks = sorted(set(layer.values()))
    return {n: ks.index(k) for n, k in layer.items()}


def layout(nodes: list[str], edges: list[tuple[str, str]], labels: dict[str, str], style: Style = Style(),
           direction: str = "auto") -> Layout:
    """Lay out the graph (``edges`` should be its transitive reduction; ``nodes`` in their
    preferred reading order; ``labels`` plain text). ``direction`` is "down" (strongest at the
    top), "right" (strongest at the left) or "auto": downward if that is no wider than
    ``style.target_width`` and has no more crossings and long edges than rightward, else whichever
    is narrower or cleaner. Nodes in no edge go in a row of their own beneath."""
    if direction == "auto":
        down = layout(nodes, edges, labels, style, "down")
        right = layout(nodes, edges, labels, style, "right")

        def score(lay: Layout) -> tuple:
            return (lay.width > style.target_width, lay.crossings, lay.dummies, lay.direction != "down")
        return down if score(down) <= score(right) else right

    st = style
    fs = st.font_size
    vertical = direction == "down"
    lines = {n: wrap_label(labels[n], fs, st.wrap) for n in nodes}
    box_h = fs * st.line_height * max(map(len, lines.values()), default=1) + 2 * st.pad_y
    widths = {n: max(st.min_box, max(text_width(t, fs) for t in lines[n]) + 2 * st.pad_x) for n in nodes}
    in_edge = {x for e in edges for x in e}
    connected = [n for n in nodes if n in in_edge]
    isolated = [n for n in nodes if n not in in_edge]
    order = {n: i for i, n in enumerate(nodes)}
    # a node's extent along its layer, and the budget of a layer
    along = {n: (widths[n] if vertical else box_h) for n in nodes}
    budget = st.budget_down if vertical else st.budget_right
    gap = st.gap if vertical else st.gap * 0.75

    layer = assign_layers(connected, edges, along, budget, gap) if connected else {}
    layer = _improve_layers(connected, edges, layer, along, budget, gap)
    nlayers = 1 + max(layer.values(), default=-1)

    # dummy nodes for long edges: each edge becomes a list of consecutive segments
    chains: dict[tuple[str, str], list[str]] = {}
    ext = dict(along)
    layer_all = dict(layer)
    for a, b in edges:
        path = [a]
        for k in range(layer[a] + 1, layer[b]):
            d = f"\0{a}\0{b}\0{k}"
            layer_all[d] = k
            ext[d] = st.dummy
            path.append(d)
        path.append(b)
        chains[(a, b)] = path
    down: dict[str, list[str]] = {n: [] for n in layer_all}
    up: dict[str, list[str]] = {n: [] for n in layer_all}
    for path in chains.values():
        for u, v in zip(path, path[1:]):
            down[u].append(v)
            up[v].append(u)

    # initial order: depth-first from the sources in reading order, so related nodes start close
    rows: list[list[str]] = [[] for _ in range(nlayers)]
    seen: set[str] = set()

    def visit(n: str) -> None:
        if n in seen:
            return
        seen.add(n)
        rows[layer_all[n]].append(n)
        for m in sorted(down[n], key=lambda m: order.get(m, len(order))):
            visit(m)

    for n in sorted(connected, key=lambda n: (layer[n], order[n])):
        visit(n)

    def sweep(rows: list[list[str]], downward: bool) -> list[list[str]]:
        rows = [list(r) for r in rows]
        rng = range(1, nlayers) if downward else range(nlayers - 2, -1, -1)
        for i in rng:
            ref = rows[i - 1] if downward else rows[i + 1]
            pos = {n: j for j, n in enumerate(ref)}
            nb = up if downward else down
            cur = {n: j for j, n in enumerate(rows[i])}

            def bary(n: str) -> float:
                ps = [pos[m] for m in nb[n] if m in pos]
                return sum(ps) / len(ps) if ps else cur[n]
            rows[i].sort(key=lambda n: (bary(n), cur[n]))
        return rows

    def transpose(rows: list[list[str]]) -> list[list[str]]:
        """Swap neighbours in a layer while that removes crossings."""
        rows = [list(r) for r in rows]
        # Only pairs incident to the two swapped nodes can change their crossing
        # order. Recounting the entire graph per swap is prohibitive for the catalogue.
        pos = {n: i for row in rows for i, n in enumerate(row)}
        improved = True
        while improved:
            improved = False
            for r in rows:
                for j in range(len(r) - 1):
                    a, b = r[j:j + 2]
                    gain = sum((pos[x] > pos[y]) - (pos[x] < pos[y])
                               for adj in (up, down) for x in adj[a] for y in adj[b])
                    if gain > 0:
                        r[j], r[j + 1] = b, a
                        pos[a], pos[b] = j + 1, j
                        improved = True
        return rows

    rows = transpose(rows)
    best, best_c = rows, _crossings(rows, down)
    cur_rows = rows
    for it in range(12):
        cur_rows = transpose(sweep(cur_rows, downward=it % 2 == 0))
        c = _crossings(cur_rows, down)
        if c < best_c:
            best, best_c = cur_rows, c
    rows = best

    # positions along the layers
    def sep(a: str, b: str) -> float:
        dummy = a.startswith("\0") or b.startswith("\0")
        return (ext[a] + ext[b]) / 2 + (gap * 0.6 if dummy else gap)

    def offsets(row: list[str]) -> list[float]:
        out = [0.0]
        for a, b in zip(row, row[1:]):
            out.append(out[-1] + sep(a, b))
        return out

    u: dict[str, float] = {}
    for row in rows:
        off = offsets(row)
        for n, o in zip(row, off):
            u[n] = o - off[-1] / 2
    for it in range(16):
        downward = it % 2 == 0
        rng = range(nlayers) if downward else range(nlayers - 1, -1, -1)
        for i in rng:
            row = rows[i]
            if it < 4:
                nbs = [up[n] if downward else down[n] for n in row]
            else:
                nbs = [up[n] + down[n] for n in row]
            desired = [sum(u[m] for m in nb) / len(nb) if nb else u[n] for n, nb in zip(row, nbs)]
            for n, val in zip(row, _pav(desired, offsets(row))):
                u[n] = val
    lo_u = min((u[n] - ext[n] / 2 for n in layer_all), default=0.0)
    for n in u:
        u[n] -= lo_u
    span_u = max((u[n] + ext[n] / 2 for n in layer_all), default=0.0)

    # positions across the layers: each layer's start and thickness
    if vertical:
        thick = [box_h] * nlayers
        lgap = st.layer_gap_down
    else:
        thick = [max(widths[n] for n in layer if layer[n] == k) for k in range(nlayers)]
        lgap = st.layer_gap_right
    starts = []
    pos = 0.0
    for t in thick:
        starts.append(pos)
        pos += t + lgap
    span_v = pos - lgap if nlayers else 0.0

    # the canvas: the graph, then the row of isolated nodes beneath
    iso_w = sum(widths[n] for n in isolated) + st.gap * max(0, len(isolated) - 1)
    graph_w, graph_h = (span_u, span_v) if vertical else (span_v, span_u)
    width = max(graph_w, iso_w) + 2 * st.margin
    ox = st.margin + (width - 2 * st.margin - graph_w) / 2
    oy = st.margin

    def xy(uu: float, vv: float) -> tuple[float, float]:
        return (ox + uu, oy + vv) if vertical else (ox + vv, oy + uu)

    boxes: dict[str, Box] = {}
    for n in connected:
        k = layer[n]
        cx, cy = xy(u[n], starts[k] + thick[k] / 2)
        boxes[n] = Box(n, lines[n], cx, cy - box_h / 2, widths[n], box_h)
    height = oy + graph_h
    if isolated:
        top = height + (st.isolated_gap if nlayers else 0)
        cx = (width - iso_w) / 2
        for n in isolated:
            boxes[n] = Box(n, lines[n], cx + widths[n] / 2, top, widths[n], box_h)
            cx += widths[n] + st.gap
        height = top + box_h
    height += st.margin

    # ports: a node's outgoing edges leave its far side (bottom or right), its incoming edges
    # enter its near side, spread in the order of the other end
    def spread(n: str, others: list[tuple[float, tuple[str, str]]]) -> dict[tuple[str, str], float]:
        others = sorted(others, key=lambda t: (t[0], order.get(t[1][0], 0), order.get(t[1][1], 0)))
        k = len(others)
        if k == 1:
            return {others[0][1]: u[n]}
        room = (widths[n] - 2 * st.pad_x) if vertical else (box_h - 2 * st.pad_y)
        s = min(st.port_spacing if vertical else st.port_spacing * 0.75, room / (k - 1))
        return {e: u[n] + (j - (k - 1) / 2) * s for j, (_, e) in enumerate(others)}

    out_port: dict[tuple[str, str], float] = {}
    in_port: dict[tuple[str, str], float] = {}
    for n in connected:
        outs = [(u[chains[e][1]], e) for e in edges if e[0] == n]
        ins = [(u[chains[e][-2]], e) for e in edges if e[1] == n]
        if outs:
            out_port.update(spread(n, outs))
        if ins:
            in_port.update(spread(n, ins))

    def near(n: str) -> float:  # the side of a box facing the previous layer
        k = layer[n]
        return starts[k] + thick[k] / 2 - (box_h if vertical else widths[n]) / 2

    def far(n: str) -> float:
        k = layer[n]
        return starts[k] + thick[k] / 2 + (box_h if vertical else widths[n]) / 2

    routes = []
    for e in edges:
        a, b = e
        path = chains[e]
        # every edge crosses the gap between two layers over the gap's full extent (a box narrower
        # than its column gets a straight stub), so that edges in one gap cross only where their
        # order changes
        pts = [(out_port[e], far(a))]
        ka, kb = layer[a], layer[b]
        if far(a) < starts[ka] + thick[ka] - 0.5:
            pts.append((out_port[e], starts[ka] + thick[ka]))
        for d in path[1:-1]:
            k = layer_all[d]
            pts += [(u[d], starts[k]), (u[d], starts[k] + thick[k])]
        end_uv = (in_port[e], near(b))
        if starts[kb] < end_uv[1] - st.head_len - 0.5:
            pts.append((end_uv[0], starts[kb]))
        pts.append((end_uv[0], end_uv[1] - st.head_len + 0.5))
        xy_pts = [xy(*p) for p in pts]
        segs = [f"M{_f(xy_pts[0][0])} {_f(xy_pts[0][1])}"]
        for (u0, v0), (u1, v1) in zip(pts, pts[1:]):
            x1, y1 = xy(u1, v1)
            if abs(u0 - u1) < 1e-9 or abs(v1 - v0) < 1e-9:
                segs.append(f"L{_f(x1)} {_f(y1)}")
            else:
                k = (v1 - v0) / 2
                c1, c2 = xy(u0, v0 + k), xy(u1, v1 - k)
                segs.append(f"C{_f(c1[0])} {_f(c1[1])} {_f(c2[0])} {_f(c2[1])} {_f(x1)} {_f(y1)}")
        tip = xy(*end_uv)
        b1 = xy(end_uv[0] - st.head_half, end_uv[1] - st.head_len)
        b2 = xy(end_uv[0] + st.head_half, end_uv[1] - st.head_len)
        head = f"M{_f(tip[0])} {_f(tip[1])}L{_f(b1[0])} {_f(b1[1])}L{_f(b2[0])} {_f(b2[1])}Z"
        routes.append(Route(a, b, "".join(segs), head, xy_pts + [tip]))

    real_rows = [[n for n in row if not n.startswith("\0")] for row in rows]
    return Layout(width, height, boxes, routes, real_rows, isolated, fs, "down" if vertical else "right",
                  crossings=best_c, dummies=len(layer_all) - len(layer))


def _f(v: float) -> str:
    s = f"{v:.1f}"
    return s.removesuffix(".0")


# ----- SVG


@dataclass
class NodeInfo:
    label: str  # plain text
    href: str | None
    title: str  # accessible name
    members: tuple[NodeInfo, ...] = ()  # one per line in a composite box


@dataclass
class EdgeInfo:
    source: str
    target: str
    href: str | None
    title: str  # accessible name
    chain: bool = False
    pending: bool = False  # not yet verified: drawn faintly


def render_svg(lay: Layout, nodes: dict[str, NodeInfo], edges: list[EdgeInfo], svg_id: str,
               title: str, desc: str) -> str:
    """The diagram as an inline ``<svg>`` element (HTML-safe; styled by the site's CSS)."""
    info = {(e.source, e.target): e for e in edges}
    w, h = _f(lay.width), _f(lay.height)
    out = [f'<svg class="dag-svg" id="{svg_id}" viewBox="0 0 {w} {h}" width="{w}" height="{h}" '
           f'role="group" aria-labelledby="{svg_id}-t {svg_id}-d" style="--dag-w: {w}px">',
           f'<title id="{svg_id}-t">{escape(title)}</title>',
           f'<desc id="{svg_id}-d">{escape(desc)}</desc>',
           '<g class="dag-edges">']
    for r in lay.routes:
        e = info[(r.source, r.target)]
        cls = "dag-edge" + (" dag-chain" if e.chain else "") + (" dag-pending" if e.pending else "")
        inner = (f'<title>{escape(e.title)}</title><path class="dag-hit" data-from="{escape(e.source)}" data-to="{escape(e.target)}" d="{r.path}"/>'
                 f'<path class="dag-line" d="{r.path}"/><path class="dag-head" d="{r.head}"/>')
        if e.href:
            out.append(f'<a class="{cls}" href="{escape(e.href)}" aria-label="{escape(e.title)}">{inner}</a>')
        else:
            out.append(f'<g class="{cls}" role="img" aria-label="{escape(e.title)}">{inner}</g>')
    out.append('</g><g class="dag-nodes">')
    fs = lay.font_size
    for n, b in lay.boxes.items():
        ni = nodes[n]
        lh = fs * 1.25
        y0 = b.y + b.h / 2 - lh * (len(b.lines) - 1) / 2
        spans = "".join(f'<tspan x="{_f(b.x)}" y="{_f(y0 + i * lh)}">{escape(t)}</tspan>'
                        for i, t in enumerate(b.lines))
        cls = "dag-node" + (" dag-isolated" if n in lay.isolated else "")
        rect = (f'<rect x="{_f(b.x - b.w / 2)}" y="{_f(b.y)}" width="{_f(b.w)}" height="{_f(b.h)}" '
                f'rx="5" id="{svg_id}-node-{escape(n)}"/>')
        if ni.members:
            out.append(f'<g class="{cls}" role="group" aria-label="{escape(ni.title)}">{rect}')
            for i, (label, member) in enumerate(zip(b.lines, ni.members, strict=True)):
                line = (f'<text text-anchor="middle" dominant-baseline="central" '
                        f'x="{_f(b.x)}" y="{_f(y0 + i * lh)}">{escape(label)}</text>')
                if member.href:
                    line = (f'<a class="dag-node" href="{escape(member.href)}" '
                            f'aria-label="{escape(member.title)}">{line}</a>')
                out.append(line)
            out.append('</g>')
            continue
        inner = rect + f'<text text-anchor="middle" dominant-baseline="central">{spans}</text>'
        if ni.href:
            out.append(f'<a class="{cls}" href="{escape(ni.href)}" aria-label="{escape(ni.title)}">{inner}</a>')
        else:
            out.append(f'<g class="{cls}" role="img" aria-label="{escape(ni.title)}">{inner}</g>')
    out.append("</g></svg>")
    return "".join(out)
