"""Finite T0 models built from mapping-torus blocks for the Baumslag-Solitar group BS(1,2).

The pieces, all finite posets.

* The crown C: eight points, minima c0..c3 and maxima d0..d3, with d_j above c_j and c_{j+1 mod 4}
  (a finite model of a circle).
* The fence J5: j0 < j1 > j2 < j3 > j4.  Layers are C x {j}, with the product order.
* A block: the layers C x J5 together with a base circle A placed below the two end layers.  A
  point of A lies below a layer point (c, j0) exactly when it lies below phi0(c) in A, and below
  (c, j4) exactly when it lies below phi1(c).  Here phi0 has degree 1 and phi1 degree 2 on the
  circle, the two attaching maps of the mapping torus of x -> x^2.

Two models are produced.

* "block": the standalone 44-point block, A the four-point circle v, p < e, f.
* "higman": 161 points, one point v plus four 40-point layer blocks.  The base circle A_b of block b
  (six points, v < x0 < x1 > x2 < x3 > x4 > v) is the "t-loop" {v} + {(c0, j)} of block b-1, so the
  four blocks are glued cyclically.

For each model the module builds the poset, its code (points relabelled along a linear extension,
row k the bitmask of the points below or equal to point k), and runs checks: order axioms, the
up-set cut of a block into U and V, the down-set cuts of the 161-point model, the Euler
characteristic and the mod-p Betti numbers of the order complex.  Only what these functions
compute is claimed.

Usage: uv run tools/finite_t0_higman_blocks.py --model block|block46|higman [--format json|lean] [-o FILE]
"""

from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from dataclasses import dataclass, field

Point = object

CROWN: list[tuple[str, int]] = [("c", i) for i in range(4)] + [("d", i) for i in range(4)]
LAYERS = range(5)
END_LAYERS = (0, 4)
U_LAYERS = (0, 1, 3, 4)
V_LAYERS = (1, 2, 3)

# Standalone base circle v, p < e, f.
BLOCK_A = ["v", "p", "e", "f"]
PHI0 = {("c", 0): "v", ("d", 0): "e", ("c", 1): "p", ("d", 1): "f",
        ("c", 2): "v", ("d", 2): "v", ("c", 3): "v", ("d", 3): "v"}
PHI1 = {("c", 0): "v", ("d", 0): "e", ("c", 1): "p", ("d", 1): "f",
        ("c", 2): "v", ("d", 2): "e", ("c", 3): "p", ("d", 3): "f"}

# Higman model: the base circle A_b has points 'v', 0..4 (x_k = (c0, j_k) of the previous block);
# phi maps crown points to those points, and `A_BELOW[img]` lists what lies below `img`.
HPHI0 = {("c", 0): "v", ("d", 0): 1, ("c", 1): 2, ("d", 1): 3,
         ("c", 2): "v", ("d", 2): "v", ("c", 3): "v", ("d", 3): "v"}
HPHI1 = {("c", 0): "v", ("d", 0): 1, ("c", 1): 2, ("d", 1): 3,
         ("c", 2): "v", ("d", 2): 1, ("c", 3): 2, ("d", 3): 3}
A_BELOW = {"v": ["v"], 0: ["v", 0], 1: ["v", 0, 1, 2], 2: [2], 3: ["v", 2, 3, 4], 4: ["v", 4]}
A_COVERS = {("v", 0), ("v", 1), ("v", 3), ("v", 4), (0, 1), (2, 1), (2, 3), (4, 3)}
A_PTS = ["v", 0, 1, 2, 3, 4]


def crown_le(x: tuple[str, int], y: tuple[str, int]) -> bool:
    return x == y or (x[0] == "c" and y[0] == "d" and x[1] in (y[1], (y[1] + 1) % 4))


def fence_le(i: int, j: int) -> bool:
    return i == j or (i % 2 == 0 and abs(i - j) == 1)


@dataclass
class Poset:
    """Points with original indices and the full order relation `rel[i][j]` meaning i <= j."""

    points: list[Point]
    rel: list[list[bool]]
    index: dict[Point, int] = field(init=False)

    def __post_init__(self) -> None:
        self.index = {p: k for k, p in enumerate(self.points)}

    @property
    def n(self) -> int:
        return len(self.points)

    def le(self, i: int, j: int) -> bool:
        return self.rel[i][j]


def _closure(rel: list[list[bool]]) -> None:
    n = len(rel)
    for k in range(n):
        rk = rel[k]
        for i in range(n):
            if rel[i][k]:
                ri = rel[i]
                for j in range(n):
                    if rk[j]:
                        ri[j] = True


def build_block() -> Poset:
    """The standalone 44-point block (points ('A', a) then ('L', c, j) for j, then c)."""
    def a_le(x: str, y: str) -> bool:
        return x == y or (x in "vp" and y in "ef")

    pts: list[Point] = [("A", a) for a in BLOCK_A] + [("L", c, j) for j in LAYERS for c in CROWN]

    def le0(x: tuple, y: tuple) -> bool:
        if x == y:
            return True
        if x[0] == "A" and y[0] == "A":
            return a_le(x[1], y[1])
        if x[0] == "L" and y[0] == "L":
            return crown_le(x[1], y[1]) and fence_le(x[2], y[2])
        if x[0] == "A" and y[0] == "L" and y[2] in END_LAYERS:
            return a_le(x[1], (PHI0 if y[2] == 0 else PHI1)[y[1]])
        return False

    rel = [[le0(p, q) for q in pts] for p in pts]
    _closure(rel)
    return Poset(pts, rel)


def higman_a(b: int, k: int | str) -> Point:
    """Point k ('v' or 0..4) of the base circle A_b: (c0, j_k) of block b-1."""
    return "v" if k == "v" else ((b - 1) % 4, ("c", 0), k)


def build_higman() -> Poset:
    """The 161-point model: point 'v' then (b, c, j) for b, j, c."""
    pts: list[Point] = ["v"] + [(b, c, j) for b in range(4) for j in LAYERS for c in CROWN]
    idx = {p: k for k, p in enumerate(pts)}
    n = len(pts)
    rel = [[i == j for j in range(n)] for i in range(n)]
    for b in range(4):
        for c in CROWN:
            for j in LAYERS:
                x = idx[(b, c, j)]
                for c2 in CROWN:
                    for j2 in LAYERS:
                        if crown_le(c, c2) and fence_le(j, j2):
                            rel[x][idx[(b, c2, j2)]] = True
                if j in END_LAYERS:
                    img = (HPHI0 if j == 0 else HPHI1)[c]
                    for k in A_BELOW[img]:
                        rel[idx[higman_a(b, k)]][x] = True
    _closure(rel)
    return Poset(pts, rel)


# ---------------------------------------------------------------- codes


@dataclass
class Code:
    """Poset relabelled along a linear extension; `rows[k]` = bitmask of points <= point k."""

    rows: list[int]
    labels: list[str]
    pos: dict[Point, int]  # original point -> code position


def encode(P: Poset) -> Code:
    """Sort by number of points below (stable on the original index order), then take rows."""
    n = P.n
    below = [sum(P.le(j, i) for j in range(n)) for i in range(n)]
    order = sorted(range(n), key=lambda i: below[i])
    place = {x: k for k, x in enumerate(order)}
    rows = [sum(1 << place[y] for y in range(n) if P.le(y, x)) for x in order]
    labels = [str(P.points[x]) for x in order]
    return Code(rows, labels, {P.points[x]: k for k, x in enumerate(order)})


def rows_digest(rows: list[int]) -> str:
    import hashlib

    return hashlib.sha256(json.dumps(rows).encode()).hexdigest()


# ---------------------------------------------------------------- index sets


def block_sets(P: Poset) -> dict[str, set[int]]:
    """Index sets (original indices) of the standalone block: A, U, V and the crown layers."""
    ix = P.index
    A = {ix[("A", a)] for a in BLOCK_A}
    layer = {j: {ix[("L", c, j)] for c in CROWN} for j in LAYERS}
    return {"A": A, "U": A | set().union(*(layer[j] for j in U_LAYERS)),
            "V": set().union(*(layer[j] for j in V_LAYERS)), **{f"L{j}": layer[j] for j in LAYERS}}


def higman_circle(P: Poset, b: int) -> set[int]:
    return {P.index[higman_a(b, k)] for k in A_PTS}


def higman_layer(P: Poset, b: int, j: int) -> set[int]:
    return {P.index[(b, c, j)] for c in CROWN}


def higman_block(P: Poset, b: int) -> set[int]:
    """v, the 40 layer points of block b, and A_b."""
    s = {0} | set().union(*(higman_layer(P, b, j) for j in LAYERS))
    return s | {P.index[higman_a(b, k)] for k in range(5)}


def higman_sets(P: Poset, b: int) -> dict[str, set[int]]:
    A = higman_circle(P, b)
    return {"A": A,
            "U": A | set().union(*(higman_layer(P, b, j) for j in U_LAYERS)),
            "V": set().union(*(higman_layer(P, b, j) for j in V_LAYERS))}


# ---------------------------------------------------------------- checks


def is_partial_order(P: Poset) -> bool:
    n = P.n
    refl = all(P.le(i, i) for i in range(n))
    anti = all(i == j or not (P.le(i, j) and P.le(j, i)) for i in range(n) for j in range(n))
    trans = all(P.le(i, k) for i in range(n) for j in range(n) if P.le(i, j)
                for k in range(n) if P.le(j, k))
    return refl and anti and trans


def code_is_valid(rows: list[int]) -> bool:
    """Lower triangular, reflexive and down-closed (a row's points have their rows inside it)."""
    n = len(rows)
    for k, r in enumerate(rows):
        if r >> (k + 1) or not r >> k & 1:
            return False
        m = r
        while m:
            low = m & -m
            if rows[low.bit_length() - 1] & ~r:
                return False
            m ^= low
    return n > 0


def is_down(P: Poset, S: set[int]) -> bool:
    return all(i in S for j in S for i in range(P.n) if P.le(i, j))


def is_up(P: Poset, S: set[int], within: set[int] | None = None) -> bool:
    universe = range(P.n) if within is None else within
    return all(j in S for i in S for j in universe if P.le(i, j))


def dismantle_onto(P: Poset, S: set[int], T: set[int]) -> set[int]:
    """Remove beat points (unique minimal strict upper or maximal strict lower bound) outside T."""
    S = set(S)
    changed = True
    while changed:
        changed = False
        for x in sorted(S - T):
            lo = [y for y in S if y != x and P.le(y, x)]
            hi = [y for y in S if y != x and P.le(x, y)]
            if (lo and any(all(P.le(z, m) for z in lo) for m in lo)) or (
                    hi and any(all(P.le(m, z) for z in hi) for m in hi)):
                S.remove(x)
                changed = True
    return S


def hnn_cut(P: Poset, whole: set[int], sets: dict[str, set[int]], layer) -> dict[str, bool]:
    """The up-set cut of a block: U, V up-sets covering it, U & V two unrelated crowns, and the
    dismantlings U -> A, V -> middle layer.  `layer(j)` gives the index set of C x {j}."""
    U, V, A = sets["U"], sets["V"], sets["A"]
    inter, l1, l3 = U & V, layer(1), layer(3)
    return {
        "U_up": is_up(P, U, whole),
        "V_up": is_up(P, V, whole),
        "cover": (U | V) == whole,
        "intersection": inter == l1 | l3 and not (l1 & l3),
        "crowns_unrelated": not any(P.le(i, j) or P.le(j, i) for i in l1 for j in l3),
        "U_dismantles_to_A": dismantle_onto(P, U, A) == A,
        "V_dismantles_to_layer2": dismantle_onto(P, V, layer(2)) == layer(2),
    }


def block_cut_checks(P: Poset) -> dict[str, bool]:
    s = block_sets(P)
    return hnn_cut(P, set(range(P.n)), s, lambda j: s[f"L{j}"])


def higman_cut_checks(P: Poset) -> dict[str, bool]:
    """Block cuts for each block, and the down-set cuts of the whole model."""
    out: dict[str, bool] = {}
    blocks = [higman_block(P, b) for b in range(4)]
    for b in range(4):
        for name, ok in hnn_cut(P, blocks[b], higman_sets(P, b),
                                lambda j, b=b: higman_layer(P, b, j)).items():
            out[f"block{b}_{name}"] = ok
        out[f"block{b}_down"] = is_down(P, blocks[b])
        out[f"block{b}_size"] = len(blocks[b]) == 46
    XA, XB = blocks[0] | blocks[1], blocks[2] | blocks[3]
    out["top_down"] = is_down(P, XA) and is_down(P, XB)
    out["top_cover"] = len(XA | XB) == P.n
    out["top_intersection"] = XA & XB == higman_circle(P, 0) | higman_circle(P, 2)
    out["middle_intersection"] = blocks[0] & blocks[1] == higman_circle(P, 1)
    out["A_shape"] = all(
        {(k, m) for k in A_PTS for m in A_PTS
         if k != m and P.le(P.index[higman_a(b, k)], P.index[higman_a(b, m)])} == A_COVERS
        for b in range(4))
    return out


# ---------------------------------------------------------------- order complex


def chains(P: Poset) -> list[tuple[int, ...]]:
    """All nonempty chains (strictly increasing tuples), by size."""
    n = P.n
    ups = [[j for j in range(n) if j != i and P.le(i, j)] for i in range(n)]
    out = [(i,) for i in range(n)]
    frontier = out[:]
    while frontier:
        new = [c + (j,) for c in frontier for j in ups[c[-1]]]
        out += new
        frontier = new
    return out


def euler_characteristic(ch: list[tuple[int, ...]]) -> int:
    cnt = Counter(len(c) for c in ch)
    return sum((-1) ** (k - 1) * v for k, v in cnt.items())


def _rank_mod(rows: list[dict[int, int]], p: int) -> int:
    pivots: dict[int, dict[int, int]] = {}
    rank = 0
    for r in rows:
        r = {k: v % p for k, v in r.items() if v % p}
        while r:
            k = max(r)
            if k in pivots:
                q = pivots[k]
                f = r[k] * pow(q[k], -1, p) % p
                for kk, vv in q.items():
                    nv = (r.get(kk, 0) - f * vv) % p
                    if nv:
                        r[kk] = nv
                    else:
                        r.pop(kk, None)
            else:
                pivots[k] = r
                rank += 1
                break
    return rank


def betti_numbers(ch: list[tuple[int, ...]], p: int) -> list[int]:
    """Betti numbers over F_p of the order complex, from its chains."""
    by: dict[int, list[tuple[int, ...]]] = {}
    for c in ch:
        by.setdefault(len(c), []).append(c)
    index = {k: {c: i for i, c in enumerate(v)} for k, v in by.items()}
    ranks: dict[int, int] = {}
    for k in by:
        if k > 1:
            ranks[k] = _rank_mod(
                [{index[k - 1][c[:i] + c[i + 1:]]: (-1) ** i for i in range(k)} for c in by[k]], p)
    return [len(by[k]) - ranks.get(k, 0) - ranks.get(k + 1, 0) for k in sorted(by)]


# ---------------------------------------------------------------- output


def lean_literal(rows: list[int], width: int = 100) -> str:
    """`⟨[r0, r1, ...], by decide +kernel⟩`, wrapped at `width` characters per line."""
    items = [str(r) for r in rows]
    lines: list[str] = []
    cur = "⟨["
    for i, it in enumerate(items):
        piece = it + (", " if i < len(items) - 1 else "")
        if len(cur) + len(piece.rstrip()) > width - 1 and cur.strip():
            lines.append(cur.rstrip())
            cur = "  "
        cur += piece
    return "\n".join(lines + [cur + "], by decide +kernel⟩"])


def model(name: str) -> tuple[Poset, Code, dict[str, list[int]]]:
    """Poset, code and the named index sets (as sorted code positions).

    "block46" is block 0 of the 161-point model with the induced order (46 points: v, the 40
    layer points and the five other points of A_0); its code is `blockCode` of
    `lean/TopologyByExample/Wip/FiniteT0FullHigmanAsphericalBlockData.lean`.
    """
    if name == "block":
        P = build_block()
        raw = block_sets(P)
    elif name == "higman":
        P = build_higman()
        raw = {"v": {0}}
        for b in range(4):
            raw[f"A{b}"] = higman_circle(P, b)
            raw[f"U{b}"] = higman_sets(P, b)["U"]
            raw[f"V{b}"] = higman_sets(P, b)["V"]
            for j in LAYERS:
                raw[f"B{b}L{j}"] = higman_layer(P, b, j)
    elif name == "block46":
        H = build_higman()
        keep = sorted(higman_block(H, 0))
        P = Poset([H.points[i] for i in keep], [[H.le(i, j) for j in keep] for i in keep])
        sub = {x: k for k, x in enumerate(keep)}
        raw = {k: {sub[i] for i in v} for k, v in higman_sets(H, 0).items()}
        for j in LAYERS:
            raw[f"L{j}"] = {sub[i] for i in higman_layer(H, 0, j)}
    else:
        raise ValueError(name)
    code = encode(P)
    return P, code, {k: sorted(code.pos[P.points[i]] for i in v) for k, v in raw.items()}


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--model", choices=["block", "block46", "higman"], required=True)
    ap.add_argument("--format", choices=["json", "lean"], default="json")
    ap.add_argument("-o", "--out")
    a = ap.parse_args(argv)
    _, code, sets = model(a.model)
    if a.format == "json":
        text = json.dumps({"n": len(code.rows), "rows": code.rows, "labels": code.labels,
                           "sets": sets})
    else:
        text = "".join(f"-- {k}: {v}\n" for k, v in sets.items()) + lean_literal(code.rows)
    if a.out:
        with open(a.out, "w") as f:
            f.write(text + "\n")
    else:
        print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
