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
import textwrap
from pathlib import Path
from collections import Counter
from dataclasses import dataclass, field
from fractions import Fraction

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


# ---------------------------------------------------------------- asphericity data (parcel O4)
#
# Above block level the proof works in the OPPOSITE order (down sets of the model open), coded
# as `hopCode`.  The pieces are codes too, each with order embeddings into the next level:
#   circle6 (A_1)  ->  blockOp (block 0)  ->  xa (blocks 0, 1)  ->  hop (all four blocks),
# and circle6 -> wedge (A_0 + A_2) -> hop.  Edge labellings with values in BS(1, 2) (blockOp,
# as words), in Triple (xa), in Higman's amalgam (hop), in the free group F2 (wedge) and in Z
# (circle6) are emitted as packed tables of value codes; the Lean side checks every relation.

Aff = tuple[int, Fraction]


def _aff_mul(a: Aff, b: Aff) -> Aff:
    """(a * b)(x) = a(b(x)) for a = (k, q) : x -> 2^k x + q."""
    return (a[0] + b[0], a[1] + Fraction(2) ** a[0] * b[1])


def _aff_inv(a: Aff) -> Aff:
    return (-a[0], -(Fraction(2) ** (-a[0])) * a[1])


AFF_ONE: Aff = (0, Fraction(0))
AFF_B: Aff = (0, Fraction(1))      # b : x -> x + 1
AFF_S: Aff = (1, Fraction(0))      # s : x -> 2x


def opposite(P: Poset) -> Poset:
    return Poset(P.points, [[P.le(j, i) for j in range(P.n)] for i in range(P.n)])


def subposet(P: Poset, keep) -> Poset:
    keep = sorted(keep)
    return Poset([P.points[i] for i in keep], [[P.le(i, j) for j in keep] for i in keep])


def shift(p: Point, k: int) -> Point:
    """The point of block b + k corresponding to a point of block b (v is fixed)."""
    if p == "v":
        return p
    b, c, j = p
    return ((b + k) % 4, c, j)


def block_cocycle_h() -> dict[tuple[Point, Point], Aff]:
    """An affine cocycle on block 0 of the model, in the order of the model (pairs x < y): the
    base circle carries the translation by one on (x2, x1), the crown layers the translation by
    `eps` on (c0, d3), and the attaching maps are solved for (as in parcel O3)."""
    H = build_higman()
    B = subposet(H, higman_block(H, 0))
    ix = B.index

    def kind(p):
        if p == "v":
            return ("A", "v")
        b, c, j = p
        return ("A", j) if b == 3 else ("L", c, j)

    def lam_a(x, y):
        return AFF_B if (x, y) == (2, 1) else AFF_ONE

    cut_c = (("c", 0), ("d", 3))

    def lam_c(c, c2, eps):
        return (0, Fraction(eps)) if (c, c2) == cut_c else AFF_ONE

    phis = {0: HPHI0, 4: HPHI1}
    loop = [("c", 0), ("d", 0), ("c", 1), ("d", 1), ("c", 2), ("d", 2), ("c", 3), ("d", 3),
            ("c", 0)]

    def solve(end, eps):
        phi = phis[end]
        for k in range(-3, 4):
            th = {("c", 0): (k, Fraction(0))}
            for a, b in zip(loop, loop[1:]):
                if crown_le(a, b):
                    nb = _aff_mul(_aff_mul(_aff_inv(lam_a(phi[a], phi[b])), th[a]),
                                  lam_c(a, b, eps))
                else:
                    nb = _aff_mul(_aff_mul(lam_a(phi[b], phi[a]), th[a]),
                                  _aff_inv(lam_c(b, a, eps)))
                if b in th:
                    if nb == th[b]:
                        return th
                    break
                th[b] = nb
        return None

    for eps in (1, -1, 2, -2, Fraction(1, 2), Fraction(-1, 2)):
        t0, t4 = solve(0, eps), solve(4, eps)
        if t0 and t4:
            break
    th = {0: t0, 1: t0, 3: t4, 4: t4}
    ph = {0: phis[0], 1: phis[0], 3: phis[4], 4: phis[4]}
    out = {}
    for p in B.points:
        for q in B.points:
            if p == q or not B.le(ix[p], ix[q]):
                continue
            kp, kq = kind(p), kind(q)
            if kp[0] == "A" and kq[0] == "A":
                val = lam_a(kp[1], kq[1])
            elif kp[0] == "L" and kq[0] == "L":
                val = lam_c(kp[1], kq[1], eps)
            else:
                c, j = kq[1], kq[2]
                val = _aff_mul(lam_a(kp[1], ph[j][c]), th[j][c])
            out[p, q] = val
    return out


def _check_cocycle(rows: list[int], lab, mul=_aff_mul) -> bool:
    n = len(rows)
    lt = lambda a, b: a != b and rows[b] >> a & 1
    return all(mul(lab[a, b], lab[b, c]) == lab[a, c]
               for a in range(n) for b in range(n) if lt(a, b) for c in range(n) if lt(b, c))


def aff_word(v: Aff) -> list[int]:
    """A BS(1, 2) word (letters 0, 1 = b^±1 and 2, 3 = s^±1) for x -> 2^k x + p/2^m:
    s^-m b^p s^(m + k), freely reduced."""
    k, q = v
    m = 0
    while (q * 2 ** m).denominator != 1:
        m += 1
    p = int(q * 2 ** m)
    w = [3] * m + ([0] * p if p >= 0 else [1] * -p)
    e = m + k
    w += [2] * e if e >= 0 else [3] * -e
    out: list[int] = []
    for x in w:
        if out and out[-1] ^ 1 == x:
            out.pop()
        else:
            out.append(x)
    return out


def eval_aff_word(w: list[int]) -> Aff:
    gens = {0: AFF_B, 1: _aff_inv(AFF_B), 2: AFF_S, 3: _aff_inv(AFF_S)}
    r = AFF_ONE
    for x in w:
        r = _aff_mul(r, gens[x])
    return r


@dataclass
class Emb:
    """An order embedding of codes as a label table, with its inverse table and image mask."""

    fwd: list[int]
    inv: list[int]
    mask: int


def _emb(src: Code, dst: Code, f) -> Emb:
    fwd = [dst.pos[f(p)] for p in _points(src)]
    inv = [0] * len(dst.rows)
    for a, y in enumerate(fwd):
        inv[y] = a
    assert all(((src.rows[b] >> a) & 1) == ((dst.rows[fwd[b]] >> fwd[a]) & 1)
               for a in range(len(fwd)) for b in range(len(fwd)))
    return Emb(fwd, inv, sum(1 << y for y in fwd))


def _points(c: Code) -> list[Point]:
    pts = [None] * len(c.rows)
    for p, k in c.pos.items():
        pts[k] = p
    return pts


def _ups(rows: list[int]) -> list[int]:
    n = len(rows)
    return [sum(1 << j for j in range(n) if rows[j] >> i & 1) for i in range(n)]


def _dismantle(rows: list[int], s: int, t: int) -> list[tuple[int, int]]:
    """Beat-point removals (x, y) from mask s down to mask t, in the format of
    `Code.checkDismantle` (y the unique strict neighbour of x in the current set)."""
    n = len(rows)
    le = lambda a, b: rows[b] >> a & 1
    out = []
    changed = True
    while changed and s != t:
        changed = False
        for x in range(n):
            if not (s >> x & 1) or (t >> x & 1):
                continue
            cur = [y for y in range(n) if s >> y & 1 and y != x]
            lo = [y for y in cur if le(y, x)]
            hi = [y for y in cur if le(x, y)]
            m = next((y for y in lo if all(le(z, y) for z in lo)), None)
            if m is None:
                m = next((y for y in hi if all(le(y, z) for z in hi)), None)
            if m is not None:
                out.append((x, m))
                s ^= 1 << x
                changed = True
                break
    assert s == t, "no dismantling found"
    return out


def _pack(table: dict[tuple[int, int], int], n: int, width: int) -> list[int]:
    """One numeral per x: the code of (x, y) in the field of `width` bits at position y."""
    rows = [0] * n
    for (x, y), k in table.items():
        assert 0 <= k < 2 ** width
        rows[x] |= k << (width * y)
    return rows


def _edges(rows: list[int]) -> list[tuple[int, int]]:
    n = len(rows)
    return [(a, b) for b in range(n) for a in range(b) if rows[b] >> a & 1]


def aspherical_data() -> dict:
    """All codes, embeddings, labellings and dismantlings used by the asphericity proof."""
    H = build_higman()
    hcode = encode(H)
    Hop = opposite(H)
    blocks = [higman_block(H, b) for b in range(4)]
    codes = {
        "higmanBlocks": hcode,
        "hop": encode(Hop),
        "xa": encode(subposet(Hop, blocks[0] | blocks[1])),
        "blockOp": encode(subposet(Hop, blocks[0])),
        "block": encode(subposet(H, blocks[0])),
        "circle6": encode(subposet(Hop, higman_circle(H, 1))),
        "wedge": encode(subposet(Hop, higman_circle(H, 0) | higman_circle(H, 2))),
    }
    c = codes
    embs = {
        "blockXA0": _emb(c["blockOp"], c["xa"], lambda p: p),
        "blockXA1": _emb(c["blockOp"], c["xa"], lambda p: shift(p, 1)),
        "xaHopA": _emb(c["xa"], c["hop"], lambda p: p),
        "xaHopB": _emb(c["xa"], c["hop"], lambda p: shift(p, 2)),
        "circleXA": _emb(c["circle6"], c["xa"], lambda p: p),
        "circleWedge0": _emb(c["circle6"], c["wedge"], lambda p: shift(p, 3)),
        "circleWedge1": _emb(c["circle6"], c["wedge"], lambda p: shift(p, 1)),
        "wedgeHop": _emb(c["wedge"], c["hop"], lambda p: p),
    }
    # anti-isomorphisms: the same points, opposite orders
    anti = {"blockOpAnti": [c["block"].pos[p] for p in _points(c["blockOp"])],
            "hopAnti": [c["higmanBlocks"].pos[p] for p in _points(c["hop"])]}
    v = {k: code.pos["v"] for k, code in c.items()}

    # --- the BS(1, 2) cocycle on blockOp: reverse the block cocycle, then gauge by s^-1 on the
    # points x2, x3, x4 of the t-loop so that the t-loop carries s^-1 where A carries b^-1.
    lam_h = block_cocycle_h()
    bo = c["blockOp"]
    bpts = _points(bo)
    g = {p: AFF_ONE for p in bpts}
    for k in (2, 3, 4):
        g[(0, ("c", 0), k)] = _aff_inv(AFF_S)
    lam = {}
    for a, b in _edges(bo.rows):
        pa, pb = bpts[a], bpts[b]
        lam[a, b] = _aff_mul(_aff_mul(_aff_inv(g[pa]), _aff_inv(lam_h[pb, pa])), g[pb])
    assert _check_cocycle(bo.rows, lam)
    vals = [AFF_ONE] + sorted(set(lam.values()) - {AFF_ONE})
    words = [aff_word(x) for x in vals]
    assert [eval_aff_word(w) for w in words] == vals
    lab_blk = {e: vals.index(x) for e, x in lam.items()}
    i_b_inv, i_s_inv = vals.index(_aff_inv(AFF_B)), vals.index(_aff_inv(AFF_S))

    # --- Triple-valued labelling of xa: code 2 * (BS value index) + side
    xa, e0, e1 = c["xa"], embs["blockXA0"], embs["blockXA1"]
    lab_xa = {}
    for x, y in _edges(xa.rows):
        if e0.mask >> x & 1 and e0.mask >> y & 1:
            lab_xa[x, y] = 2 * lab_blk[e0.inv[x], e0.inv[y]]
        else:
            lab_xa[x, y] = 2 * lab_blk[e1.inv[x], e1.inv[y]] + 1
    # --- Higman-valued labelling of hop: code 2 * (xa code) + side
    hop, eA, eB = c["hop"], embs["xaHopA"], embs["xaHopB"]
    lab_hop = {}
    for x, y in _edges(hop.rows):
        if eA.mask >> x & 1 and eA.mask >> y & 1:
            lab_hop[x, y] = 2 * lab_xa[eA.inv[x], eA.inv[y]]
        else:
            lab_hop[x, y] = 2 * lab_xa[eB.inv[x], eB.inv[y]] + 1
    # --- Z-valued labelling of circle6 (exponents of the circle generator, offset by one:
    # code n + 1), and F2-valued labelling of the wedge (code 3 * side + n + 1)
    cc = c["circle6"]
    cpts = _points(cc)
    lab_circ = {}
    for a, b in _edges(cc.rows):
        w = words[lab_blk[embs_inv(embs, "blockXA0", embs["circleXA"].fwd[a]),
                          embs_inv(embs, "blockXA0", embs["circleXA"].fwd[b])]]
        # on the t-loop the BS values are powers of s
        assert all(x in (2, 3) for x in w)
        lab_circ[a, b] = 1 + w.count(2) - w.count(3)
    we = c["wedge"]
    lab_wedge = {}
    for x, y in _edges(we.rows):
        for side, name in ((0, "circleWedge0"), (1, "circleWedge1")):
            em = embs[name]
            if em.mask >> x & 1 and em.mask >> y & 1:
                lab_wedge[x, y] = 3 * side + lab_circ[em.inv[x], em.inv[y]]
    assert len(lab_wedge) == len(_edges(we.rows))

    # --- dismantlings: circle6 onto a four-point circle, the wedge onto two of them
    circ_full = (1 << len(cc.rows)) - 1
    circ_core = _core_keeping(cc.rows, circ_full, v["circle6"])
    wedge_full = (1 << len(we.rows)) - 1
    wedge_core = _core_keeping(we.rows, wedge_full, v["wedge"])
    return {
        "codes": c, "embs": embs, "anti": anti, "v": v,
        "bsVals": vals, "bsWords": words, "labBlock": lab_blk, "labXA": lab_xa,
        "labHop": lab_hop, "labCircle": lab_circ, "labWedge": lab_wedge,
        "bInv": i_b_inv, "sInv": i_s_inv,
        "circleCore": circ_core, "wedgeCore": wedge_core,
        "circleDismantle": _dismantle(cc.rows, circ_full, circ_core),
        "wedgeDismantle": _dismantle(we.rows, wedge_full, wedge_core),
    }


def embs_inv(embs: dict[str, Emb], name: str, y: int) -> int:
    return embs[name].inv[y]


def _core_keeping(rows: list[int], s: int, keep: int) -> int:
    """Remove beat points other than `keep` greedily (lowest label first) until none is left."""
    n = len(rows)
    le = lambda a, b: rows[b] >> a & 1
    changed = True
    while changed:
        changed = False
        for x in range(n):
            if not (s >> x & 1) or x == keep:
                continue
            cur = [y for y in range(n) if s >> y & 1 and y != x]
            lo = [y for y in cur if le(y, x)]
            hi = [y for y in cur if le(x, y)]
            if any(all(le(z, y) for z in lo) for y in lo) or \
                    any(all(le(y, z) for z in hi) for y in hi):
                s ^= 1 << x
                changed = True
                break
    return s


def _trivial_tree(rows: list[int], lab, trivial, root: int):
    """A BFS spanning tree of the comparability graph through edges with trivial label."""
    import finite_t0_pi1_certificates as L

    n = len(rows)
    lt = lambda a, b: a != b and rows[b] >> a & 1
    parent, depth = [0] * n, [-1] * n
    depth[root] = 0
    queue = [root]
    for x in queue:
        for y in range(n):
            if depth[y] < 0 and ((lt(x, y) and lab[x, y] == trivial) or
                                 (lt(y, x) and lab[y, x] == trivial)):
                depth[y], parent[y] = depth[x] + 1, x
                queue.append(y)
    assert min(depth) >= 0, "the trivially labelled edges do not span"
    return L.TreeData(root, parent, depth)


def edge_certificate(rows: list[int], lab, trivial, root: int, target, mul, inv, one, want):
    """The edge-path presentation of a code for a spanning tree of trivially labelled edges, a
    derivation and a Tietze certificate to `target`, with the matching of generators chosen
    so that the holonomy (product of labels along the backward images) of the target's
    generators is `want`."""
    import itertools
    import finite_t0_group_certificates as gc
    import finite_t0_pi1_certificates as L

    order = tuple(rows)
    tree = _trivial_tree(rows, lab, trivial, root)
    assert L.check_tree(order, tree)
    pres = L.edge_pres(order, tree)
    sim = L.simplify(pres)
    edges = L.edge_list(order)

    def hol(w):
        r = one
        for x in w:
            val = lab[edges[x // 2]]
            r = mul(r, val if x % 2 == 0 else inv(val))
        return r

    raw = L.raw_relators(sim)
    tr = [L.cyclic_reduce(gc.free_reduce(q))[0] for q in target.rels]
    k = len(sim.kept)
    assert k == target.gens
    for perm in itertools.permutations(range(k)):
        for signs in itertools.product((0, 1), repeat=k):
            m = L.letter_map(sim, perm, signs)
            mapped = [L.map_word(w, m) for w in raw]
            if not (all(L.match_word(w, tr) is not None for w in mapped) and
                    all(L.match_word(q, mapped) is not None for q in tr)):
                continue
            t, claims = L.tietze(sim, target, m)
            if [hol(w) for w in t.bwd] != want:
                continue
            d, flat = sim.deriv.pruned(claims)
            nb = len(t.bwd_rels)
            t = L.Tietze(t.fwd, t.bwd, t.fwd_rels, flat[:nb], flat[nb:], t.bwd_back)
            assert gc.check_derivation(d) and L.check_tietze(d, target, t)
            return {"order": order, "tree": tree, "pres": pres, "deriv": d, "tietze": t}
    raise ValueError("no matching with the wanted holonomy")


LEAN_HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# {title}

Generated by `tools/finite_t0_higman_blocks.py --aspherical-lean`; do not edit by hand.

{body}

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanAspherical

{opens}
"""

LEAN_FOOTER = "end TopologyByExample.FinitePoset.HigmanAspherical\n"


def _lean_nats(xs) -> str:
    """A list literal of numerals; numerals of more than 64 bits are written with `ofChunks`,
    one entry per line."""
    import finite_t0_group_certificates as gc

    if all(x < 1 << 64 for x in xs):
        return gc.lean_list([str(x) for x in xs], "    ")
    items = [gc.lean_nat(x).replace("\n", "\n    ") for x in xs]
    return "[\n    " + ",\n    ".join(items) + "]"


def _code_decl(name: str, doc: str, rows: list[int]) -> str:
    import finite_t0_group_certificates as gc

    return (f"/-- {doc} -/\ndef {name} : Code :=\n  ⟨{gc.lean_list([str(x) for x in rows])},\n"
            f"    by decide +kernel⟩\n")


def _list_decl(name: str, doc: str, xs) -> str:
    import finite_t0_pi1_certificates as L

    return L.big_decl(f"/-- {doc} -/\ndef {name} : List ℕ :=\n  {_lean_nats(xs)}\n")


def emit_data(d: dict) -> str:
    """The data file `Wip/FiniteT0FullHigmanAsphericalData.lean`."""
    c, e = d["codes"], d["embs"]
    body = textwrap.fill(
        "Codes, order embeddings (label tables with inverse tables and image masks), "
        "anti-isomorphisms, packed edge labellings (value codes) and dismantlings for the proof "
        "that the 161-point finite model of Higman's presentation complex is aspherical. The "
        "proof works in the opposite order of the model (`hopCode`), whose open sets are the "
        "down sets of the model; the pieces are the opposite block `blockOpCode`, the union of "
        "two blocks `xaCode`, the six-point circle `circle6Code` and the wedge of two circles "
        "`wedgeCode`.", 100)
    out = [LEAN_HEADER.format(imports="public import TopologyByExample.Slices.FiniteT0.Code\n"
                              "public import TopologyByExample.Wip.FiniteT0FullGroupCertRep",
                              opens="open TopologyByExample.GroupCert",
                              title="Data for the asphericity of the Higman model", body=body)]
    docs = {
        "higmanBlocks": "The 161-point model of Higman's presentation complex built from four "
                        "Baumslag–Solitar blocks (`tools/finite_t0_higman_blocks.py --model "
                        "higman`).",
        "hop": "The opposite order of `higmanBlocksCode`.",
        "xa": "The union of the blocks `0` and `1`, in the opposite order.",
        "blockOp": "Block `0`, in the opposite order.",
        "circle6": "The six-point circle `A₁`, in the opposite order.",
        "wedge": "The wedge `A₀ ∪ A₂` of two six-point circles, in the opposite order.",
    }
    for k, doc in docs.items():
        out.append(_code_decl(f"{k}Code", doc, c[k].rows))
    for k in ("circle6", "wedge"):
        out.append(_list_decl(f"{k}Ups", f"The up masks of `{k}Code`.", _ups(c[k].rows)))
    for k, em in e.items():
        out.append(_list_decl(k, f"The order embedding `{k}`, as a label table.", em.fwd))
        out.append(_list_decl(f"{k}Inv", f"The inverse table of `{k}`.", em.inv))
        out.append(f"/-- The image of `{k}`. -/\ndef {k}Mask : ℕ := {em.mask}\n")
    for k, t in d["anti"].items():
        out.append(_list_decl(k, "An anti-isomorphism onto the original order, as a label "
                                 "table.", t))
        inv = [0] * len(t)
        for a, y in enumerate(t):
            inv[y] = a
        out.append(_list_decl(f"{k}Inv", f"The inverse table of `{k}`.", inv))
    for k, x in d["v"].items():
        if k != "block":
            out.append(f"/-- The base point of `{k}Code`. -/\ndef {k}V : ℕ := {x}\n")
    import finite_t0_group_certificates as gc

    words = gc.lean_list([gc.lean_word(w) for w in d["bsWords"]], "    ")
    out.append("/-- The values of the labelling of `blockOpCode`, as words in `b` (letters `0`, "
               "`1`) and `s`\n(letters `2`, `3`). -/\n"
               f"def blockOpWords : List (List ℕ) :=\n  {words}\n")
    tabs = {"blockOpTabs": ("blockOp", d["labBlock"], 3),
            "xaTabs": ("xa", d["labXA"], 4),
            "hopTabs": ("hop", d["labHop"], 5),
            "circle6Tabs": ("circle6", d["labCircle"], 2),
            "wedgeTabs": ("wedge", d["labWedge"], 3)}
    for name, (k, lab, w) in tabs.items():
        out.append(_list_decl(name, f"The packed value codes of the labelling of `{k}Code` "
                                    f"({w} bits for each pair).",
                              _pack(lab, len(c[k].rows), w)))
    for k, key in (("circle6", "circleCore"), ("wedge", "wedgeCore")):
        out.append(f"/-- The core of `{k}Code`. -/\ndef {k}CoreMask : ℕ := {d[key]}\n")
    out.append(f"/-- A dismantling of `circle6Code` onto its core. -/\ndef circle6Dismantle : "
               f"List (ℕ × ℕ) :=\n  {gc.lean_list([f'({a}, {b})' for a, b in d['circleDismantle']], '    ')}\n")
    out.append(f"/-- A dismantling of `wedgeCode` onto its core. -/\ndef wedgeDismantle : "
               f"List (ℕ × ℕ) :=\n  {gc.lean_list([f'({a}, {b})' for a, b in d['wedgeDismantle']], '    ')}\n")
    out.append(LEAN_FOOTER)
    return gc.long_line_safe("\n".join(out))


def emit_certificate(name: str, code_name: str, title: str, cert: dict, target_name: str,
                     target_decl: str, imports: list[str]) -> str:
    """A certificate file in the shape of parcel L's generated files, for an existing code."""
    import finite_t0_group_certificates as gc
    import finite_t0_pi1_certificates as L

    p = name
    t = cert["tietze"]
    body = textwrap.fill(
        f"The fundamental group of `{code_name}` is computed from its edge-path presentation "
        f"`{p}Edge` (`Pi1Cert.edgePres`, {cert['pres'].gens} generators and "
        f"{len(cert['pres'].rels)} relators) for the spanning tree `{p}Tree` of edges with "
        f"trivial label; a derivation `{p}Deriv` ({len(cert['deriv'].lemma_targets)} lemmas) "
        f"and a Tietze certificate `{p}Tietze` identify it with `{target_name}`, all checked by "
        f"`decide +kernel`.", 100, break_on_hyphens=False)
    out = [LEAN_HEADER.format(imports="\n".join(f"public import {i}" for i in imports),
                              opens="open TopologyByExample.GroupCert "
                                    "TopologyByExample.GroupCert.Examples Pi1Cert",
                              title=title, body=body)]
    if target_decl:
        out.append(target_decl)
    tr = cert["tree"]
    out.append(f"/-- A spanning tree of edges with trivial label of `{code_name}`. -/\n"
               f"def {p}Tree : TreeData :=\n  ⟨{tr.root},\n  {gc.lean_list([str(x) for x in tr.parent])},\n"
               f"  {gc.lean_list([str(x) for x in tr.depth])}⟩\n\n"
               f"theorem {p}Tree_check : {p}Tree.check {code_name} = true := by decide +kernel\n")
    pairs = gc.lean_list([f"({a}, {b})" for a, b in L.edge_list(cert["order"])], "    ")
    out.append(L.big_decl(f"/-- The strictly comparable pairs of `{code_name}`. -/\n"
                          f"def {p}Pairs : List (ℕ × ℕ) :=\n  {pairs}\n") + "\n"
               f"theorem {p}Pairs_eq : edgeList {code_name} = {p}Pairs := by decide +kernel\n")
    width, bits = L.index_table(cert["order"])
    out.append(L.big_decl(f"/-- The generator indices of `{p}Pairs`, packed. -/\n"
                          f"def {p}Index : IdxTable :=\n  ⟨{width}, {gc.lean_nat(bits)}⟩\n") + "\n"
               f"theorem {p}Index_check : {p}Index.checkFrom {code_name}.n 0 {p}Pairs = true := by\n"
               f"  decide +kernel\n")
    out.append(L.big_decl(
        f"/-- The edge-path presentation of `{code_name}`. -/\n"
        f"def {p}Edge : Pres :=\n  ⟨{cert['pres'].gens}, {L.lean_words(cert['pres'].rels)}⟩\n") + "\n"
        f"theorem {p}Edge_eq : edgePres {code_name} {p}Tree = {p}Edge := by\n"
        f"  rw [edgePres_eq_edgePresT {p}Pairs_eq {p}Index_check {p}Tree_check]\n"
        f"  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)\n")
    out.append(L.big_decl(f"/-- A derivation over `{p}Edge`. -/\ndef {p}Deriv : Derivation :=\n  "
                          f"{gc.lean_derivation(cert['deriv'])}\n") + "\n"
               f"theorem {p}Deriv_check : {p}Deriv.check {p}Edge = true := by decide +kernel\n")
    dc = f"{p}TargetDeriv_check"
    out.append(f"theorem {dc} : (Derivation.ofRels {target_name}).check {target_name} = true := "
               f"by\n  decide +kernel\n")
    out.append(L.big_decl(
        f"/-- A Tietze isomorphism from `{p}Edge` to `{target_name}`. -/\ndef {p}Tietze : Tietze :=\n"
        f"  ⟨{L.lean_words(t.fwd)},\n  {L.lean_words(t.bwd)},\n  {L.lean_factor_lists(t.fwd_rels)},\n"
        f"  {L.lean_factor_lists(t.bwd_rels)},\n  {L.lean_factor_lists(t.fwd_back)},\n"
        f"  {L.lean_factor_lists(t.bwd_back)}⟩\n") + "\n"
        f"theorem {p}Tietze_check :\n"
        f"    {p}Tietze.check {p}Edge {target_name} {p}Deriv (Derivation.ofRels {target_name}) = "
        f"true := by\n  decide +kernel\n")
    out.append(f"/-- The fundamental group of `{code_name}` is presented by `{target_name}`. -/\n"
               f"noncomputable def {p}Pi1 :\n"
               f"    FundamentalGroup {code_name}.Space ({p}Tree.rootPoint {p}Tree_check) ≃* "
               f"{target_name}.Group :=\n"
               f"  (fundamentalGroupMulEquiv {p}Tree {p}Tree_check).trans <|\n"
               f"    (Pres.congrMulEquiv {p}Edge_eq).trans <|\n"
               f"      Tietze.mulEquiv {p}Deriv_check {dc} {p}Tietze_check\n")
    out.append(LEAN_FOOTER)
    return gc.long_line_safe("\n".join(out))


BS_TARGET_DECL = ("/-- The presentation `⟨b, s | s b s⁻¹ b⁻¹ b⁻¹⟩` of `BS(1, 2)` (`b` is generator "
                  "`0`, `s` is\ngenerator `1`). -/\ndef bsPres : Pres := ⟨2, [[2, 0, 3, 1, 1]]⟩\n")


def aspherical_files(d: dict | None = None) -> dict[str, str]:
    """The generated Lean files, by file name."""
    import finite_t0_group_certificates as gc

    d = d or aspherical_data()
    c = d["codes"]
    vals = d["bsVals"]
    lab_blk = {e: vals[i] for e, i in d["labBlock"].items()}
    cb = edge_certificate(c["blockOp"].rows, lab_blk, AFF_ONE, d["v"]["blockOp"],
                          gc.Pres(2, [(2, 0, 3, 1, 1)]), _aff_mul, _aff_inv, AFF_ONE,
                          [AFF_B, AFF_S])
    lab_c = {e: k - 1 for e, k in d["labCircle"].items()}
    cc = edge_certificate(c["circle6"].rows, lab_c, 0, d["v"]["circle6"], gc.Pres(1, []),
                          lambda a, b: a + b, lambda a: -a, 0, [1])
    # the wedge: values in the free group on two letters, as freely reduced tuples of
    # (side, exponent) letters
    def fmul(a, b):
        out = list(a)
        for x in b:
            if out and out[-1][0] == x[0] and out[-1][1] == -x[1]:
                out.pop()
            else:
                out.append(x)
        return tuple(out)

    def finv(a):
        return tuple((sd, -e) for sd, e in reversed(a))

    lab_w = {}
    for e, k in d["labWedge"].items():
        sd, n = divmod(k, 3)
        lab_w[e] = tuple([(sd, 1 if n == 2 else -1)]) if n != 1 else ()
    cw = edge_certificate(c["wedge"].rows, lab_w, (), d["v"]["wedge"], gc.Pres(2, []),
                          fmul, finv, (), [((0, 1),), ((1, 1),)])
    data_imp = "TopologyByExample.Wip.FiniteT0FullHigmanAsphericalData"
    bridge = "TopologyByExample.Wip.FiniteT0FullPi1CertBridge"
    return {
        "FiniteT0FullHigmanAsphericalData.lean": emit_data(d),
        "FiniteT0FullHigmanAsphericalBlockCert.lean": emit_certificate(
            "blockOp", "blockOpCode", "The fundamental group of the opposite block", cb,
            "bsPres", BS_TARGET_DECL, [data_imp, bridge]),
        "FiniteT0FullHigmanAsphericalCircleCert.lean": emit_certificate(
            "circle6", "circle6Code", "The fundamental group of the six-point circle", cc,
            "free1", "", [data_imp, bridge, "TopologyByExample.Wip.FiniteT0FullGroupCertExamples"]),
        "FiniteT0FullHigmanAsphericalWedgeCert.lean": emit_certificate(
            "wedge", "wedgeCode", "The fundamental group of the wedge of two circles", cw,
            "free2", "", [data_imp, bridge, "TopologyByExample.Wip.FiniteT0FullGroupCertExamples"]),
    }


LEAN_WIP = Path(__file__).resolve().parents[1] / "lean" / "TopologyByExample" / "Wip"


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--model", choices=["block", "block46", "higman"])
    ap.add_argument("--format", choices=["json", "lean"], default="json")
    ap.add_argument("-o", "--out")
    ap.add_argument("--aspherical-lean", action="store_true",
                    help="write the generated Lean files of the asphericity proof")
    ap.add_argument("--check", action="store_true",
                    help="with --aspherical-lean: verify that the files are up to date")
    a = ap.parse_args(argv)
    if a.aspherical_lean:
        files = aspherical_files()
        stale = [n for n, t in files.items()
                 if not (LEAN_WIP / n).exists() or (LEAN_WIP / n).read_text() != t]
        if a.check:
            for n in stale:
                print(f"{n} is out of date", file=sys.stderr)
            return 1 if stale else 0
        for n, t in files.items():
            (LEAN_WIP / n).write_text(t)
        return 0
    if not a.model:
        ap.error("--model is required")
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
