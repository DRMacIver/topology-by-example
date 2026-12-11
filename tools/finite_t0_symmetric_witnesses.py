"""Finite T₀ witnesses with fixed-point-free homeomorphisms, built with the symmetry in.

The decoration search of `finite_poset_decorate.py` keeps only the symmetries a
witness already has, and most witnesses there have a point fixed by every
homeomorphism (a wedge point, a presentation complex). The rows it left need a
fixed-point-free homeomorphism σ. Since σ is a simplicial automorphism of the
order complex with no fixed simplex, its Lefschetz number is zero, so the model
must have the right rational homology. This tool builds models whose symmetry
is part of the construction and whose homotopy type is known from transfer
rules, then decorates them keeping σ (the equivariant macros of
`finite_poset_decorate.py`).

New recipe operators (the existing ones of `finite_poset_constructions.py` are
used unchanged, and every term without a new operator is built by `build`):

* ``crown``: the crown of 2n points (n ≥ 2 minimal points, n maximal points,
  the i-th maximal point above minimal points i and i + 1 mod n), a circle with
  the rotation of order n;
* ``attach``: a connected hub with copies of connected spaces glued at single
  points: in mode ``min`` a minimal point of the piece is identified with a
  minimal point of the hub, in mode ``max`` a maximal point with a maximal
  point. Chains through the glued point lie in one piece, so the order complex
  is the hub's with the pieces' glued at single vertices, homotopy equivalent
  to the wedge of the hub and the pieces (the hub is connected). Attached at the
  points of a free orbit of an automorphism of the hub, the automorphism extends
  by permuting the copies;
* ``double-cover``: the connected double cover of the finite model
  (`presentation_complex`) of a declared group presentation, given by an F₂
  cocycle on the comparable pairs with prescribed values on the generator loops.
  Its points are pairs (x, s), with (x, s) ≤ (y, t) when x ≤ y and
  t = s + φ(x, y); its order complex is the double cover of the order complex of
  the base, and (x, s) ↦ (x, 1 − s) is a homeomorphism without fixed points.
  Its fundamental group is the kernel of the homomorphism to Z/2, declared in
  `COVERS` with the reason.

Every witness is rebuilt from its recipe and evaluated by the evaluator
(`evaluate` with the SAT test for the fixed-point property); the coordinates
derived by the transfer rules are cross-checked (`full_row`, which raises on a
conflict). Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
import itertools
import json
import random
import sys
import time
from collections import defaultdict
from collections.abc import Sequence
from functools import cache
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

import finite_poset_constructions as fc
import finite_poset_decorate as fd
from finite_poset_constructions import (
    POINT,
    Component,
    Group,
    _euler,
    _with_rule,
    derived_values,
    merge,
    presentation_complex,
    relabel,
    sat_fixed_point_free_map,
    wedge,
)
from finite_poset_search import (
    CORE_INVARIANT,
    PROPERTIES,
    Order,
    automorphisms,
    bits,
    covers,
    evaluate,
    upper_sets,
)

NEW_OPS = ("crown", "attach", "double-cover")

RULES = {
    "crown": "a crown of 2n ≥ 4 points is a cycle graph, a circle",
    "attach": (
        "gluing connected pieces to a connected hub at single points (minimal to minimal, or maximal "
        "to maximal) glues the order complexes at single vertices, as for the wedge; the result is "
        "homotopy equivalent to the wedge of the hub and the pieces (a connected CW complex with "
        "finitely many vertices identified to one point is unchanged up to homotopy after "
        "contracting a tree of paths)"),
    "double-cover": (
        "the poset of pairs (x, s) with (x, s) ≤ (y, t) iff x ≤ y and t = s + φ(x, y), for an F₂ cocycle φ "
        "on comparable pairs, has as order complex the double cover of the base's order complex given "
        "by φ; the fundamental group of the cover is the kernel of the induced homomorphism to Z/2, and "
        "a covering space of an aspherical space is aspherical"),
}

# name: (generators, relators, value of φ on each generator loop, the kernel, aspherical, reason).
COVERS: dict[str, tuple[int, list[list[int]], list[int], Group, bool | None, str]] = {
    "klein": (2, [[1, 2, -1, 2]], [0, 1],
              Group("index-two subgroup <a, b²> of the Klein bottle group", False, False, False, True),
              True,
              ("the Klein bottle ⟨a, b | aba⁻¹b⟩ with a ↦ 0, b ↦ 1: the kernel contains a and b², and "
              "ab²a⁻¹ = (aba⁻¹)² = b⁻² ≠ b², so it is nonabelian, infinite and torsion-free (a subgroup of "
              "a torsion-free group); a cover of an aspherical space is aspherical")),
    "z2": (2, [[1, 1], [2, 2], [1, 2, -1, -2]], [0, 1], fc.cyclic_group(2), False,
           ("⟨a, c | a², c², [a, c]⟩ = Z/2 × Z/2 with a ↦ 0, c ↦ 1: the kernel is Z/2 × 1; a finite nontrivial "
           "π₁ is not torsion-free, so a finite-dimensional complex with it is not aspherical")),
    "s3": (2, [[1, 1], [2, 2], [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]], [1, 0],
           Group("symmetric group S3", False, False, True, False), False,
           ("⟨x, y | x², y², (xy)⁶⟩ is the dihedral group of order 12 (Coxeter); with x ↦ 1, y ↦ 0 the kernel "
           "is generated by the reflections y and xyx, whose product (yx)² has order 3, so it is the "
           "dihedral group of order 6, S₃: finite, nonabelian, with torsion")),
    "binary-icosahedral": (
        3, [[1, 1, -2, -2, -2], [1, 1, -1, 2, -1, 2, -1, 2, -1, 2, -1, 2], [3, 3], [1, 3, -1, -3],
            [2, 3, -2, -3]], [0, 0, 1],
        Group("binary icosahedral group (order 120)", False, False, True, False), False,
        ("the binary icosahedral presentation of finite_poset_constructions (Coxeter–Moser) with a "
        "central generator c of order two presents 2I × Z/2; with r, s ↦ 0, c ↦ 1 the kernel is 2I × 1: "
        "perfect, finite, nonabelian, with an element of order two")),
}


# ---------------------------------------------------------------- building

def has_new_op(term) -> bool:
    if isinstance(term, str):
        return False
    if term.get("op") in NEW_OPS:
        return True
    return any(has_new_op(t) for t in _children(term))


def _children(term) -> list:
    if isinstance(term, str):
        return []
    out = []
    of = term.get("of")
    if isinstance(of, list):
        out += of
    elif of is not None:
        out.append(of)
    if term.get("op") == "attach":
        out.append(term["hub"])
        out += [a["of"] for a in term["attach"]]
    return out


def crown(n: int) -> Order:
    """Minimal points 0..n-1, maximal point n + i above i and i + 1 (mod n)."""
    if n < 2:
        raise ValueError("a crown needs n ≥ 2")
    lower = [1 << i for i in range(n)] + [1 << (n + i) | 1 << i | 1 << ((i + 1) % n) for i in range(n)]
    return tuple(lower)


def is_minimal(order: Order, x: int) -> bool:
    return order[x] == 1 << x


def is_maximal(order: Order, x: int) -> bool:
    return not any(row >> x & 1 for i, row in enumerate(order) if i != x)


def attach_orders(hub: Order, pieces: Sequence[tuple[int, Order, int, str]]) -> Order:
    """Glue each piece's point p to the hub point h (both minimal, or both maximal)."""
    lower = list(hub)
    glued = set()
    for h, piece, p, mode in pieces:
        test = is_minimal if mode == "min" else is_maximal
        if not (test(hub, h) and test(piece, p)):
            raise ValueError(f"attach: points must both be {mode}imal")
        if h in glued:
            raise ValueError("attach: one piece per hub point")
        glued.add(h)
        offset = len(lower)
        index = {}
        for j in range(len(piece)):
            if j == p:
                index[j] = h
            else:
                index[j] = len(lower)
                lower.append(0)
        del offset
        for j, row in enumerate(piece):
            k = index[j]
            lower[k] |= sum(1 << index[i] for i in bits(row))
    for j in range(len(lower)):
        lower[j] |= 1 << j
    # Transitive closure (only needed when a hub point gains lower points in max mode).
    changed = True
    while changed:
        changed = False
        for j in range(len(lower)):
            closed = lower[j]
            for i in bits(lower[j] ^ (1 << j)):
                closed |= lower[i]
            if closed != lower[j]:
                lower[j], changed = closed, True
    return relabel(lower)


def _cocycle(order: Order, loops: Sequence[tuple[list[tuple[int, int]], int]]) -> dict[tuple[int, int], int]:
    """An F₂ cocycle on the strict comparable pairs with prescribed sums over the given loops."""
    pairs = [(x, y) for y, row in enumerate(order) for x in bits(row) if x != y]
    var = {pair: k for k, pair in enumerate(pairs)}
    nvar = len(pairs)
    equations = []  # (mask over variables, right-hand side)
    for y, row in enumerate(order):
        for x in bits(row ^ (1 << y)):
            for z in bits(order[x] ^ (1 << x)):
                # z < x < y: φ(z,x) + φ(x,y) + φ(z,y) = 0
                equations.append((1 << var[z, x] | 1 << var[x, y] | 1 << var[z, y], 0))
    for edges, value in loops:
        mask = 0
        for a, b in edges:
            mask ^= 1 << var[(a, b) if order[b] >> a & 1 else (b, a)]
        equations.append((mask, value))
    pivots: dict[int, tuple[int, int]] = {}
    for mask, rhs in equations:
        for col, (pmask, prhs) in pivots.items():
            if mask >> col & 1:
                mask ^= pmask
                rhs ^= prhs
        if not mask:
            if rhs:
                raise ValueError("no cocycle with the prescribed loop values")
            continue
        col = mask.bit_length() - 1
        for c, (pmask, prhs) in list(pivots.items()):
            if pmask >> col & 1:
                pivots[c] = (pmask ^ mask, prhs ^ rhs)
        pivots[col] = (mask, rhs)
    # Free variables are 0; each pivot row then reads x_col = rhs (row reduced).
    solution = [0] * nvar
    for col, (_, rhs) in pivots.items():
        solution[col] = rhs
    return {pair: solution[k] for pair, k in var.items()}


def double_cover(name: str) -> Order:
    generators, relators, values = COVERS[name][:3]
    base = presentation_complex(generators, relators)
    first_graph = sum(4 * len(r) for r in relators)
    v = first_graph
    loops = []
    for i in range(generators):
        p = first_graph + 1 + 3 * i
        e0, e1 = p + 1, p + 2
        loops.append(([(v, e0), (p, e0), (p, e1), (v, e1)], values[i]))
    phi = _cocycle(base, loops)
    n = len(base)
    lower = [0] * (2 * n)
    for y, row in enumerate(base):
        for s in (0, 1):
            mask = 1 << (2 * y + s)
            for x in bits(row ^ (1 << y)):
                mask |= 1 << (2 * x + (s ^ phi[x, y]))
            lower[2 * y + s] = mask
    out = tuple(lower)
    assert fc.is_linear_extension(out)
    return out


def sym_build(term) -> Order:
    return _sym_build_cached(json.dumps(term, sort_keys=True))


@cache
def _sym_build_cached(key: str) -> Order:
    return _sym_build(json.loads(key))


def _sym_build(term) -> Order:
    if not has_new_op(term):
        return fc.build(term)
    op = term["op"]
    if op == "crown":
        return crown(term["n"])
    if op == "double-cover":
        return double_cover(term["name"])
    if op == "attach":
        hub = sym_build(term["hub"])
        pieces = []
        for a in term["attach"]:
            piece = sym_build(a["of"])
            mode = a.get("mode", "min")
            p = a.get("point", 0 if mode == "min" else len(piece) - 1)
            pieces.append((a["at"], piece, p, mode))
        return attach_orders(hub, pieces)
    if op == "disjoint-union":
        return fc.disjoint(*map(sym_build, term["of"]))
    if op == "add-beat-points":
        return fc.add_beat_points(sym_build(term["of"]), term["beats"], term.get("below", ()),
                                  term.get("copies", 1))
    if op == "add-maximal-points":
        return fc.add_maximal_points(sym_build(term["of"]), term["above"])
    if op == "suspension":
        return fc.suspension(sym_build(term["of"]))
    if op == "semiregularise":
        return fc.semiregularise(sym_build(term["of"]))
    if op == "dual":
        return relabel(upper_sets(sym_build(term["of"])))
    if op == "beat-extension":
        return fc.beat_extension(sym_build(term["of"]), term["steps"])
    if op == "wedge":
        out = sym_build(term["of"][0])
        for t in term["of"][1:]:
            out = fc.wedge_posets(out, sym_build(t))
        return out
    if op == "product":
        out = sym_build(term["of"][0])
        for t in term["of"][1:]:
            out = fc.product_posets(out, sym_build(t))
        return out
    raise ValueError(f"unknown operator {op}")


# ---------------------------------------------------------------- homotopy

def sym_homotopy(term) -> list[Component]:
    return list(_sym_homotopy_cached(json.dumps(term, sort_keys=True)))


@cache
def _sym_homotopy_cached(key: str) -> tuple[Component, ...]:
    return tuple(_sym_homotopy(json.loads(key)))


def _sym_homotopy(term) -> list[Component]:
    if not has_new_op(term):
        return fc.homotopy(term)
    op = term["op"]
    if op == "crown":
        return [Component(fc.CIRCLE.homology, fc.CIRCLE.pi1, True, frozenset({"crown"}))]
    if op == "double-cover":
        _, _, _, group, aspherical, _ = COVERS[term["name"]]
        computed = fc.computed_components(sym_build(term))
        return _with_rule(merge(computed, [Component(None, group, aspherical, frozenset())]),
                          "double-cover")
    if op == "attach":
        hub = sym_homotopy(term["hub"])
        if len(hub) != 1:
            raise ValueError("the hub must be connected")
        out = hub[0]
        for a in term["attach"]:
            piece = sym_homotopy(a["of"])
            if len(piece) != 1:
                raise ValueError("attached pieces must be connected")
            out = wedge(out, piece[0])
        return _with_rule([out], "attach")
    if op == "disjoint-union":
        return [c for t in term["of"] for c in sym_homotopy(t)]
    if op in ("add-beat-points", "add-maximal-points", "semiregularise", "beat-extension"):
        return _with_rule(sym_homotopy(term["of"]), "beat-points")
    if op == "dual":
        return _with_rule(sym_homotopy(term["of"]), "dual")
    if op == "suspension":
        return fc.suspend(sym_homotopy(term["of"]))
    if op == "wedge":
        parts = [sym_homotopy(t) for t in term["of"]]
        if any(len(p) != 1 for p in parts):
            raise ValueError("wedges are taken of connected spaces")
        out = parts[0][0]
        for p in parts[1:]:
            out = wedge(out, p[0])
        return [out]
    if op == "product":
        out = [POINT]
        for t in term["of"]:
            out = [fc.product(a, b) for a in out for b in sym_homotopy(t)]
        return out
    raise ValueError(f"no transfer rule for {op}")


def full_row(term, order: Order | None = None, computed: dict | None = None) -> dict:
    """As `finite_poset_constructions.full_row`, for terms with the new operators."""
    order = sym_build(term) if order is None else order
    if computed is None:
        computed = evaluate(order, has_fixed_point_free_map=sat_fixed_point_free_map)
    components = sym_homotopy(term)
    derived = derived_values(components)
    values, source = {}, {}
    for p in PROPERTIES:
        c, d = computed[p], derived.get(p)
        if c is not None and d is not None and c != d:
            raise ValueError(f"{p}: evaluator {c}, transfer rules {d}")
        values[p] = c if c is not None else d
        source[p] = ("computed+derived" if c is not None and d is not None else "computed"
                     if c is not None else "derived" if d is not None else "undecided")
    return {
        "values": values,
        "source": source,
        "undecided": [p for p in PROPERTIES if values[p] is None],
        "euler_characteristic": sum(_euler(c.homology) for c in components),
        "components": [{"homology": [[b, list(t)] for b, t in c.homology], "pi1": c.pi1.name,
                        "aspherical": c.aspherical} for c in components],
        "rules": sorted(set().union(*(c.rules for c in components))) if components else [],
    }


# ---------------------------------------------------------------- symmetry

def fixed_point_free_automorphism(order: Order, seconds: float = 5.0) -> tuple[int, ...] | None:
    up = upper_sets(order)
    try:
        for g in automorphisms(order, up, fixed_point_free=True,
                               check_budget=fd.deadline_budget(seconds)):
            return g
    except fd._Timeout:
        return None
    return None


def cycle_orbits(g: Sequence[int]) -> list[list[int]]:
    seen, out = set(), []
    for x in range(len(g)):
        if x in seen:
            continue
        orbit, y = [], x
        while y not in seen:
            seen.add(y)
            orbit.append(y)
            y = g[y]
        out.append(orbit)
    return out


# ---------------------------------------------------------------- the pool of models

def S(term) -> dict:
    return {"op": "suspension", "of": term}


def pres(name: str) -> dict:
    return {"op": "presentation", "name": name}


def min_wedge(*terms) -> object:
    out = terms[0]
    for t in terms[1:]:
        out = fd.min_wedge(out, t)
    return out


CIRCLE_T = "circle-4"
S2_T = S("circle-4")
S3_T = S(S("circle-4"))
M_T = S(pres("z2"))  # the Moore space M(Z/2, 2)

# Pieces: connected spaces to attach (name, term). Suspension models have dimension at most one;
# min-wedges of them too.
PIECE_ATOMS = {
    "S1": CIRCLE_T, "S2": S2_T, "S3": S3_T, "M": M_T, "RP2": pres("z2"), "K": pres("klein-bottle"),
    "P2I": pres("binary-icosahedral"), "Hig": pres("higman"), "PS3": pres("s3"), "T": pres("torus"),
    # Weakly contractible, not contractible: a nine-point poset of the exhaustive search, and S(P(2I)).
    "W9": {"op": "covers", "n": 9, "covers": [[0, 3], [1, 3], [0, 4], [2, 4], [1, 5], [2, 5], [3, 6],
                                              [4, 6], [3, 7], [5, 7], [3, 8], [4, 8], [5, 8]]},
    "SP2I": S(pres("binary-icosahedral")),
}

HUBS = {
    "C4": CIRCLE_T, "C6": {"op": "crown", "n": 3}, "S2": S2_T, "S3": S3_T,
    "covK": {"op": "double-cover", "name": "klein"}, "covZ2": {"op": "double-cover", "name": "z2"},
    "covS3": {"op": "double-cover", "name": "s3"},
    "cov2I": {"op": "double-cover", "name": "binary-icosahedral"},
    # Products with a circle factor: the rotation of the circle has no fixed point.
    "T2": {"op": "product", "of": [CIRCLE_T, CIRCLE_T]},
    "S1vS1xS1": {"op": "product", "of": [min_wedge(CIRCLE_T, CIRCLE_T), CIRCLE_T]},
    "S1xRP2": {"op": "product", "of": [CIRCLE_T, pres("z2")]},
}


def pieces(max_points: int = 120) -> dict[str, object]:
    """Attachable pieces: atoms and min-wedges of up to three atoms (smallest first)."""
    small = ["S1", "S2", "S3", "M", "RP2"]
    big = ["W9", "SP2I"]
    out = dict(PIECE_ATOMS)
    for k in (2, 3):
        for combo in itertools.combinations_with_replacement([a for a in PIECE_ATOMS if a not in big], k):
            if sum(1 for c in combo if c not in small) > 1:
                continue
            out["v".join(combo)] = min_wedge(*(PIECE_ATOMS[c] for c in combo))
    return {name: t for name, t in out.items() if len(sym_build(t)) <= max_points}


@cache
def hub_data(name: str) -> tuple[Order, tuple[int, ...] | None, list[tuple[str, list[int]]]]:
    """The hub's order, a fixed-point-free automorphism, and its free orbits of extremal points."""
    order = sym_build(HUBS[name])
    g = fixed_point_free_automorphism(order, seconds=20.0)
    orbits = []
    if g is not None:
        cycles = cycle_orbits(g)
        # At most two orbits of minimal points and two of maximal points (the key does not
        # depend on which free orbit is used, only on its size).
        for mode, test in (("min", is_minimal), ("max", is_maximal)):
            orbits += [(mode, orbit) for orbit in cycles if all(test(order, x) for x in orbit)][:2]
    return order, g, orbits


def attach_term(hub: str, attachments: Sequence[tuple[int, object]]) -> dict:
    """Attach piece terms at the free orbits with the given indices."""
    _, _, orbits = hub_data(hub)
    entries = []
    for index, piece in attachments:
        mode, orbit = orbits[index]
        entries += [{"at": h, "of": piece, "mode": mode} for h in orbit]
    return {"op": "attach", "hub": HUBS[hub], "attach": entries}


def key_from_components(comps: Sequence[Component], h_space: bool) -> tuple | None:
    """The core-invariant key by the transfer rules, for a space with a fixed-point-free homeomorphism."""
    d = derived_values(comps)
    if any(d[p] is None for p in d):
        return None
    values = dict(d)
    values["fixed-point-property"] = False
    values["h-space"] = h_space
    return tuple(values[p] for p in CORE_INVARIANT)


@cache
def size_of(key: str) -> int:
    return len(sym_build(json.loads(key)))


def term_size(term) -> int:
    if isinstance(term, dict) and term.get("op") == "attach":
        return term_size(term["hub"]) + sum(term_size(a["of"]) - 1 for a in term["attach"])
    if isinstance(term, dict) and term.get("op") == "disjoint-union":
        return sum(term_size(t) for t in term["of"])
    return size_of(json.dumps(term, sort_keys=True))


class Model:
    """A candidate base: a term, its components by the transfer rules, and its size."""

    def __init__(self, name: str, term, h_space: bool = False):
        self.name, self.term, self.h_space = name, term, h_space
        self.components = sym_homotopy(term)
        self.size = term_size(term)

    def key(self) -> tuple | None:
        return key_from_components(self.components, self.h_space)


def connected_models(max_points: int = 330) -> list[Model]:
    """Hubs with pieces attached along one or two free orbits; one model per signature."""
    best: dict[tuple, list[Model]] = {}
    ps = pieces()
    plain = [n for n in ps if "v" not in n]
    for hub in HUBS:
        _, g, orbits = hub_data(hub)
        if g is None:
            continue
        plans = [[]] + [[(i, pn)] for i in range(len(orbits)) for pn in ps]
        plans += [[(i, a), (j, b)] for i, j in itertools.permutations(range(len(orbits)), 2)
                  for a in ps for b in plain]
        for plan in plans:
            t = attach_term(hub, [(i, ps[pn]) for i, pn in plan]) if plan else HUBS[hub]
            if term_size(t) > max_points:
                continue
            name = hub + ("[" + ",".join(f"{orbits[i][0]}{i}:{pn}" for i, pn in plan) + "]" if plan else "")
            try:
                m = Model(name, t)
            except (ValueError, AssertionError):
                continue
            # Keep the smallest three per (key, hub) and per (key, all attachments at minimal points).
            dim_one = all(orbits[i][0] == "min" for i, _ in plan)
            for sig in ((m.key(), hub), (m.key(), dim_one)):
                group = best.setdefault(sig, [])
                group.append(m)
                group.sort(key=lambda x: x.size)
                del group[3:]
    out, seen = [], set()
    for group in best.values():
        for m in group:
            if id(m) not in seen:
                seen.add(id(m))
                out.append(m)
    return out


# ---------------------------------------------------------------- targets

def target_rows(frontier: dict) -> list[dict]:
    """Unwitnessed rows whose key has a witness, without the conjecture-C1 rows."""
    witnessed, unwitnessed = fd.frontier_rows(frontier)
    keys = {fd.key_of(r) for r in witnessed}
    out = []
    for r in unwitnessed:
        if fd.key_of(r) not in keys:
            continue
        if (r["connected"] and r["fixed-point-property"] and r["dim-at-most-one"]
                and not r["simply-connected"]):
            continue
        out.append(r)
    return out


# ---------------------------------------------------------------- search

def make_state(name: str, term) -> fd.State:
    order = sym_build(term)
    return fd.State(name, term, list(order), (1 << len(order)) - 1)


def extend_through_insertions(sigma: dict[int, int], state: fd.State, steps: Sequence[dict]) -> dict | None:
    """Extend an automorphism through a set of insertions that it permutes (new labels in order)."""
    n = len(state.lower)
    index = {json.dumps(step, sort_keys=True): n + k for k, step in enumerate(steps)}
    out = dict(sigma)
    for k, step in enumerate(steps):
        image = index.get(json.dumps(fd.map_step(step, sigma), sort_keys=True))
        if image is None:
            return None
        out[n + k] = image
    return out


class SymmetricSearch(fd.KeySearch):
    """KeySearch without the doubling (which builds through `build`).

    Before the generic macros, each seed is semiregularised and rigidified along the
    fixed-point-free automorphism of the construction, found once on the seed with a
    long budget and carried through the insertions (a search on the large decorated
    states tends to run out of time).
    """

    def __init__(self, *args, **kwargs):
        kwargs["double"] = False
        super().__init__(*args, **kwargs)

    def macro_states(self, seed: fd.State, stop: float):
        order, labels = seed.order()
        g = fixed_point_free_automorphism(order, seconds=60.0)
        if g is not None:
            sigma = {labels[i]: labels[g[i]] for i in range(len(order))}
            steps = fd.semiregularise_steps(seed)
            semi = seed.apply(steps)
            semi_sigma = extend_through_insertions(sigma, seed, steps) if semi is not None else None
            for start, s in ((seed, sigma), (semi, semi_sigma)):
                if start is None or s is None:
                    continue
                yield start
                for gadget in ("inner", "pendant", "chain-above", "chain-below"):
                    if time.monotonic() > stop:
                        return
                    yield from fd.rigidify(start, gadget, sigma=s, max_points=self.max_points)
        yield from super().macro_states(seed, stop)


def verify(state: fd.State, target: dict, seconds: float = 300.0) -> dict | None:
    recipe = state.recipe()
    order = sym_build(recipe)
    budget = fd.deadline_budget(seconds)
    try:
        computed = evaluate(order, check_budget=budget, has_fixed_point_free_map=lambda d, u:
                            sat_fixed_point_free_map(d, u, seconds=seconds))
    except fd._Timeout as error:
        raise TimeoutError("verification ran out of time") from error
    row = full_row(recipe, order, computed)
    if row["undecided"] or any(row["values"][p] != target[p] for p in PROPERTIES):
        return None
    return {"name": f"sym:{state.base}+{len(state.steps)}", "n": len(order), "covers": covers(order),
            "values": row["values"], "recipe": recipe, "source": row["source"],
            "homotopy": row["components"], "transfer_rules": row["rules"]}


def search_key(key: tuple, targets: list[dict], bases: list[tuple[str, object, int]], *,
               seconds: float, seed: int, max_points: int = 400) -> dict:
    rng = random.Random(seed)
    states = []
    for name, term, _ in bases:
        try:
            states.append(make_state(name, term))
        except ValueError:
            continue
    vectors = {fd.vector_of(t): t for t in targets}
    search = SymmetricSearch(set(vectors), rng, max_points=max_points, seconds=seconds)
    started = time.monotonic()
    search.run(states)
    witnesses, failures = [], []
    for vector, state in search.found.items():
        try:
            result = verify(state, vectors[vector])
        except (ValueError, TimeoutError, AssertionError) as error:
            result = None
            failures.append(repr(error))
        if result is None:
            failures.append(json.dumps(state.recipe())[:300])
        else:
            witnesses.append(result)
    return {"key": list(key), "targets": len(targets), "bases": [b[0] for b in bases],
            "found": len(witnesses), "failures": failures, "evaluated": search.evaluated,
            "seconds": round(time.monotonic() - started, 1), "witnesses": witnesses}


def _search_job(args: tuple) -> dict:
    key, targets, bases, options = args
    try:
        return search_key(key, targets, bases, **options)
    except Exception as error:  # keep the batch going; the error is reported
        return {"key": list(key), "targets": len(targets), "found": 0, "error": repr(error),
                "witnesses": [], "failures": []}


def _summary(m: Model) -> tuple:
    """What a block contributes to the key of a disconnected union (componentwise, and χ)."""
    comps = m.components
    every = lambda f: all(f(c) for c in comps)
    return (every(lambda c: c.aspherical), every(lambda c: c.pi1.abelian), every(lambda c: c.pi1.finite),
            every(lambda c: c.pi1.torsion_free), not any(t for c in comps for _, t in c.homology),
            every(lambda c: len(c.homology) < 2 or c.homology[1] == (0, ())), m.h_space,
            sum(_euler(c.homology) for c in comps))


def union_models(connected: Sequence[Model], wanted: set, max_points: int = 330,
                 per_key: int = 6) -> list[Model]:
    """Disconnected models whose every component is moved by a fixed-point-free homeomorphism.

    Blocks: connected models with a fixed-point-free automorphism, and pairs X ⊔ X of any connected
    piece or of a point (the swap). Unions of up to four blocks whose key is wanted, smallest first
    (dynamic programming over the componentwise summary).
    """
    blocks: dict[tuple, list[Model]] = defaultdict(list)
    candidates = list(connected)
    point = {"op": "covers", "n": 1, "covers": []}
    candidates.append(Model("ptx2", {"op": "disjoint-union", "of": [point, point]}, h_space=True))
    for name, term in pieces(max_points=160).items():
        candidates.append(Model(f"{name}x2", {"op": "disjoint-union", "of": [term, term]}))
    for m in candidates:
        if any(c.aspherical is None or None in (c.pi1.abelian, c.pi1.finite, c.pi1.torsion_free)
               for c in m.components):
            continue
        blocks[_summary(m)].append(m)
    reps = [sorted(ms, key=lambda m: m.size)[:2] for ms in blocks.values()]
    reps = [m for ms in reps for m in ms]
    # states: summary -> list of (size, combo), combos of 1..4 blocks
    def combine(a: tuple, b: tuple) -> tuple:
        return tuple(x and y for x, y in zip(a[:6], b[:6])) + (a[6] or b[6], a[7] + b[7])

    layer = {}
    for m in reps:
        layer.setdefault(_summary(m), []).append((m.size, (m,)))
    states = {k: sorted(v, key=lambda e: e[0])[:per_key] for k, v in layer.items()}
    frontier = dict(states)
    for _ in range(3):
        new: dict[tuple, list] = defaultdict(list)
        for summary, entries in frontier.items():
            for size, combo in entries:
                for m in reps:
                    if m.size + size > max_points:
                        continue
                    new[combine(summary, _summary(m))].append((size + m.size, combo + (m,)))
        frontier = {}
        for k, v in new.items():
            merged = sorted(states.get(k, []) + v, key=lambda e: e[0])
            unique, seen = [], set()
            for e in merged:
                tag = tuple(sorted(m.name for m in e[1]))
                if tag not in seen:
                    seen.add(tag)
                    unique.append(e)
            states[k] = unique[:per_key]
            frontier[k] = [e for e in v if e in states[k]]
    out = []
    for entries in states.values():
        for size, combo in entries:
            comps = [c for b in combo for c in b.components]
            if len(comps) < 2:
                continue
            key = key_from_components(comps, any(b.h_space for b in combo))
            if key not in wanted:
                continue
            terms = []
            for b in combo:
                t = b.term
                terms += t["of"] if isinstance(t, dict) and t.get("op") == "disjoint-union" else [t]
            out.append(Model("+".join(b.name for b in combo), {"op": "disjoint-union", "of": terms},
                             h_space=any(b.h_space for b in combo)))
    return out


def reverify_one(w: dict) -> str | None:
    """Rebuild a witness from its recipe and re-evaluate it; an error message or None."""
    try:
        order = sym_build(w["recipe"])
        if len(order) != w["n"] or covers(order) != w["covers"]:
            return f"{w['name']}: rebuilt poset differs"
        row = full_row(w["recipe"], order)
    except Exception as error:  # report, do not stop
        return f"{w['name']}: {error!r}"
    if row["undecided"] or row["values"] != w["values"]:
        return f"{w['name']}: values differ"
    return None


def reverify(path: Path, jobs: int) -> None:
    witnesses = json.loads(path.read_text())["witnesses"]
    from multiprocessing import Pool
    with Pool(jobs) as workers:
        errors = [e for e in workers.map(reverify_one, witnesses) if e]
    for e in errors:
        print(e, file=sys.stderr)
    print(f"{len(witnesses) - len(errors)}/{len(witnesses)} re-verified", file=sys.stderr)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--frontier", type=Path, required=True)
    parser.add_argument("--output", "-o", type=Path, required=True,
                        help="witness report (rewritten after every key; resumed if present)")
    parser.add_argument("--seconds", type=float, default=120.0, help="decoration search time per key")
    parser.add_argument("--max-bases", type=int, default=6)
    parser.add_argument("--max-points", type=int, default=400)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--list", action="store_true", help="only list the bases chosen per key")
    parser.add_argument("--extra", type=Path,
                        help="JSON list of extra bases {name, term, h_space} (tried first for their key)")
    parser.add_argument("--connected-only", action="store_true")
    parser.add_argument("--disconnected-only", action="store_true")
    parser.add_argument("--reverify", action="store_true",
                        help="rebuild and re-evaluate every witness of the output report, then stop")
    args = parser.parse_args()
    if args.reverify:
        reverify(args.output, args.jobs)
        return

    frontier = json.loads(args.frontier.read_text())
    previous = (json.loads(args.output.read_text()) if args.output.exists()
                else {"witnesses": [], "keys": []})
    have = {tuple(w["values"][p] for p in PROPERTIES) for w in previous["witnesses"]}
    rows = [r for r in target_rows(frontier) if tuple(r[p] for p in PROPERTIES) not in have]
    if args.connected_only:
        rows = [r for r in rows if r["connected"]]
    if args.disconnected_only:
        rows = [r for r in rows if not r["connected"]]
    targets: dict[tuple, list[dict]] = defaultdict(list)
    for r in rows:
        targets[fd.key_of(r)].append(r)
    print(f"{len(rows)} target rows over {len(targets)} keys", file=sys.stderr, flush=True)

    connected = connected_models()
    print(f"{len(connected)} connected models", file=sys.stderr, flush=True)
    models = list(connected)
    if any(not k[CORE_INVARIANT.index("connected")] for k in targets):
        models += union_models(connected, set(targets))
    extra = []
    if args.extra:
        extra = [Model(e["name"], e["term"], h_space=e.get("h_space", False))
                 for e in json.loads(args.extra.read_text())]
    by_key: dict[tuple, list[Model]] = defaultdict(list)
    for m in extra:
        if (key := m.key()) in targets:
            by_key[key].append(m)
    for m in models:
        key = m.key()
        if key in targets:
            by_key[key].append(m)
    jobs = []
    for i, key in enumerate(sorted(targets, key=lambda k: -len(targets[k]))):
        pinned = [m for m in by_key.get(key, []) if m in extra]
        chosen = pinned + sorted((m for m in by_key.get(key, []) if m not in extra),
                                 key=lambda m: m.size)[:max(args.max_bases - len(pinned), 1)]
        bases = [(m.name, m.term, m.size) for m in chosen]
        label = " ".join(p for p, v in zip(CORE_INVARIANT, key) if v)
        print(f"key [{label}] {len(targets[key])} targets; bases: "
              + ", ".join(f"{b[0]} ({b[2]})" for b in bases), file=sys.stderr, flush=True)
        if bases:
            jobs.append((key, targets[key], bases,
                         {"seconds": args.seconds, "seed": args.seed + i, "max_points": args.max_points}))
    if args.list:
        return
    report = {"properties": list(PROPERTIES),
              "note": "symmetric models (finite_t0_symmetric_witnesses.py) and their equivariant "
                      "decorations, each rebuilt from its recipe and evaluated (full_row)",
              "witnesses": previous["witnesses"], "keys": previous.get("keys", [])}

    def save() -> None:
        args.output.write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")

    def record(result: dict) -> None:
        report["witnesses"].extend(result.pop("witnesses"))
        report["keys"].append(result)
        save()
        label = " ".join(p for p, v in zip(CORE_INVARIANT, result["key"]) if v)
        print(f"key [{label}]: {result['found']}/{result['targets']} ({result.get('evaluated', 0)} "
              f"evaluated, {result.get('seconds')} s)" + (f" ERROR {result['error']}" if "error" in result
                                                           else "")
              + (f" {len(result['failures'])} failures" if result.get("failures") else ""),
              file=sys.stderr, flush=True)

    if args.jobs > 1:
        from multiprocessing import Pool
        with Pool(args.jobs) as workers:
            for result in workers.imap_unordered(_search_job, jobs):
                record(result)
    else:
        for job in jobs:
            record(_search_job(job))


if __name__ == "__main__":
    main()
