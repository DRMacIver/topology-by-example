"""Finite T₀ witnesses for the hard rows of the 32-property study (parcel M3).

The rows are those of `notes/finite-spaces-study/hard-rows.md`: aspherical
spaces whose fundamental group is nonabelian and torsion-free with perfect,
torsion or rationally acyclic homology ("Kan–Thurston rows"), combinations
with a perfect fundamental group containing torsion, and two connected types
with the fixed-point property.

The aspherical models are *graphs of spaces*: vertex spaces and edge spaces
are finite posets, and each edge space E carries two order-preserving maps to
vertex spaces. The poset is the disjoint union of all pieces with e < x
whenever e ∈ E, x lies in a vertex space V and f(e) ≤ x for the map f: E → V.
A chain meets at most one edge space and one vertex space, so the order
complex is the union of the order complexes of the non-Hausdorff mapping
cylinders B(f), glued along the vertex and edge spaces. By McCord and Barmak's
mapping-cylinder lemma each B(f) is a mapping cylinder of |f| up to homotopy,
so the order complex is the realisation of the graph of spaces. When every
piece is aspherical and every edge map injects on π₁, the result is
aspherical (Whitehead; Hatcher, Algebraic Topology, Thm 1B.11) with π₁ the
fundamental group of the graph of groups.

Pieces:

* K: the Higman presentation complex of `finite_poset_constructions` (97
  points); its loop of the generator a is the crown v, p < e, e'.
* Crowns C_{2k} (circles) and their products (tori).
* P = K × C₄ (the product order realises the product).

Homology is computed by the sparse elimination of `finite_t0_acyclic_rows`
(cross-checked there and here against the evaluator's dense code on small
spaces); the evaluator's dense code is used as well where it is fast enough.
The π₁ and asphericity coordinates are declared per witness from the paper
arguments in the note and must agree with whatever the evaluator decides.
The fixed-point property is decided by finite-poset Lefschetz when the space is
rationally acyclic, and refuted by an explicit, checked fixed-point-free map
(a free automorphism of the core composed with the retraction onto the core)
otherwise. Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
from collections.abc import Callable, Sequence
from dataclasses import dataclass, field
from functools import cache
import json
from pathlib import Path
import random
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))

from finite_poset_constructions import (  # noqa: E402
    PRESENTATIONS, build, is_linear_extension, presentation_complex, relabel, restrict,
    sat_fixed_point_free_map,
)
from finite_poset_search import (  # noqa: E402
    PROPERTIES, Order, automorphisms, beat_core, bits, connected_components, covers,
    decoration_values, evaluate, order_complex, upper_sets,
)
from finite_t0_acyclic_rows import higman_points, reduced_homology  # noqa: E402

HIGMAN_RELATORS = PRESENTATIONS["higman"][1]

# The evaluator's automorphism search recurses once per point; the posets here have up to ~1,500 points.
sys.setrecursionlimit(max(sys.getrecursionlimit(), 100_000))

# ---------------------------------------------------------------- named posets


@dataclass
class Piece:
    """A finite poset with named points (`lower[i]` is the principal lower set of i, as a mask)."""
    names: list
    lower: list[int]

    def index(self) -> dict:
        return {nm: i for i, nm in enumerate(self.names)}

    def leq(self, x, y) -> bool:
        idx = self.index()
        return bool(self.lower[idx[y]] >> idx[x] & 1)


def piece_of_order(order: Order, tag) -> Piece:
    return Piece([(tag, i) for i in range(len(order))], list(order))


def crown_piece(k: int, tag) -> Piece:
    """The 2k-point crown: maximum (tag, 'A', i) lies above the minima (tag, 'a', i) and (tag, 'a', i + 1)."""
    names = [(tag, "a", i) for i in range(k)] + [(tag, "A", i) for i in range(k)]
    lower = [1 << i for i in range(k)] + [1 << (k + i) | 1 << i | 1 << ((i + 1) % k) for i in range(k)]
    return Piece(names, lower)


def product_piece(a: Piece, b: Piece, tag) -> Piece:
    m = len(b.names)
    names = [(tag, x, y) for x in a.names for y in b.names]
    lower = [sum(1 << (i * m + j) for i in bits(a.lower[p]) for j in bits(b.lower[q]))
             for p in range(len(a.names)) for q in range(m)]
    return Piece(names, lower)


def higman_piece(tag) -> Piece:
    return piece_of_order(presentation_complex(4, HIGMAN_RELATORS), tag)


def higman_loop(tag) -> dict[str, object]:
    """Names of v, p, e, e' (the loop of the generator a) in `higman_piece(tag)`."""
    return {k: (tag, i) for k, i in higman_points().items()}


# ---------------------------------------------------------------- maps between crowns

def crown_map(k: int, src, l: int, dst, degree: int) -> dict:
    """An order-preserving map C_{2k} → C_{2l} of the given degree (1 or ±2 with k = 2l, or k = l).

    degree 1 with k ≥ l: once around, then back and forth over the edge (a0, A0).
    degree 2 with k = 2l: twice around.
    degree -1 with k = l: the reflection i ↦ -i.
    """
    out = {}
    if degree == 2:
        assert k == 2 * l
        for i in range(k):
            out[(src, "a", i)] = (dst, "a", i % l)
            out[(src, "A", i)] = (dst, "A", i % l)
        return out
    if degree == -1:
        assert k == l
        for i in range(k):
            out[(src, "a", i)] = (dst, "a", (-i) % l)
            out[(src, "A", i)] = (dst, "A", (-i - 1) % l)
        return out
    assert degree == 1 and k >= l
    for i in range(k):
        out[(src, "a", i)] = (dst, "a", i if i < l else 0)
        out[(src, "A", i)] = (dst, "A", i if i < l - 1 else (l - 1 if i == l - 1 else 0))
    # the maximum (A, l-1) lies above a_{l-1} and a_l -> a_0: fine; later maxima above a_0 only.
    return out


def loop_map(src, k: int, target_loop: dict) -> dict:
    """C_{2k} → the 4-point loop (v, p < e, e') of a presentation complex, degree 1."""
    to_c4 = crown_map(k, src, 2, "c4", 1)
    rename = {("c4", "a", 0): target_loop["v"], ("c4", "a", 1): target_loop["p"],
              ("c4", "A", 0): target_loop["e"], ("c4", "A", 1): target_loop["e'"]}
    return {x: rename[y] for x, y in to_c4.items()}


# ---------------------------------------------------------------- graphs of spaces

@dataclass
class Graph:
    """A graph of finite spaces under construction."""
    vertices: dict = field(default_factory=dict)   # name -> Piece
    edges: list = field(default_factory=list)       # (Piece, vertex name, map, vertex name, map)

    def vertex(self, name, piece: Piece) -> None:
        self.vertices[name] = piece

    def edge(self, piece: Piece, left, f: dict, right, g: dict) -> None:
        self.edges.append((piece, left, f, right, g))

    def check(self) -> None:
        for piece, left, f, right, g in self.edges:
            for target, h in ((left, f), (right, g)):
                tgt = self.vertices[target]
                ti = tgt.index()
                for x in range(len(piece.names)):
                    for y in bits(piece.lower[x]):
                        hx, hy = ti[h[piece.names[x]]], ti[h[piece.names[y]]]
                        if not tgt.lower[hx] >> hy & 1:
                            raise AssertionError(f"edge map to {target} is not order-preserving")

    def poset(self) -> tuple[Order, list]:
        self.check()
        names, lower = [], []
        offset = {}
        for key, piece in [(("V", k), p) for k, p in self.vertices.items()] + \
                          [(("E", i), e[0]) for i, e in enumerate(self.edges)]:
            offset[key] = len(names)
            names += piece.names
            lower += [row << offset[key] for row in piece.lower]
        if len(set(names)) != len(names):
            raise ValueError("duplicate point names")
        index = {nm: i for i, nm in enumerate(names)}
        n = len(names)
        upper = [0] * n  # for each edge point, the vertex points above it
        for i, (piece, left, f, right, g) in enumerate(self.edges):
            off = offset[("E", i)]
            for x, nm in enumerate(piece.names):
                for target, h in ((left, f), (right, g)):
                    tgt, toff = self.vertices[target], offset[("V", target)]
                    hx = tgt.index()[h[nm]]
                    for y in range(len(tgt.names)):
                        if tgt.lower[y] >> hx & 1:
                            lower[toff + y] |= 1 << (off + x)
        # close transitively (edge points below vertex points inherit the edge's lower sets)
        for j in range(n):
            row = lower[j]
            for i in bits(row):
                row |= lower[i]
            lower[j] = row
        changed = True
        while changed:
            changed = False
            for j in range(n):
                row = lower[j]
                for i in bits(row):
                    row |= lower[i]
                if row != lower[j]:
                    lower[j], changed = row, True
        perm = sorted(range(n), key=lambda i: (lower[i].bit_count(), i))
        new = {old: k for k, old in enumerate(perm)}
        out = tuple(sum(1 << new[j] for j in bits(lower[old])) for old in perm)
        assert is_linear_extension(out)
        del index, upper
        return out, [names[old] for old in perm]


# ---------------------------------------------------------------- disjoint unions and wedges of named posets

def union_pieces(pieces: Sequence[tuple[Order, list]]) -> tuple[Order, list]:
    """Disjoint union of named posets, relabelled along a linear extension."""
    names, lower = [], []
    for order, nm in pieces:
        off = len(names)
        names += list(nm)
        lower += [row << off for row in order]
    n = len(lower)
    perm = sorted(range(n), key=lambda i: (lower[i].bit_count(), i))
    new = {old: k for k, old in enumerate(perm)}
    out = tuple(sum(1 << new[j] for j in bits(lower[old])) for old in perm)
    return out, [names[old] for old in perm]


def glue_points(order: Order, names: list, pairs: Sequence[tuple]) -> tuple[Order, list]:
    """Identify pairs of maximal points (x, y) of `order` (by name); x survives.

    When x and y are maximal, a chain through the identified point lies in the
    closed lower set of x or of y, and these meet only in the new point if
    their lower sets are otherwise disjoint (checked), so the order complex is
    the old one with the two vertices identified: a wedge if they lay in
    different components.
    """
    idx = {nm: i for i, nm in enumerate(names)}
    up = upper_sets(order)
    lower = list(order)
    dead = 0
    for x, y in pairs:
        i, j = idx[x], idx[y]
        if up[i] != 1 << i or up[j] != 1 << j:
            raise ValueError("glued points must be maximal")
        if (lower[i] & lower[j]) != 0:
            raise ValueError("glued points must have disjoint lower sets")
        lower[i] |= lower[j] & ~(1 << j)
        dead |= 1 << j
    alive = ((1 << len(order)) - 1) & ~dead
    keep = list(bits(alive))
    sub = restrict(lower, alive)
    n = len(sub)
    perm = sorted(range(n), key=lambda i: (sub[i].bit_count(), i))
    new = {old: k for k, old in enumerate(perm)}
    out = tuple(sum(1 << new[j] for j in bits(sub[old])) for old in perm)
    return out, [names[keep[old]] for old in perm]


def maximal_names(order: Order, names: list) -> list:
    up = upper_sets(order)
    return [names[i] for i in range(len(order)) if up[i] == 1 << i]


# ---------------------------------------------------------------- homology and the row

def component_masks(order: Order) -> list[int]:
    n = len(order)
    up = upper_sets(order)
    adjacency = tuple(lo | hi for lo, hi in zip(order, up, strict=True))
    return list(connected_components(adjacency, (1 << n) - 1))


def _primary(n: int) -> list[int]:
    out, p = [], 2
    while n > 1:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            out.append(q)
        p += 1
    return out


def sparse_homology(order: Order, mask: int) -> tuple:
    """Integral homology (Betti, primary torsion) by degree of the subposet on `mask` (connected).

    Computed on the beat-point core with the sparse elimination of
    `finite_t0_acyclic_rows.reduced_homology`.
    """
    up = upper_sets(order)
    core = beat_core(mask, order, up)
    reduced = None
    if core:
        try:
            from topology_by_example import _query
        except ImportError:
            _query = None
        if _query is not None:
            if len(order) <= 128 and hasattr(_query, "poset_reduced_homology"):
                res = _query.poset_reduced_homology(list(order), core)
                if res is not None:
                    reduced = [(int(r), [int(d) for d in t]) for r, t in res[1:]]
            elif hasattr(_query, "poset_reduced_homology_adj"):
                pts = list(bits(core))
                idx = {x: i for i, x in enumerate(pts)}
                adj = [[idx[y] for y in bits(order[x] & core & ~(1 << x))] for x in pts]
                res = _query.poset_reduced_homology_adj(adj)
                if res is not None:
                    reduced = [(int(r), [int(d) for d in t]) for r, t in res[1:]]
    if reduced is None:
        reduced = reduced_homology(order_complex(core, order))[1:]
    if reduced[0] != (0, []):
        raise ValueError("component is not connected")
    groups = [(1, ())] + [(b, tuple(sorted(q for d in t for q in _primary(d)))) for b, t in reduced[1:]]
    while len(groups) > 1 and groups[-1] == (0, ()):
        groups.pop()
    return tuple(groups), core.bit_count()


@dataclass(frozen=True)
class Declared:
    """Declared π₁ and asphericity of a component, with its justification (see the note)."""
    group: object           # finite_poset_constructions.Group
    aspherical: bool | None
    reason: str


def euler(h) -> int:
    return sum((-1) ** n * b for n, (b, _) in enumerate(h))


# ---------------------------------------------------------------- the fixed-point property

def core_retraction(order: Order) -> tuple[int, list[int]]:
    """The beat-point core (mask) and an order-preserving retraction onto it (as a list of images).

    A down beat point x (its strict lower set has a maximum y) retracts to y,
    an up beat point to the minimum of its strict upper set; each such map is
    an order-preserving retraction (Stong), and so is their composite.
    """
    n = len(order)
    up = upper_sets(order)
    alive = (1 << n) - 1
    step = list(range(n))
    changed = True
    while changed:
        changed = False
        for x in bits(alive):
            bit = 1 << x
            lower = order[x] & alive & ~bit
            upper = up[x] & alive & ~bit
            top = next((i for i in bits(lower) if lower & order[i] == lower), None) if lower else None
            if top is None and upper:
                top = next((i for i in bits(upper) if upper & up[i] == upper), None)
            if top is not None:
                step[x] = top
                alive ^= bit
                changed = True
    image = []
    for x in range(n):
        y = x
        while not alive >> y & 1:
            y = step[y]
        image.append(y)
    return alive, image


def is_order_preserving(order: Order, f: Sequence[int]) -> bool:
    return all(order[f[x]] >> f[w] & 1 for x in range(len(order)) for w in bits(order[x]))


def explicit_fixed_point_free_map(order: Order, seconds: float = 30.0) -> list[int] | None:
    """σ ∘ r for r the retraction onto the core and σ a fixed-point-free automorphism of the core.

    Returns the map (checked: order-preserving, no fixed point) or None.
    """
    from finite_poset_decorate import deadline_budget, _Timeout
    core, r = core_retraction(order)
    labels = list(bits(core))
    sub = restrict(order, core)
    up = upper_sets(sub)
    sigma = None
    try:
        for g in automorphisms(sub, up, fixed_point_free=True, check_budget=deadline_budget(seconds)):
            sigma = g
            break
    except _Timeout:
        return None
    if sigma is None:
        return None
    f = [labels[sigma[labels.index(r[x])]] for x in range(len(order))]
    if any(f[x] == x for x in range(len(order))) or not is_order_preserving(order, f):
        raise AssertionError("explicit map check failed")
    return f


SAT_LIMIT = 160  # largest poset on which the full SAT search for a fixed-point-free map is run
EVALUATOR_LIMIT = 320  # largest poset also run through the evaluator's dense `evaluate`


def row_of(order: Order, declared: dict, *, free_map: Callable[[Order], list[int] | None] | None = None,
           cross_check: bool | None = None, core_fpp: tuple[int, bool] | None = None,
           sat_limit: int = SAT_LIMIT, sat_seconds: float | None = None) -> tuple[dict, dict]:
    """All 32 coordinates of a finite poset, and the evidence.

    `declared` maps (homology, core size) of a component to its `Declared` π₁ and
    asphericity. Homology is computed; the derived coordinates follow the
    definitions of `finite_poset_constructions.derived_values`; the decoration
    coordinates are the evaluator's. Raises on any disagreement with the
    evaluator (run when the poset has at most EVALUATOR_LIMIT points).
    """
    from finite_poset_constructions import Component, derived_values
    n = len(order)
    up = upper_sets(order)
    values = dict(decoration_values(order, up))
    components, evidence = [], {"components": []}
    cores = []
    for mask in component_masks(order):
        h, core_size = sparse_homology(order, mask)
        cores.append(core_size)
        d = declared.get((h, core_size))
        if d is None:
            raise KeyError(f"no declaration for a component with homology {h} and core size {core_size}")
        components.append(Component(h, d.group, d.aspherical))
        evidence["components"].append({"homology": [[b, list(t)] for b, t in h], "core": core_size,
                                       "pi1": d.group.name, "aspherical": d.aspherical, "reason": d.reason})
    derived = derived_values(components)
    for p, v in derived.items():
        if p in values and values[p] is not None and v is not None and values[p] != v:
            raise ValueError(f"{p}: decoration {values[p]}, derived {v}")
        values[p] = v if v is not None else values.get(p)
    values["h-space"] = any(c == 1 for c in cores)
    # The fixed-point property.
    if not values["connected"] or n == 0:
        fpp, why = False, "disconnected"
    elif values["homeomorphism-fixed-point-property"] is False:
        fpp, why = False, "a fixed-point-free homeomorphism"
    elif values["rationally-acyclic"]:
        fpp, why = True, "rationally acyclic (finite-poset Lefschetz)"
    else:
        f = (free_map or explicit_fixed_point_free_map)(order)
        if f is not None:
            fpp, why = False, "explicit fixed-point-free map (automorphism of the core after retraction)"
        elif core_fpp is not None and core_fpp[0] == max(cores):
            fpp, why = core_fpp[1], "the base's core (SAT on the base); beat points keep the property"
        elif n <= sat_limit:
            fpp = not sat_fixed_point_free_map(order, up, seconds=sat_seconds)
            why = "SAT search for a fixed-point-free map"
        else:
            fpp, why = None, "undecided"
    values["fixed-point-property"] = fpp
    evidence["fixed-point-property"] = why
    if cross_check is None:
        cross_check = n <= EVALUATOR_LIMIT
    if cross_check:
        computed = evaluate(order, has_fixed_point_free_map=sat_fixed_point_free_map
                            if n <= SAT_LIMIT else _no_search)
        for p in PROPERTIES:
            c = computed[p]
            if p == "fixed-point-property" and n > SAT_LIMIT and not values["rationally-acyclic"]:
                continue  # the evaluator was not allowed to search
            if c is not None and values[p] is not None and c != values[p]:
                raise ValueError(f"{p}: evaluator {c}, here {values[p]}")
            if values[p] is None:
                values[p] = c
        evidence["evaluator"] = True
    return {p: values[p] for p in PROPERTIES}, evidence


def _no_search(order: Order, up: Order) -> bool:
    return False


def row_string(values: dict) -> str:
    return "".join("1" if values[p] else "0" for p in PROPERTIES)


# ---------------------------------------------------------------- bases and decorations

@dataclass
class Base:
    """A base space: a finite poset with declared π₁ and asphericity for each component."""
    name: str
    order: Order
    declared: dict
    note: str = ""
    # The fixed-point property of the core when it is not decided otherwise (a SAT
    # certificate on the base, run once); beat points do not change it.
    core_fpp: bool | None = None

    def term(self) -> dict:
        return {"op": "covers", "n": len(self.order), "covers": covers(self.order)}


FRONTIER = Path("work/finite-poset-study/M1-frontier.json")


def unwitnessed_rows(frontier: Path = FRONTIER) -> list[dict]:
    f = json.loads(frontier.read_text())
    props = f["properties"]
    assert tuple(props) == tuple(PROPERTIES)
    return [dict(zip(props, (c == "1" for c in r)))
            for status, rows in f["candidate_profiles"].items() if status != "witnessed" for r in rows]


def base_row(base: Base) -> tuple[dict, dict]:
    """The base's row; the fixed-point property of its core is settled here once (SAT, no size cap)."""
    if base.core_fpp is not None:  # a recorded SAT certificate (see SAT_CERTIFICATES)
        core = sparse_homology(base.order, (1 << len(base.order)) - 1)[1]
        return row_of(base.order, base.declared, core_fpp=(core, base.core_fpp))
    values, evidence = row_of(base.order, base.declared, sat_limit=10 ** 6, sat_seconds=3600)
    if values["connected"] and values["fixed-point-property"] is not None:
        base.core_fpp = values["fixed-point-property"]
    return values, evidence


def scheme_terms(base: Base, seconds: float = 60.0) -> list[dict]:
    """Deterministic beat-point decorations of the base, R's scheme extended to free involutions.

    Twins are new maximal points directly above a maximal point (down beat
    points; k twins give S_k on them). Steps keep labels (`beat-extension`):
    * the base and its semiregularisation;
    * with a fixed-point-free automorphism σ: three twins above x and above σ(x)
      (σ survives, the group is nonabelian), and its semiregularisation;
    * one pendant point above x (meant to break every symmetry), then two or
      three twins above another maximal point y, each also semiregularised
      (semiregularising adds one more twin above y).
    Every term is evaluated; which rows they reach is decided by `row_of`.
    """
    from finite_poset_decorate import deadline_budget, _Timeout
    order = base.order
    up = upper_sets(order)
    tops = [i for i in range(len(order)) if up[i] == 1 << i]
    sigma = None
    try:
        for g in automorphisms(order, up, fixed_point_free=True, check_budget=deadline_budget(seconds)):
            sigma = g
            break
    except _Timeout:
        pass
    x = tops[-1]
    y = next(t for t in reversed(tops) if t != x and (sigma is None or t != sigma[x]))

    def ext(steps):
        return {"op": "beat-extension", "of": base.term(), "steps": steps}

    def semi(t):
        return {"op": "semiregularise", "of": t}

    def twins(p, k):
        return [{"above": p, "under": []} for _ in range(k)]

    out = [base.term(), semi(base.term())]
    if sigma is not None:
        t = ext(twins(x, 3) + twins(sigma[x], 3))
        out += [t, semi(ext(twins(x, 2) + twins(sigma[x], 2)))]
    pend = twins(x, 1)
    out += [ext(pend), semi(ext(pend))]
    for k in (2, 3):
        out += [ext(pend + twins(y, k)), semi(ext(pend + twins(y, k - 1)))]
    chain = pend + [{"above": len(order), "under": []}]  # a two-point chain above x
    out += [ext(chain), semi(ext(chain))]
    # Semiregularise first, then mark one non-maximal point z by an inner point (just above z, below
    # an upper cover of z and z's new pendant): this breaks the symmetry and keeps the space semiregular.
    from finite_poset_constructions import non_maximal
    lows = non_maximal(order)
    z = lows[-1]
    m_z = len(order) + lows.index(z)
    above_z = [w for w in range(len(order)) if w != z and order[w] >> z & 1]
    u = min(above_z, key=lambda w: order[w].bit_count())  # an upper cover of z
    out.append({"op": "beat-extension", "of": semi(base.term()),
                "steps": [{"above": z, "under": [u, m_z]}]})
    comps = component_masks(order)
    if len(comps) > 1:
        # Several components: break every component's symmetry, and differently (component i gets a
        # chain of i + 1 points above a maximal point; semiregular version: i + 1 marked points).
        steps, marks = [], []
        for i, mask in enumerate(comps):
            top = max(t for t in tops if mask >> t & 1)
            prev = top
            for _ in range(i + 1):
                steps.append({"above": prev, "under": []})
                prev = len(order) + len(steps) - 1
            mine_low = [w for w in lows if mask >> w & 1]
            for w in mine_low[-(i + 1):]:
                cover = min((v for v in range(len(order)) if v != w and order[v] >> w & 1),
                            key=lambda v: order[v].bit_count())
                marks.append({"above": w, "under": [cover, len(order) + lows.index(w)]})
        out += [ext(steps), {"op": "beat-extension", "of": semi(base.term()), "steps": marks}]
    return out


def decorate(base: Base, targets: Sequence[dict], *, seconds: float = 120.0, seed: int = 1,
             max_points: int | None = None, log: Callable[[str], None] | None = None) -> list[dict]:
    """Witnesses for the target rows that share the base's key, by beat-point decorations.

    Uses the macro and local search of `finite_poset_decorate.KeySearch`; every
    hit is re-evaluated with `row_of` (the core, hence the declarations, is
    unchanged). For a disconnected key, each witness Y is also tried doubled:
    Y ⊔ Y has the same key, and swapping the copies is a fixed-point-free
    homeomorphism.
    """
    from finite_poset_decorate import DECORATION_PROPERTIES, KeySearch, State
    from finite_poset_search import CORE_INVARIANT
    term = base.term()
    if build(term) != base.order:
        raise AssertionError("the covers term does not rebuild the base with the same labels")
    values, _ = base_row(base)
    if any(values[p] is None for p in PROPERTIES):
        if log:
            log(f"{base.name}: undecided coordinates {[p for p in PROPERTIES if values[p] is None]}")
        return []
    key = tuple(values[p] for p in CORE_INVARIANT)
    mine = [t for t in targets if tuple(t[p] for p in CORE_INVARIANT) == key]
    if not mine:
        if log:
            log(f"{base.name}: no target row has its key")
        return []
    core_fpp = (sparse_homology(base.order, (1 << len(base.order)) - 1)[1] if values["connected"] else 0,
                base.core_fpp) if base.core_fpp is not None else None
    out, got = [], set()

    def record(recipe) -> None:
        order = build(recipe)
        row, evidence = row_of(order, base.declared, core_fpp=core_fpp)
        rs = row_string(row)
        if rs in got or not any(t == row for t in mine):
            return
        got.add(rs)
        out.append({"name": f"{base.name}#{len(out)}", "base": base.name, "n": len(order),
                    "covers": covers(order), "recipe": recipe, "values": row, "row": rs,
                    "evidence": evidence})
        if log:
            log(f"{base.name}: verified {len(order)} points")

    for t in scheme_terms(base):
        record(t)
    vectors = {tuple(t[p] for p in DECORATION_PROPERTIES) for t in mine
               if row_string(t) not in got}
    if vectors and seconds > 0:
        search = KeySearch(vectors, random.Random(seed), max_points=max_points or 2 * len(base.order) + 50,
                           seconds=seconds, double=not values["connected"])
        search.run([State.of(base.name, term)])
        for vector, state in sorted(search.found.items(), key=lambda kv: kv[1].size):
            record(state.recipe())
    if not values["connected"]:
        for w in list(out):
            if len(got) == len(mine):
                break
            record({"op": "disjoint-union", "of": [w["recipe"], w["recipe"]]})
    return out


# ---------------------------------------------------------------- the spaces

def _rotation(tag, k: int, s: int = 1) -> dict:
    """Rotation of the crown C_{2k} by s steps (an automorphism)."""
    return ({(tag, "a", i): (tag, "a", (i + s) % k) for i in range(k)}
            | {(tag, "A", i): (tag, "A", (i + s) % k) for i in range(k)})


def x7() -> tuple[Order, list]:
    """K ∪ S¹ along a = c²: an edge circle C₈ maps once around the loop a of K and twice around C₄."""
    g = Graph()
    g.vertex("K", higman_piece("K7"))
    g.vertex("S", crown_piece(2, "S7"))
    e = crown_piece(4, "E7")
    g.edge(e, "K", loop_map("E7", 4, higman_loop("K7")), "S", crown_map(4, "E7", 2, "S7", 2))
    return g.poset()


def xa_rot(tag: str = "A") -> tuple[Order, list]:
    """K₁ ∪ K₂ along the loops a₁ and a₂, the second attachment rotated by half a turn.

    The swap of K₁ and K₂ with the half-turn of the edge circle is a
    fixed-point-free automorphism.
    """
    g = Graph()
    k1, k2, e = (tag, "K1"), (tag, "K2"), (tag, "E")
    g.vertex("K1", higman_piece(k1))
    g.vertex("K2", higman_piece(k2))
    rot = _rotation(e, 2)
    l2 = loop_map(e, 2, higman_loop(k2))
    g.edge(crown_piece(2, e), "K1", loop_map(e, 2, higman_loop(k1)), "K2", {x: l2[rot[x]] for x in rot})
    return g.poset()


def balanced_s3() -> tuple[Order, list]:
    """The presentation complex of ⟨a, b | a², abab⁻²⟩, a balanced presentation of S₃."""
    return named(presentation_complex(2, [[1, 1], [1, 2, 1, -2, -2]]), "S3b")


def named(order: Order, tag) -> tuple[Order, list]:
    """A poset with names (tag, i), relabelled by the sizes of principal lower sets (stable)."""
    return union_pieces([(order, [(tag, i) for i in range(len(order))])])


def moore_z2_2(tag="M") -> tuple[Order, list]:
    """M(ℤ/2, 2): the non-Hausdorff suspension of the 13-point projective plane."""
    return named(build({"op": "suspension", "of": {"op": "presentation", "name": "z2"}}), tag)


def wedge(*parts: tuple[Order, list]) -> tuple[Order, list]:
    """Wedge at maximal points: the last maximal point of each part is glued to that of the first."""
    order, names = union_pieces(parts)
    first = maximal_names(*parts[0])[-1]
    pairs = [(first, maximal_names(*p)[-1]) for p in parts[1:]]
    return glue_points(order, names, pairs)


# ---------------------------------------------------------------- declarations

def _group(name: str, trivial, abelian, finite, torsion_free):
    from finite_poset_constructions import Group
    return Group(name, trivial, abelian, finite, torsion_free)


def _key(space: tuple[Order, list]) -> tuple:
    order, _ = space
    return sparse_homology(order, (1 << len(order)) - 1)


AMALGAM = ("an amalgamated product of torsion-free groups is torsion-free and its factors embed "
           "(normal form theorem); Higman's group is nonabelian and infinite")
WHITEHEAD = ("a graph of aspherical spaces with π₁-injective edge maps is aspherical (Hatcher Thm 1B.11); "
             "K is aspherical (Higman presentation complex, literature claim, not checked) and a has "
             "infinite order")


def declared_x7() -> Declared:
    return Declared(_group("G *_{a=c^2} Z", False, False, False, True), True,
                    "π₁ = G ∗_{⟨a⟩=⟨c²⟩} ℤ by van Kampen; " + AMALGAM + "; aspherical: " + WHITEHEAD)


def declared_xa() -> Declared:
    return Declared(_group("G *_Z G", False, False, False, True), True,
                    "π₁ = G ∗_{⟨a₁⟩=⟨a₂⟩} G by van Kampen; " + AMALGAM + "; aspherical: " + WHITEHEAD)


def base_x7() -> Base:
    s = x7()
    return Base("X7", s[0], {_key(s): declared_x7()}, "K ∪_{a=c²} S¹")


def base_xa() -> Base:
    s = xa_rot()
    return Base("XA", s[0], {_key(s): declared_xa()}, "K ∪_a K with a free involution")


def base_o1() -> Base:
    s = wedge(x7(), moore_z2_2())
    d = declared_x7()
    return Base("X7vM", s[0], {_key(s): Declared(d.group, False,
                "π₁ that of X7 (M(ℤ/2,2) is simply connected; van Kampen); not aspherical: M(ℤ/2,2) is a "
                "retract and has π₂ = ℤ/2 (Hurewicz)")}, "X7 ∨ M(ℤ/2, 2)")


def base_o2() -> Base:
    s = balanced_s3()
    return Base("S3b", s[0], {_key(s): Declared(
        _group("S3", False, False, True, False), False,
        "⟨a, b | a², abab⁻²⟩: aba⁻¹ = b², so b = b⁴, b³ = 1 and |G| ≤ 6; a ↦ (12), b ↦ (123) is onto S₃, "
        "so G ≅ S₃: finite, nonabelian, a has order 2; a finite nontrivial π₁ is not aspherical "
        "(finite universal cover, Euler characteristic)")}, "balanced presentation complex of S₃")


# ---------------------------------------------------------------- perfect fundamental groups with torsion

def renamed(space: tuple[Order, list], tag) -> tuple[Order, list]:
    order, names = space
    return order, [(tag, nm) for nm in names]


def block(term, tag) -> tuple[Order, list]:
    return named(build(term), tag)


def p2i(tag="I") -> tuple[Order, list]:
    return block({"op": "presentation", "name": "binary-icosahedral"}, tag)


def s3_sphere(tag="S3") -> tuple[Order, list]:
    """The eight-point 3-sphere S(S(C₄)), with the half-turn of C₄ and both suspension swaps free."""
    return block({"op": "suspension", "of": {"op": "suspension", "of": "circle-4"}}, tag)


def s2_sphere(tag="S2") -> tuple[Order, list]:
    return block({"op": "suspension", "of": "circle-4"}, tag)


def point(tag="pt") -> tuple[Order, list]:
    return (1,), [(tag, 0)]


def doubled_wedge(a: tuple[Order, list], b: tuple[Order, list], b1, b2) -> tuple[Order, list]:
    """A ∨_{b1} B ∨_{b2} A': two copies of A wedged to B at its maximal points b1 and b2.

    If B has an automorphism σ with σ(b1) = b2 and σ(b2) = b1 without fixed
    points, σ together with the swap of the copies of A is a fixed-point-free
    automorphism. Up to homotopy this is A ∨ A ∨ B (B connected).
    """
    a1, a2 = renamed(a, "copy1"), renamed(a, "copy2")
    order, names = union_pieces([a1, b, a2])
    return glue_points(order, names, [(b1, maximal_names(*a1)[-1]), (b2, maximal_names(*a2)[-1])])


def union(*parts: tuple[Order, list]) -> tuple[Order, list]:
    return union_pieces([renamed(p, i) for i, p in enumerate(parts)])


def _perfect_declared(space, parts: dict) -> dict:
    """Declarations for wedges of P(2I), M(ℤ/2,2), S², S³ (and point components)."""
    from finite_poset_constructions import BINARY_ICOSAHEDRAL, TRIVIAL_GROUP, free_product
    out = {}
    order, _ = space
    for mask in component_masks(order):
        h, size = sparse_homology(order, mask)
        copies = parts.get((h, size))
        if copies is None:
            raise KeyError((h, size))
        if copies == 0:
            out[(h, size)] = Declared(TRIVIAL_GROUP, True, "a point")
            continue
        g = BINARY_ICOSAHEDRAL
        for _ in range(copies - 1):
            g = free_product(g, BINARY_ICOSAHEDRAL)
        out[(h, size)] = Declared(g, False, (
            f"a wedge with {copies} summands P(2I) and simply connected summands: π₁ is the free product "
            "of the binary icosahedral groups (van Kampen; infinite and nonabelian when there are two, "
            "with elements of order two); not aspherical: P(2I) is a retract with finite nontrivial π₁"))
    return out


def perfect_bases() -> list[Base]:
    from finite_poset_search import upper_sets as _up  # noqa: F401
    out = []
    s3 = s3_sphere()
    tops = maximal_names(*s3)
    # P3: A = P(2I) ∨ M(ℤ/2,2) ∨ S², D = A ∨ A ∨ S³ (χ = 2).
    for name, a, copies in (("P3", wedge(p2i(), moore_z2_2(), s2_sphere()), 2),
                            ("P4", wedge(p2i(), moore_z2_2()), 2)):
        d = doubled_wedge(a, s3, tops[0], tops[1])
        h = _key(d)
        out.append(Base(name, d[0], _perfect_declared(d, {h: copies}), "A ∨ A ∨ S³ with a free involution"))
    # P1, P2: a point beside Y with χ(Y) = -1.
    for name, y, copies in (("P1", wedge(p2i("I1"), p2i("I2"), moore_z2_2(), s3_sphere("a"), s3_sphere("b")), 2),
                            ("P2", wedge(p2i("I1"), p2i("I2"), s3_sphere("a"), s3_sphere("b")), 2)):
        u = union(point(), y)
        out.append(Base(name, u[0], _perfect_declared(u, {_key(y): copies, (((1, ()),), 1): 0}),
                        "a point beside a wedge"))
    return out


# ---------------------------------------------------------------- tori, K × S¹ and torus edges
#
# Coordinates: a torus edge T = C_{2k} × C_{2l} has generators e₁ (first factor)
# and e₂ (second factor). A vertex P = K × C₄ has the torus ⟨a⟩ × ⟨t⟩ (the loop
# of a in K times the circle); a vertex T² = C₄ × C₄ has generators u, v. In a
# space W = T² ∪_{u = a} K the generator u is killed in H₁.

def p_piece(tag) -> Piece:
    """P = K × C₄."""
    return product_piece(higman_piece((tag, "K")), crown_piece(2, (tag, "t")), tag)


def t2_piece(tag) -> Piece:
    return product_piece(crown_piece(2, (tag, "u")), crown_piece(2, (tag, "v")), tag)


def torus_edge(tag, k: int, l: int) -> Piece:
    return product_piece(crown_piece(k, (tag, "x")), crown_piece(l, (tag, "y")), tag)


def circle_to(src, k: int, target_tag, crown_tag, degree: int) -> dict:
    """C_{2k} → the crown C₄ named crown_tag, with the given degree (1, 2 or -1)."""
    return crown_map(k, src, 2, crown_tag, degree)


def torus_map(edge: Piece, edge_tag, k: int, l: int, target, first: tuple, second: tuple,
              *, swap: bool = False) -> dict:
    """A product map T = C_{2k} × C_{2l} → target piece.

    `first` and `second` describe the images of the two factors: ("loop", K tag)
    for the loop a of a Higman complex (degree 1), or ("circle", crown tag,
    degree). With `swap`, the image of the first factor is the target's second
    coordinate.
    """
    def factor(src, size, spec):
        if spec[0] == "loop":
            return loop_map(src, size, higman_loop(spec[1]))
        return crown_map(size, src, 2, spec[1], spec[2])
    fx = factor((edge_tag, "x"), k, first)
    fy = factor((edge_tag, "y"), l, second)
    out = {}
    for nm in edge.names:
        _, x, y = nm
        out[nm] = (target, fy[y], fx[x]) if swap else (target, fx[x], fy[y])
    return out


def add_w(g: Graph, tag) -> None:
    """W = T² ∪_{u = a} K: vertices (tag, 'T2') and (tag, 'KW'), and a circle edge along u and a."""
    t2, kw, c = (tag, "T2"), (tag, "KW"), (tag, "c")
    g.vertex(t2, t2_piece(t2))
    g.vertex(kw, higman_piece(kw))
    e = crown_piece(2, c)
    to_t = {x: (t2, ((t2, "u"),) + x[1:], ((t2, "v"), "a", 0)) for x in e.names}
    g.edge(e, t2, to_t, kw, loop_map(c, 2, higman_loop(kw)))


def u_spec(t2, degree: int = 1) -> tuple:
    return ("circle", (t2, "u"), degree)


def v_spec(t2, degree: int = 1) -> tuple:
    return ("circle", (t2, "v"), degree)


def x8() -> tuple[Order, list]:
    """W ∪_T P: T = C₈ × C₄ → T²_W by (2u, v), → P by e₁ ↦ t, e₂ ↦ a. H₁ = 0, H₂ = ℤ/2, ℚ-acyclic."""
    g = Graph()
    add_w(g, "W")
    t2 = ("W", "T2")
    g.vertex("P", p_piece("P"))
    e = torus_edge("T", 4, 2)
    g.edge(e, t2, torus_map(e, "T", 4, 2, t2, u_spec(t2, 2), v_spec(t2)),
           "P", torus_map(e, "T", 4, 2, "P", ("circle", ("P", "t"), 1), ("loop", ("P", "K")), swap=True))
    return g.poset()


def wtw() -> tuple[Order, list]:
    """W₁ ∪_T W₂: T = C₈ × C₈ → T²₁ by (2u₁, v₁), → T²₂ by e₁ ↦ v₂, e₂ ↦ 2u₂.

    H₁ = 0, H₂ = ℤ ⊕ ℤ/2, χ = 2.
    """
    g = Graph()
    add_w(g, "W1")
    add_w(g, "W2")
    a, b = ("W1", "T2"), ("W2", "T2")
    e = torus_edge("T", 4, 4)
    g.edge(e, a, torus_map(e, "T", 4, 4, a, u_spec(a, 2), v_spec(a)),
           b, torus_map(e, "T", 4, 4, b, v_spec(b), u_spec(b, 2), swap=True))
    return g.poset()


def p_chain(sym: bool) -> tuple[Order, list]:
    """Q₁ ∪_{T₁} P ∪_{T₂} Q₂, all three K × C₄; Tᵢ = C₄ × C₄ → P by (a, ρⁱ t), → Qᵢ by e₁ ↦ t, e₂ ↦ a.

    H = (ℤ, 0, ℤ, ℤ²), χ = 0. The half-turn ρ of P's circle with the swap of the
    two sides is a fixed-point-free automorphism.
    """
    g = Graph()
    for q in ("Q1", "P", "Q2"):
        g.vertex(q, p_piece(q))
    for i, q in enumerate(("Q1", "Q2")):
        tag = ("T", q)
        e = torus_edge(tag, 2, 2)
        to_p = torus_map(e, tag, 2, 2, "P", ("loop", ("P", "K")), ("circle", ("P", "t"), 1))
        if i == 1 and sym:
            rot = _rotation(("P", "t"), 2)
            to_p = {x: (y[0], y[1], rot[y[2]]) for x, y in to_p.items()}
        g.edge(e, "P", to_p, q, torus_map(e, tag, 2, 2, q, ("circle", (q, "t"), 1), ("loop", (q, "K")),
                                            swap=True))
    return g.poset()


def p_to_p_edge(g: Graph, tag, left, right) -> None:
    """A torus edge C₄ × C₄ from P = left to P = right: (a_left, t_left) ↔ (t_right, a_right)."""
    e = torus_edge(tag, 2, 2)
    g.edge(e, left, torus_map(e, tag, 2, 2, left, ("loop", (left, "K")), ("circle", (left, "t"), 1)),
           right, torus_map(e, tag, 2, 2, right, ("circle", (right, "t"), 1), ("loop", (right, "K")),
                            swap=True))


def k_edge(g: Graph, tag, left, right) -> None:
    """An edge K between two vertices P = K × C₄, included as K × {a₀} in both."""
    e = higman_piece(tag)
    maps = []
    for side in (left, right):
        maps.append({nm: (side, ((side, "K"), nm[1]), ((side, "t"), "a", 0)) for nm in e.names})
    g.edge(e, left, maps[0], right, maps[1])


def xb(tag="B") -> Graph:
    """P₁ ∪_T P₂ glued by (a₁, t₁) ↔ (t₂, a₂): an aspherical integral homology 3-sphere."""
    g = Graph()
    p1, p2 = (tag, "P1"), (tag, "P2")
    g.vertex(p1, p_piece(p1))
    g.vertex(p2, p_piece(p2))
    p_to_p_edge(g, (tag, "T"), p1, p2)
    return g


def xc(tag="C") -> Graph:
    """P₁ –E₁– T² –E₂– P₂ with E₁ → T² by (2u, v) and E₂ → T² by e₁ ↦ 2v, e₂ ↦ u.

    H₁ = 0, H₂ = ℤ/2, H₃ = ℤ, χ = 0.
    """
    g = Graph()
    p1, p2, t2 = (tag, "P1"), (tag, "P2"), (tag, "T2")
    for p in (p1, p2):
        g.vertex(p, p_piece(p))
    g.vertex(t2, t2_piece(t2))
    for p, spec in ((p1, (u_spec(t2, 2), v_spec(t2), False)), (p2, (v_spec(t2, 2), u_spec(t2), True))):
        etag = (tag, "E", p)
        e = torus_edge(etag, 4, 2)
        g.edge(e, t2, torus_map(e, etag, 4, 2, t2, spec[0], spec[1], swap=spec[2]),
               p, torus_map(e, etag, 4, 2, p, ("circle", (p, "t"), 1), ("loop", (p, "K")), swap=True))
    return g


def joined_by_k(a: Graph, b: Graph, left, right, tag="J") -> Graph:
    """The union of two graphs of spaces with a K edge between vertex `left` of a and `right` of b."""
    g = Graph(dict(a.vertices) | dict(b.vertices), list(a.edges) + list(b.edges))
    k_edge(g, tag, left, right)
    return g


def c2_sym() -> tuple[Order, list]:
    """P'₁ –E₁– T²₁ –E₂– P –E₃– T²₂ –E₄– P'₂ with det-2 maps; a free involution (half-turn on P).

    E₂, E₃ = C₄ × C₈ → T²ᵢ by (u, 2v), → P by (a, t) (E₃ with the half-turn);
    E₁, E₄ = C₈ × C₄ → T²ᵢ by (2u, v), → P'ᵢ by e₁ ↦ t, e₂ ↦ a.
    H₁ = 0, H₂ = ℤ ⊕ (ℤ/2)², H₃ = ℤ², χ = 0.
    """
    g = Graph()
    for q in ("P1", "P", "P2"):
        g.vertex(q, p_piece(q))
    for side, q in (("L", "P1"), ("R", "P2")):
        t2 = (side, "T2")
        g.vertex(t2, t2_piece(t2))
        tag = ("E2", side)
        e = torus_edge(tag, 2, 4)
        to_p = torus_map(e, tag, 2, 4, "P", ("loop", ("P", "K")), ("circle", ("P", "t"), 1))
        if side == "R":
            rot = _rotation(("P", "t"), 2)
            to_p = {x: (y[0], y[1], rot[y[2]]) for x, y in to_p.items()}
        g.edge(e, t2, torus_map(e, tag, 2, 4, t2, u_spec(t2), v_spec(t2, 2)), "P", to_p)
        tag = ("E1", side)
        e = torus_edge(tag, 4, 2)
        g.edge(e, t2, torus_map(e, tag, 4, 2, t2, u_spec(t2, 2), v_spec(t2)),
               q, torus_map(e, tag, 4, 2, q, ("circle", (q, "t"), 1), ("loop", (q, "K")), swap=True))
    return g.poset()


# ---------------------------------------------------------------- Kan–Thurston-type bases

GRAPH_OF_GROUPS = ("π₁ is the fundamental group of the graph of groups (van Kampen); every edge map is "
                   "injective (a has infinite order in Higman's group G; the torus maps have nonzero "
                   "determinant), so the vertex groups embed and the group is nonabelian (it contains G) "
                   "and infinite; an element of finite order fixes a vertex of the Bass–Serre tree, so is "
                   "conjugate into a torsion-free vertex group (G, ℤ², G × ℤ): torsion-free")
ASPHERICAL = ("aspherical: a graph of aspherical spaces (K, T², K × S¹, S¹) with π₁-injective edge maps "
              "(Whitehead; Hatcher Thm 1B.11); K aspherical is the literature claim on Higman's "
              "presentation complex (not checked)")
WEDGE_ASPHERICAL = ("a wedge of aspherical spaces is aspherical (K(G,1) ∨ K(H,1) = K(G∗H,1)); π₁ is the "
                    "free product of torsion-free nonabelian groups: torsion-free, nonabelian, infinite")


def _graph_declared(name: str) -> Declared:
    return Declared(_group(name, False, False, False, True), True, GRAPH_OF_GROUPS + "; " + ASPHERICAL)


def _point_declared() -> Declared:
    from finite_poset_constructions import TRIVIAL_GROUP
    return Declared(TRIVIAL_GROUP, True, "a point")


def _k_declared() -> Declared:
    return Declared(_group("Higman's group", False, False, False, True), True,
                    "the Higman presentation complex: π₁ infinite, nonabelian, torsion-free (study atoms); "
                    "aspherical (literature claim, not checked)")


def xa_involution_points(space) -> tuple:
    """A maximal point b of K₁ in `xa_rot` and its image σ(b) in K₂."""
    order, names = space
    tops = [nm for nm in maximal_names(order, names) if nm[0] == ("A", "K1")]
    b = tops[-1]
    return b, (("A", "K2"), b[1])


def kt_bases() -> list[Base]:
    out = []
    s = x8()
    out.append(Base("X8", s[0], {_key(s): _graph_declared("G_X8")}, "W ∪_T (K × S¹), H₂ = ℤ/2, ℚ-acyclic"))
    # C1: WTW ∨ XA ∨ WTW with a free involution.
    xa = xa_rot()
    b1, b2 = xa_involution_points(xa)
    d = doubled_wedge(wtw(), xa, b1, b2)
    out.append(Base("WTWvXAvWTW", d[0], {_key(d): Declared(
        _group("G_WTW * G_XA * G_WTW", False, False, False, True), True,
        WEDGE_ASPHERICAL + "; each summand: " + GRAPH_OF_GROUPS + "; " + ASPHERICAL)},
        "D-trick, H₁ = 0, torsion, χ = 4"))
    s = p_chain(True)
    out.append(Base("PPP", s[0], {_key(s): _graph_declared("G_PPP")}, "H = (ℤ,0,ℤ,ℤ²), χ = 0, free involution"))
    s = c2_sym()
    out.append(Base("C2sym", s[0], {_key(s): _graph_declared("G_C2")}, "H₂ = ℤ ⊕ (ℤ/2)², H₃ = ℤ², χ = 0"))
    # Disconnected: WTW ⊔ K (χ = 3) and a point ⊔ WTW (χ = 3).
    w = wtw()
    u = union(w, named(presentation_complex(4, HIGMAN_RELATORS), "Kd"))
    out.append(Base("WTW+K", u[0], {_key(w): _graph_declared("G_WTW"),
                                     (((1, ()),), 97): _k_declared()}, "WTW ⊔ K"))
    u = union(point(), w)
    out.append(Base("pt+WTW", u[0], {_key(w): _graph_declared("G_WTW"), (((1, ()),), 1): _point_declared()},
                    "a point ⊔ WTW"))
    return out


def xa_plain() -> tuple[Order, list]:
    """K₁ ∪ K₂ along the loops a₁ and a₂, both attached by the same map (no free involution)."""
    g = Graph()
    k1, k2, e = ("B", "K1"), ("B", "K2"), ("B", "E")
    g.vertex("K1", higman_piece(k1))
    g.vertex("K2", higman_piece(k2))
    g.edge(crown_piece(2, e), "K1", loop_map(e, 2, higman_loop(k1)), "K2", loop_map(e, 2, higman_loop(k2)))
    return g.poset()


def circle_model(tag) -> tuple[Order, list]:
    """The 14-point circle model of `finite_poset_constructions` (a circle with the fixed-point property)."""
    return named(build("circle-model"), tag)


def fpp_bases() -> list[Base]:
    """Connected aspherical bases whose fixed-point property is settled by SAT on the base."""
    out = []
    d7 = declared_x7()
    for name, circles in (("X7vS1", 1), ("X7vS1vS1", 2)):
        s = wedge(x7(), *[circle_model(("cm", i)) for i in range(circles)])
        out.append(Base(name, s[0], {_key(s): Declared(
            _group("G_X7 * F", False, False, False, True), True,
            "a wedge of X7 and circles: " + WEDGE_ASPHERICAL + "; X7: " + d7.reason)},
            f"X7 with {circles} circle model(s) wedged on"))
    s = xa_plain()
    out.append(Base("XAplain", s[0], {_key(s): declared_xa()}, "K ∪_a K"))
    s = wtw()
    out.append(Base("WTW", s[0], {_key(s): _graph_declared("G_WTW")}, "W ∪_T W"))
    return out


def big_bases() -> list[Base]:
    """Disconnected aspherical bases with χ = 0 built from K × S¹ pieces (1,500 to 1,750 points)."""
    out = []
    b1, b2 = xb("B1").poset(), xb("B2").poset()
    c = xc().poset()
    u = union(b1, b2)
    out.append(Base("XB+XB", u[0], {_key(b1): _graph_declared("G_XB")}, "two homology 3-spheres"))
    u = union(c, b2)
    out.append(Base("XC+XB", u[0], {_key(c): _graph_declared("G_XC"), _key(b2): _graph_declared("G_XB")},
                    "XC ⊔ XB"))
    j = joined_by_k(xb("B1"), xb("B2"), ("B1", "P1"), ("B2", "P1")).poset()
    u = union(point(), j)
    out.append(Base("pt+XBkXB", u[0], {_key(j): _graph_declared("G_XB *_G G_XB"),
                                       (((1, ()),), 1): _point_declared()}, "a point ⊔ (XB ∪_K XB), χ = 0"))
    j = joined_by_k(xc(), xb(), ("C", "P1"), ("B", "P1")).poset()
    u = union(point(), j)
    out.append(Base("pt+XCkXB", u[0], {_key(j): _graph_declared("G_XC *_G G_XB"),
                                       (((1, ()),), 1): _point_declared()}, "a point ⊔ (XC ∪_K XB), χ = 0"))
    return out


# Complete SAT runs of `sat_fixed_point_free_map` (CaDiCaL; the time limit was not enforced, as
# CaDiCaL cannot be interrupted, so each run finished): no fixed-point-free order-preserving self-map.
# Rerun with `python -c "...sat_fixed_point_free_map(o, upper_sets(o))"` on xb().poset() / xc().poset().
SAT_CERTIFICATES = {
    "XB": "no fixed-point-free self-map: complete SAT run, 792 points, 8,926 s",
    "XC": "no fixed-point-free self-map: complete SAT run, 856 points, 11,960 s",
}


def fpp_big_bases() -> list[Base]:
    """XB and XC: connected, aspherical, χ = 0, H₁ = 0, with the fixed-point property (SAT, recorded)."""
    b, c = xb().poset(), xc().poset()
    return [Base("XB", b[0], {_key(b): _graph_declared("G_XB")}, SAT_CERTIFICATES["XB"], core_fpp=True),
            Base("XC", c[0], {_key(c): _graph_declared("G_XC")}, SAT_CERTIFICATES["XC"], core_fpp=True)]


def all_bases() -> dict[str, Callable[[], list[Base]]]:
    return {
        "other": lambda: [base_o2(), base_o1()],
        "x7": lambda: [base_x7()],
        "xa": lambda: [base_xa()],
        "perfect": perfect_bases,
        "kt": kt_bases,
        "fpp": fpp_bases,
        "big": big_bases,
        "fpp-big": fpp_big_bases,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--group", action="append", help="base groups to run (default: all)")
    parser.add_argument("--base", action="append", help="only these bases")
    parser.add_argument("--seconds", type=float, default=120.0)
    parser.add_argument("--frontier", type=Path, default=FRONTIER)
    parser.add_argument("-o", "--output", type=Path, required=True,
                        help="witness report (JSON); existing witnesses are kept")
    args = parser.parse_args()
    targets = unwitnessed_rows(args.frontier)
    report = json.loads(args.output.read_text()) if args.output.exists() else {
        "properties": list(PROPERTIES), "witnesses": []}
    groups = all_bases()
    for group in args.group or list(groups):
        for base in groups[group]():
            if args.base and base.name not in args.base:
                continue
            start = time.monotonic()
            found = decorate(base, targets, seconds=args.seconds,
                             log=lambda m: print(m, file=sys.stderr, flush=True))
            report["witnesses"] = [w for w in report["witnesses"] if w["base"] != base.name] + found
            args.output.write_text(json.dumps(report, indent=1) + "\n")
            print(f"{base.name}: {len(base.order)} points, {len(found)} rows, "
                  f"{time.monotonic() - start:.0f} s", file=sys.stderr, flush=True)


if __name__ == "__main__":
    main()
