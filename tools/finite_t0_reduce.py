"""Multi-target test-case reduction of the finite T₀ witnesses of the 32-property study.

Every allowed row (a 32-bit profile, `M1-allowed-rows.json`) is a target, and `best[row]` is the
smallest known finite poset realising it. The reducer shrinks witnesses by local moves and
accepts any evaluated candidate for *any* row it is established to realise when it is smaller
than that row's current best ("spray"). The design is the owner's; the note is
`notes/finite-spaces-study/witness-reduction.md`.

* **Order.** Shortlex on (points, strictly comparable pairs, canonical encoding), the encoding
  being the sorted list of covering pairs after canonical relabelling (`canonical`: colour
  refinement on the cover graph started from depth and height, so every canonical labelling is
  a linear extension, then individualisation-refinement with automorphism pruning and a node
  budget). Equal encodings always mean isomorphic posets; an inexact (budget-limited) form only
  costs missed cache hits. Candidates are cached by canonical form.
* **Passes** (`PASSES`), coarse to fine: delete blocks of points (bisection), single points,
  beat points, weak points; contract a covering pair; delete a covering pair; chain-to-V;
  move the lower end of a covering pair (same counts, lower encoding); swap a component of a
  disconnected witness for a smaller one with the same component profile. After every accepted
  candidate its beat core is evaluated as a candidate too.
* **Preservation** (`PRESERVED`). A move declares the coordinates it is known to preserve and
  their values are carried from the parent with provenance; nothing carried is recomputed.
  A single-point deletion is classified by what it is: deleting a beat point is a beat-point
  deletion, deleting a weak point a weak-point deletion.
* **Evaluation** (`Evaluator`): coordinate groups in three tiers; after each step the rows that
  are consistent with the values so far and whose best is larger than the candidate are kept,
  and evaluation stops when none is left. Tier 1: order coordinates, Euler characteristic,
  H-space, core isomorphism with an established space, sparse homology, automorphisms, the
  cheap fixed-point rules, a short SAT run. Tier 2: π₁ (simplicial collapses to a graph,
  edge-path presentation, Tietze
  simplification, `finite_t0_pi1_certificates.targets()` matching, then the group automations
  of `analyse_group`), the three rule modules (`RULE_STEPS`: `finite_t0_rules_groups`,
  `finite_t0_rules_aspherical`, `finite_t0_rules_finite`, cheapest first, each only while a
  π₁ or asphericity coordinate is undecided; their results are checked against every
  established value and discarded on a disagreement, see `Evaluator.step_rules`), longer
  automorphism and SAT runs, the propagation search. Tier 3: a candidate with an unknown
  coordinate goes to the pending pool and is never accepted.
* **Adopting outside witnesses** (`adopt`): posets from other tools (the random sampler's hits,
  the rule rounds' settled candidates) are re-evaluated from scratch by this evaluator and
  merged only when realised, matching their claimed row and smaller; `run` must be stopped.
* **Upper bound.** Optionally (on by default, `--no-theory` turns it off) a coordinate is also
  established when every allowed row consistent with the values so far agrees on it: every
  finite T₀ space realises an allowed row (`ncard_realisedRows_le`, Lean). Its evidence is
  `upper-bound`.

Usage, from the repository root (`W=work/finite-poset-study`):

    uv run tools/finite_t0_reduce.py prepare            # collect the stored witnesses (once)
    uv run tools/finite_t0_reduce.py run --jobs 8 [--rows R ...] [--group xbxc] [--max-points N]
        [--seconds-per-row S] [--rounds K]
    uv run tools/finite_t0_reduce.py table              # the size table, before and after
    uv run tools/finite_t0_reduce.py adopt FILE ... [--report R] [--dry-run]   # run stopped

State lives in `$W/reduced-witnesses.json`, `$W/reduction-pending.json` and
`$W/RED-progress.json` (atomic writes; an interruption loses at most the rows in flight), the
event log in `$W/RED-log.jsonl`. Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from collections.abc import Callable, Iterable, Iterator, Sequence
from contextlib import contextmanager
from dataclasses import dataclass, field
import glob
import hashlib
import heapq
import json
from math import gcd
import os
from pathlib import Path
import signal
import sys
import time
from types import SimpleNamespace

sys.path.insert(0, str(Path(__file__).parent))
sys.setrecursionlimit(max(sys.getrecursionlimit(), 100_000))
if __name__ == "__main__":
    # The rule modules (`finite_t0_rules_*`) import this file as `finite_t0_reduce`; run as a
    # script, make that the same module object, so that its classes (Timeout, ...) are shared.
    sys.modules.setdefault("finite_t0_reduce", sys.modules[__name__])

from finite_poset_search import (  # noqa: E402
    PROPERTIES, Order, automorphism_properties, bits, connected_components, decoration_values,
    upper_sets,
)

STUDY = Path("work/finite-poset-study")
ALLOWED = STUDY / "M1-allowed-rows.json"
OUT = STUDY / "reduced-witnesses.json"
PENDING = STUDY / "reduction-pending.json"
PROGRESS = STUDY / "RED-progress.json"
LOG = STUDY / "RED-log.jsonl"
# Exact canonical digests of spaces deferred to the open problems list.
DEFERRED_DIGESTS = {
    "22851dff2978daceba395f053e6679a22ad99dd6",  # finite-presentation-22851dff
}
INDEX = {p: i for i, p in enumerate(PROPERTIES)}
NPROP = len(PROPERTIES)

ORDER_COORDS = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete", "uniquely-homogeneous",
    "normal", "completely-normal", "semiregular", "extremally-disconnected", "dim-at-most-one",
    "connected", "hereditarily-connected", "hyperconnected", "ultraconnected", "biconnected",
    "has-dispersion-point",
)
AUT_COORDS = ("rigid", "abelian-homeomorphism-group", "homeomorphism-fixed-point-property")
HOMOLOGY_COORDS = ("acyclic", "rationally-acyclic", "torsion-free-homology", "trivial-first-homology")
PI1_COORDS = ("simply-connected", "abelian-fundamental-group", "finite-fundamental-group",
              "torsion-free-fundamental-group")
FPP = "fixed-point-property"
ASPH = "aspherical"
CHI = "euler-characteristic-zero"
HSPACE = "h-space"
assert set(ORDER_COORDS + AUT_COORDS + HOMOLOGY_COORDS + PI1_COORDS + (FPP, ASPH, CHI, HSPACE)) \
    == set(PROPERTIES)

# Weak-homotopy-invariant coordinates (π₀, π₁, homotopy groups, singular homology).
WHI = ("empty", "connected") + PI1_COORDS + (ASPH,) + HOMOLOGY_COORDS + (CHI,)
# Beat-point deletion is a strong deformation retraction (Stong): the homotopy type, hence the
# beat-core-invariant H-space coordinate, and the fixed-point property (a finite poset has the
# FPP exactly when it does after deleting a beat point; Lean `orderFixedPointProperty_erase_iff`).
BEAT_PRESERVED = WHI + (HSPACE, FPP)
# A component swap keeps the multiset of component profiles (`component_profile_key`).
SWAP_PRESERVED = WHI + (HSPACE,)
PRESERVED: dict[str, tuple[str, ...]] = {
    "beat-deletion": BEAT_PRESERVED,
    "weak-deletion": WHI,
    "component-swap": SWAP_PRESERVED,
    "beat-core": BEAT_PRESERVED,
    "relabel": tuple(PROPERTIES),
    "delete-block": (),
    "delete-point": (),
    "contract-cover": (),
    "weak-contract-cover": WHI,
    "delete-cover": (),
    "chain-to-v": (),
    "move-cover": (),
    # Recipe moves (see `recipe_moves`). Removing beat points added by a decoration operator
    # (the "beat-points" transfer rule of finite_poset_constructions.homotopy: add-beat-points,
    # add-maximal-points, semiregularise, beat-extension) is a homotopy equivalence (Stong), and
    # it stays one under disjoint union, non-Hausdorff suspension, products and the opposite order,
    # which take homotopy equivalences to homotopy equivalences. Only in that context is anything
    # carried; everything else is recomputed.
    "recipe-drop-decoration": BEAT_PRESERVED,
    "recipe-fewer-beats": BEAT_PRESERVED,
    "recipe-edit": (),
    "recipe-drop-summand": (),
    "recipe-hoist": (),
    "recipe-swap-piece": (),
}


# ---------------------------------------------------------------- rows

def row_bits(values: dict) -> int:
    """Bit i is coordinate i of PROPERTIES (as in the row strings, character i)."""
    return sum(1 << i for i, p in enumerate(PROPERTIES) if values[p])


def row_string(row: int) -> str:
    return "".join("1" if row >> i & 1 else "0" for i in range(NPROP))


def string_row(text: str) -> int:
    return sum(1 << i for i, c in enumerate(text) if c == "1")


def load_allowed(path: Path = ALLOWED) -> list[int]:
    data = json.loads(path.read_text())
    assert list(data["properties"]) == list(PROPERTIES)
    return [string_row(r) for r in data["rows"]]


# ---------------------------------------------------------------- posets

def from_covers(n: int, pairs: Iterable[Sequence[int]]) -> Order:
    """Down masks (bit i of row j iff i <= j) from covering (or any generating) pairs."""
    lower = [[] for _ in range(n)]
    upper = [[] for _ in range(n)]
    indeg = [0] * n
    for a, b in pairs:
        if a == b:
            raise ValueError("loop")
        lower[b].append(a)
        upper[a].append(b)
        indeg[b] += 1
    down = [1 << i for i in range(n)]
    queue = [i for i in range(n) if indeg[i] == 0]
    seen = 0
    while queue:
        x = queue.pop()
        seen += 1
        for y in upper[x]:
            down[y] |= down[x]
            indeg[y] -= 1
            if indeg[y] == 0:
                queue.append(y)
    if seen != n:
        raise ValueError("the relation has a cycle")
    return tuple(down)


def cover_lists(down: Order) -> tuple[list[list[int]], list[list[int]]]:
    """Lower and upper covers of every point."""
    n = len(down)
    lc: list[list[int]] = [[] for _ in range(n)]
    uc: list[list[int]] = [[] for _ in range(n)]
    for x in range(n):
        strict = down[x] ^ (1 << x)
        rest = strict
        for y in bits(strict):
            if rest >> y & 1:
                rest &= ~(down[y] ^ (1 << y))
        for y in bits(rest):
            lc[x].append(y)
            uc[y].append(x)
    return lc, uc


def covers_of(down: Order) -> list[tuple[int, int]]:
    """Covering pairs (lower, upper)."""
    lc, _ = cover_lists(down)
    return [(y, x) for x in range(len(down)) for y in lc[x]]


def relations(down: Order) -> int:
    """Strictly comparable pairs."""
    return sum(d.bit_count() for d in down) - len(down)


def is_poset(down: Order) -> bool:
    """Reflexive, antisymmetric and transitive (down masks)."""
    n = len(down)
    for x in range(n):
        if not down[x] >> x & 1 or down[x] >> n:
            return False
        for y in bits(down[x] ^ (1 << x)):
            if down[y] & ~down[x] or down[y] >> x & 1:
                return False
    return True


def restrict(down: Order, alive: int) -> Order:
    """The induced subposet on `alive`, relabelled in increasing order."""
    labels = list(bits(alive))
    index = {old: new for new, old in enumerate(labels)}
    return tuple(sum(1 << index[y] for y in bits(down[x] & alive)) for x in labels)


def relabel(down: Order, perm: Sequence[int]) -> Order:
    """The poset with point x renamed perm[x]."""
    n = len(down)
    out = [0] * n
    for x in range(n):
        out[perm[x]] = sum(1 << perm[y] for y in bits(down[x]))
    return tuple(out)


def components(down: Order, up: Order | None = None) -> list[int]:
    n = len(down)
    if up is None:
        up = upper_sets(down)
    adjacency = tuple(lo | hi for lo, hi in zip(down, up, strict=True))
    return list(connected_components(adjacency, (1 << n) - 1))


def disjoint_union(*orders: Order) -> Order:
    out, shift = [], 0
    for order in orders:
        out.extend(d << shift for d in order)
        shift += len(order)
    return tuple(out)


def has_maximum(mask: int, down: Order, linear: bool = False) -> bool:
    """Whether the nonempty set `mask` has a maximum. With `linear` (labels along a linear
    extension, as in every canonical labelling) the only candidate is the largest label."""
    if linear:
        return mask & down[mask.bit_length() - 1] == mask
    return any(mask & down[i] == mask for i in bits(mask))


def has_minimum(mask: int, up: Order, linear: bool = False) -> bool:
    if linear:
        return mask & up[(mask & -mask).bit_length() - 1] == mask
    return any(mask & up[i] == mask for i in bits(mask))


def is_beat_point(x: int, mask: int, down: Order, up: Order, linear: bool = False) -> bool:
    bit = 1 << x
    lower = down[x] & mask & ~bit
    upper = up[x] & mask & ~bit
    return (bool(lower) and has_maximum(lower, down, linear)) or \
        (bool(upper) and has_minimum(upper, up, linear))


def beat_core_mask(mask: int, down: Order, up: Order, linear: bool = False) -> int:
    """The beat-point core (Stong) of the subposet on `mask`, by a work list."""
    queue = list(bits(mask))
    queued = set(queue)
    while queue:
        x = queue.pop()
        queued.discard(x)
        if not mask >> x & 1:
            continue
        if is_beat_point(x, mask, down, up, linear):
            mask &= ~(1 << x)
            for y in bits((down[x] | up[x]) & mask):
                if y not in queued:
                    queued.add(y)
                    queue.append(y)
    return mask


def contractible(mask: int, down: Order, up: Order, linear: bool = False) -> bool:
    """A finite T₀ space is contractible exactly when its beat core is a point (Stong)."""
    return bool(mask) and beat_core_mask(mask, down, up, linear).bit_count() == 1


def is_weak_point(x: int, mask: int, down: Order, up: Order, linear: bool = False) -> bool:
    """x is a weak point when its strict lower or strict upper set is contractible (Barmak–Minian):
    deleting it keeps the weak homotopy type."""
    bit = 1 << x
    lower = down[x] & mask & ~bit
    upper = up[x] & mask & ~bit
    return contractible(lower, down, up, linear) or contractible(upper, down, up, linear)


def weak_core_mask(mask: int, down: Order, up: Order, linear: bool = False) -> int:
    """Delete beat points, then weak points (in label order) until none is left."""
    mask = beat_core_mask(mask, down, up, linear)
    while True:
        for x in bits(mask):
            if is_weak_point(x, mask, down, up, linear):
                mask = beat_core_mask(mask & ~(1 << x), down, up, linear)
                break
        else:
            return mask


def height(down: Order) -> int:
    """Length of the longest chain minus one (-1 for the empty poset)."""
    n = len(down)
    order = sorted(range(n), key=lambda x: down[x].bit_count())
    h = [0] * n
    for x in order:
        below = down[x] ^ (1 << x)
        h[x] = 1 + max((h[y] for y in bits(below)), default=-1)
    return max(h, default=-1)


def euler_characteristic(down: Order) -> int:
    """χ of the order complex: g(x) = 1 − Σ_{y<x} g(y) counts the chains with top x by sign."""
    n = len(down)
    order = sorted(range(n), key=lambda x: down[x].bit_count())
    g = [0] * n
    for x in order:
        g[x] = 1 - sum(g[y] for y in bits(down[x] ^ (1 << x)))
    return sum(g)


def chain_count(down: Order) -> int:
    """Number of nonempty chains (simplices of the order complex)."""
    n = len(down)
    order = sorted(range(n), key=lambda x: down[x].bit_count())
    c = [0] * n
    for x in order:
        c[x] = 1 + sum(c[y] for y in bits(down[x] ^ (1 << x)))
    return sum(c)


def simplicial_collapse(simplices: set[int]) -> set[int]:
    """Greedily remove free faces and their sole immediate cofaces, keeping all vertices.

    The nonempty simplices are bit masks. A face with exactly one immediate coface has
    no larger coface, since a larger coface would give at least two immediate ones.
    Removing the pair gives a simplicial collapse. Keep every vertex.
    """
    remaining = simplices.copy()
    cofaces: dict[int, set[int]] = defaultdict(set)
    for simplex in remaining:
        for vertex in bits(simplex):
            cofaces[simplex ^ (1 << vertex)].add(simplex)
    queue = sorted(face for face in remaining if face.bit_count() > 1 and len(cofaces[face]) == 1)
    for face in queue:
        if face not in remaining or len(cofaces[face]) != 1:
            continue
        (coface,) = cofaces[face]
        for simplex in (face, coface):
            remaining.remove(simplex)
            for vertex in bits(simplex):
                boundary_face = simplex ^ (1 << vertex)
                cofaces[boundary_face].remove(simplex)
                if boundary_face.bit_count() > 1 and len(cofaces[boundary_face]) == 1:
                    queue.append(boundary_face)
    return remaining


def edge_pres_of_complex(simplices: set[int], n: int, root: int):
    """Edge-path presentation of a connected simplicial complex on all n vertices."""
    import finite_t0_group_certificates as gc
    from finite_t0_pi1_certificates import bfs_tree

    edges = sorted(tuple(bits(s)) for s in simplices if s.bit_count() == 2)
    index = {edge: 2 * i for i, edge in enumerate(edges)}
    lower = [1 << i for i in range(n)]
    for a, b in edges:
        lower[b] |= 1 << a
    # bfs_tree uses only adjacency; the lower masks here record edges of the 1-skeleton.
    tree = bfs_tree(tuple(lower), root)
    triangles = sorted(tuple(bits(s)) for s in simplices if s.bit_count() == 3)
    rels = [(index[a, b], index[b, c], index[a, c] ^ 1) for a, b, c in triangles]
    for v in range(n):
        if v != root:
            a, b = sorted((v, tree.parent[v]))
            rels.append((index[a, b],))
    return gc.Pres(len(edges), rels)


def f2_betti(simplices: Iterable[int]) -> list[int]:
    """Betti numbers over 𝔽₂ (unreduced, degree 0 first) of a simplicial complex given by its
    simplices as point masks; boundary rows are bit-packed integers."""
    by: dict[int, list[int]] = defaultdict(list)
    for s in simplices:
        by[s.bit_count()].append(s)
    if not by:
        return []
    top = max(by)
    index: dict[int, int] = {}
    for ss in by.values():
        for i, s in enumerate(ss):
            index[s] = i
    rank = {}
    for k in range(2, top + 1):
        pivots: dict[int, int] = {}
        r = 0
        for s in by[k]:
            row = 0
            for x in bits(s):
                row |= 1 << index[s & ~(1 << x)]
            while row:
                lead = row.bit_length() - 1
                p = pivots.get(lead)
                if p is None:
                    pivots[lead] = row
                    r += 1
                    break
                row ^= p
        rank[k] = r
    return [len(by[k]) - rank.get(k, 0) - rank.get(k + 1, 0) for k in range(1, top + 1)]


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


def integral_homology(down: Order, mask: int) -> tuple:
    """((Betti, primary torsion) by degree, degree 0 first) of the connected subposet on `mask`,
    by the sparse elimination of `finite_t0_acyclic_rows.reduced_homology`."""
    from finite_poset_search import order_complex
    from finite_t0_acyclic_rows import reduced_homology
    reduced = reduced_homology(order_complex(mask, down))[1:]
    if reduced[0] != (0, []):
        raise ValueError("not connected")
    groups = [(1, ())] + [(b, tuple(sorted(q for d in t for q in _primary(d)))) for b, t in reduced[1:]]
    while len(groups) > 1 and groups[-1] == (0, ()):
        groups.pop()
    return tuple(groups)


# ---------------------------------------------------------------- canonical form

@dataclass(frozen=True)
class Canon:
    down: Order              # the canonically relabelled poset (a linear extension)
    encoding: tuple          # sorted covering pairs (upper, lower) under the canonical labels
    exact: bool              # False when the search budget ran out
    digest: str              # hash of (n, encoding)

    @property
    def n(self) -> int:
        return len(self.down)

    @property
    def key(self) -> tuple:
        return (len(self.down), relations(self.down), self.encoding)


def _depths(n: int, lc: list[list[int]], uc: list[list[int]], down: Order) -> tuple[list[int], list[int]]:
    topo = sorted(range(n), key=lambda x: down[x].bit_count())
    depth = [0] * n
    for x in topo:
        if lc[x]:
            depth[x] = 1 + max(depth[y] for y in lc[x])
    height_ = [0] * n
    for x in reversed(topo):
        if uc[x]:
            height_[x] = 1 + max(height_[y] for y in uc[x])
    return depth, height_


def _refine(colours: list[int], lc: list[list[int]], uc: list[list[int]]) -> list[int]:
    """Equitable refinement on the cover graph; colour order refines the old order."""
    n = len(colours)
    count = len(set(colours))
    while True:
        sigs = [(colours[x], tuple(sorted(colours[y] for y in lc[x])),
                 tuple(sorted(colours[y] for y in uc[x]))) for x in range(n)]
        palette = {s: i for i, s in enumerate(sorted(set(sigs)))}
        new = [palette[s] for s in sigs]
        if len(palette) == count:
            return new
        colours, count = new, len(palette)


def _normalise(colours: list[int]) -> list[int]:
    palette = {c: i for i, c in enumerate(sorted(set(colours)))}
    return [palette[c] for c in colours]


def _in_orbit(v: int, targets: list[int], generators: list[list[int]]) -> bool:
    if not generators:
        return False
    goal = set(targets)
    seen = {v}
    stack = [v]
    while stack:
        x = stack.pop()
        if x in goal:
            return True
        for g in generators:
            y = g[x]
            if y not in seen:
                seen.add(y)
                stack.append(y)
    return False


try:
    from topology_by_example._query import poset_canonical as _NATIVE_CANONICAL
except Exception:
    _NATIVE_CANONICAL = None


def canonical(down: Order, budget: int = 4000) -> Canon:
    """Canonical relabelling (exact within `budget` search nodes)."""
    n = len(down)
    if n == 0:
        return Canon((), (), True, _digest(0, ()))
    if _NATIVE_CANONICAL is not None:
        labels, enc_list, exact = _NATIVE_CANONICAL(n, list(down), budget)
        encoding = tuple(enc_list)
        return Canon(relabel(down, labels), encoding, exact, _digest(n, encoding))
    lc, uc = cover_lists(down)
    depth, height_ = _depths(n, lc, uc, down)
    up = upper_sets(down)
    init = [(depth[x], height_[x], len(lc[x]), len(uc[x]), down[x].bit_count(), up[x].bit_count())
            for x in range(n)]
    palette = {s: i for i, s in enumerate(sorted(set(init)))}
    root = _refine([palette[s] for s in init], lc, uc)
    twins: dict[tuple, list[int]] = {}
    for x in range(n):
        twins.setdefault((tuple(sorted(lc[x])), tuple(sorted(uc[x]))), []).append(x)
    automs: list[list[int]] = []
    for group in twins.values():
        for a, b in zip(group, group[1:]):
            g = list(range(n))
            g[a], g[b] = b, a
            automs.append(g)
    best: list = [None, None]
    first: dict[tuple, list[int]] = {}
    nodes = [0]
    exhausted = [False]

    def leaf(colours: list[int]) -> None:
        enc = tuple(sorted((colours[x], colours[y]) for x in range(n) for y in lc[x]))
        if enc in first:
            other = first[enc]
            inverse = [0] * n
            for x, lab in enumerate(other):
                inverse[lab] = x
            automs.append([inverse[colours[x]] for x in range(n)])
        else:
            first[enc] = colours
        if best[0] is None or enc < best[0]:
            best[0], best[1] = enc, colours

    def search(colours: list[int], prefix: list[int]) -> None:
        nodes[0] += 1
        if len(set(colours)) == n:
            leaf(colours)
            return
        if nodes[0] > budget:
            exhausted[0] = True
            if best[0] is None:
                while len(set(colours)) < n:
                    colours = _individualise(colours, _target_cell(colours)[0], lc, uc)
                leaf(colours)
            return
        cell = _target_cell(colours)
        tried: list[int] = []
        for v in cell:
            stabiliser = [g for g in automs if all(g[p] == p for p in prefix)]
            if tried and _in_orbit(v, tried, stabiliser):
                continue
            tried.append(v)
            search(_individualise(colours, v, lc, uc), prefix + [v])
            if exhausted[0]:
                return

    search(root, [])
    encoding, labels = best
    return Canon(relabel(down, labels), encoding, not exhausted[0], _digest(n, encoding))


def _target_cell(colours: list[int]) -> list[int]:
    cells: dict[int, list[int]] = {}
    for x, c in enumerate(colours):
        cells.setdefault(c, []).append(x)
    candidates = [(len(m), c) for c, m in cells.items() if len(m) > 1]
    _, c = min(candidates)
    return cells[c]


def _individualise(colours: list[int], v: int, lc, uc) -> list[int]:
    new = [2 * c + 1 for c in colours]
    new[v] = 2 * colours[v]
    return _normalise(_refine(_normalise(new), lc, uc))


def _digest(n: int, encoding: tuple) -> str:
    return hashlib.sha1(repr((n, encoding)).encode()).hexdigest()


def key_of(down: Order) -> tuple:
    return canonical(down).key


def down_of_encoding(n: int, encoding: Iterable[Sequence[int]]) -> Order:
    """The poset of a canonical encoding (pairs (upper, lower))."""
    return from_covers(n, [(lo, hi) for hi, lo in encoding])


# ---------------------------------------------------------------- time limits

class Timeout(Exception):
    """A time limit set by `time_limit` ran out."""


@contextmanager
def time_limit(seconds: float | None):
    """Raise `Timeout` in the main thread after `seconds` (not nestable)."""
    if not seconds or seconds <= 0:
        yield
        return

    def handler(signum, frame):
        raise Timeout()

    old = signal.signal(signal.SIGALRM, handler)
    signal.setitimer(signal.ITIMER_REAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, old)


# ---------------------------------------------------------------- groups
# Words are tuples of letters: 2*s is generator s, 2*s+1 its inverse (the convention of
# `finite_t0_group_certificates.py`).

Word = tuple[int, ...]


def free_reduce(w: Iterable[int]) -> Word:
    out: list[int] = []
    for x in w:
        if out and out[-1] == x ^ 1:
            out.pop()
        else:
            out.append(x)
    return tuple(out)


def inverse(w: Word) -> Word:
    return tuple(x ^ 1 for x in reversed(w))


def cyclic_reduce(w: Word) -> Word:
    w = free_reduce(w)
    i, j = 0, len(w)
    while j - i >= 2 and w[i] == w[j - 1] ^ 1:
        i += 1
        j -= 1
    return w[i:j]


def cyclic_key(w: Word) -> Word:
    """The least rotation of w or of its inverse (w cyclically reduced)."""
    if not w:
        return w
    forms = []
    for u in (w, inverse(w)):
        forms.extend(u[k:] + u[:k] for k in range(len(u)))
    return min(forms)


def proper_power(w: Word) -> tuple[Word, int] | None:
    """(u, k) with w = u^k, k ≥ 2, k maximal, for w cyclically reduced; None if not a power."""
    n = len(w)
    for p in range(1, n // 2 + 1):
        if n % p == 0 and w == w[:p] * (n // p):
            return w[:p], n // p
    return None


@dataclass
class Tietze:
    gens: int
    rels: list[Word]
    dropped: int        # relators deleted as freely trivial or duplicate (each an S² wedge summand)
    eliminated: int     # generators eliminated together with one relator


def tietze_simplify(gens: int, rels: Sequence[Word], *, max_len: int = 400) -> Tietze:
    """Eliminate generators that occur once in a relator, shortest relator first.

    Each elimination removes a generator and a relator and is a homotopy equivalence of
    presentation complexes; a relator that becomes freely trivial, or a duplicate of another up
    to cyclic permutation and inversion, is deleted and counted in `dropped` (the presentation
    complex is then the smaller one wedge a 2-sphere).
    """
    current: dict[int, Word] = {}
    occurs: dict[int, set[int]] = defaultdict(set)
    heap: list[tuple[int, int]] = []
    dropped = 0
    counter = [0]

    def add(w: Word) -> None:
        nonlocal dropped
        w = cyclic_reduce(w)
        if not w:
            dropped += 1
            return
        k = counter[0]
        counter[0] += 1
        current[k] = w
        for x in w:
            occurs[x >> 1].add(k)
        heapq.heappush(heap, (len(w), k))

    def remove(k: int) -> Word:
        w = current.pop(k)
        for x in w:
            occurs[x >> 1].discard(k)
        return w

    for r in rels:
        add(tuple(r))
    eliminated = set()
    while heap:
        length, k = heapq.heappop(heap)
        if k not in current or len(current[k]) != length or length > max_len:
            continue
        w = current[k]
        counts = Counter(x >> 1 for x in w)
        once = [s for s, c in counts.items() if c == 1]
        if not once:
            continue
        s = min(once, key=lambda g: (len(occurs[g]), g))
        pos = next(i for i, x in enumerate(w) if x >> 1 == s)
        u, v = w[:pos], w[pos + 1:]
        image = free_reduce(inverse(u) + inverse(v)) if w[pos] % 2 == 0 else free_reduce(v + u)
        image_inv = inverse(image)
        remove(k)
        eliminated.add(s)
        for k2 in list(occurs[s]):
            w2 = remove(k2)
            out: list[int] = []
            for x in w2:
                seq = (image if x % 2 == 0 else image_inv) if x >> 1 == s else (x,)
                for y in seq:
                    if out and out[-1] == y ^ 1:
                        out.pop()
                    else:
                        out.append(y)
            add(tuple(out))
    kept = [g for g in range(gens) if g not in eliminated]
    rename = {g: i for i, g in enumerate(kept)}
    final: dict[Word, Word] = {}
    for w in current.values():
        w2 = tuple(2 * rename[x >> 1] + (x & 1) for x in w)
        key = cyclic_key(w2)
        if key in final:
            dropped += 1
        else:
            final[key] = w2
    return Tietze(len(kept), list(final.values()), dropped, len(eliminated))


def smith_invariants(rows: list[list[int]], cols: int) -> tuple[int, list[int]]:
    """(free rank, nontrivial invariant factors) of Z^cols modulo the row lattice."""
    m = [list(r) for r in rows if any(r)]
    rank = 0
    diag: list[int] = []
    r0 = 0
    ncols = cols
    while True:
        entries = [(abs(m[i][j]), i, j) for i in range(r0, len(m)) for j in range(r0, ncols) if m[i][j]]
        if not entries:
            break
        _, pi, pj = min(entries)
        m[r0], m[pi] = m[pi], m[r0]
        for row in m:
            row[r0], row[pj] = row[pj], row[r0]
        while True:
            p = m[r0][r0]
            done = True
            for i in range(r0 + 1, len(m)):
                q = m[i][r0] // p
                if q:
                    m[i] = [a - q * b for a, b in zip(m[i], m[r0])]
                if m[i][r0]:
                    done = False
            for j in range(r0 + 1, ncols):
                q = m[r0][j] // p
                if q:
                    for row in m:
                        row[j] -= q * row[r0]
                if m[r0][j]:
                    done = False
            if done:
                # divisibility of the rest by p
                bad = next(((i, j) for i in range(r0 + 1, len(m)) for j in range(r0 + 1, ncols)
                            if m[i][j] % p), None)
                if bad is None:
                    break
                m[r0] = [a + b for a, b in zip(m[r0], m[bad[0]])]
                continue
            # move the smallest nonzero entry of row/column r0 to the pivot
            cands = [(abs(m[i][r0]), i, r0) for i in range(r0, len(m)) if m[i][r0]]
            cands += [(abs(m[r0][j]), r0, j) for j in range(r0, ncols) if m[r0][j]]
            _, pi, pj = min(cands)
            m[r0], m[pi] = m[pi], m[r0]
            for row in m:
                row[r0], row[pj] = row[pj], row[r0]
        diag.append(abs(m[r0][r0]))
        r0 += 1
        rank += 1
    free = cols - rank
    return free, [d for d in diag if d != 1]


def exponent_vector(w: Word, gens: int) -> list[int]:
    v = [0] * gens
    for x in w:
        v[x >> 1] += -1 if x & 1 else 1
    return v


def in_lattice(v: list[int], rows: list[list[int]]) -> bool:
    """Whether the integer vector v lies in the Z-span of `rows` (column-by-column gcd reduction)."""
    m = [list(r) for r in rows if any(r)]
    w = list(v)
    for col in range(len(v)):
        nz = [r for r in m if r[col]]
        rest = [r for r in m if not r[col]]
        if not nz:
            if w[col]:
                return False
            continue
        while len(nz) > 1:
            nz.sort(key=lambda r: abs(r[col]))
            p = nz[0]
            new = [p]
            for r in nz[1:]:
                q = r[col] // p[col]
                r2 = [a - q * b for a, b in zip(r, p)]
                if r2[col]:
                    new.append(r2)
                elif any(r2):
                    rest.append(r2)
            nz = new
        p = nz[0]
        if w[col] % p[col]:
            return False
        q = w[col] // p[col]
        w = [a - q * b for a, b in zip(w, p)]
        m = rest
    return not any(w)


class CosetLimit(Exception):
    pass


try:  # the Rust kernel of `todd_coxeter` (the script also runs without the package)
    from topology_by_example._query import todd_coxeter as _NATIVE_TODD_COXETER
except ImportError:
    _NATIVE_TODD_COXETER = None


def todd_coxeter(gens: int, rels: Sequence[Word], limit: int = 3000) -> list[list[int]] | None:
    """Coset table of the trivial subgroup (HLT with coincidences), or None past `limit` cosets.

    Rows are the live cosets renumbered 0..N−1; entry [c][x] is the coset c·x for letter x.

    Computed by the Rust kernel (``_query.todd_coxeter``) where the extension is there: the
    procedure of :func:`todd_coxeter_reference` step for step, so the same table. (The kernel is
    not interrupted by a `time_limit`, which then ends right after it: it runs to `limit`, some
    milliseconds for a few hundred thousand cosets.)"""
    if _NATIVE_TODD_COXETER is not None:
        return _NATIVE_TODD_COXETER(gens, [list(w) for w in rels], limit)
    return todd_coxeter_reference(gens, rels, limit)


def todd_coxeter_reference(gens: int, rels: Sequence[Word],
                           limit: int = 3000) -> list[list[int]] | None:
    """:func:`todd_coxeter` in Python: the reference for the kernel."""
    L = 2 * gens
    table: list[list[int]] = [[-1] * L]
    parent = [0]

    def find(c: int) -> int:
        root = c
        while parent[root] != root:
            root = parent[root]
        while parent[c] != root:
            parent[c], c = root, parent[c]
        return root

    def define(c: int, x: int) -> int:
        if len(table) >= limit:
            raise CosetLimit
        d = len(table)
        table.append([-1] * L)
        parent.append(d)
        table[c][x] = d
        table[d][x ^ 1] = c
        return d

    def merge(a: int, b: int, queue: list[int]) -> None:
        a, b = find(a), find(b)
        if a == b:
            return
        if a > b:
            a, b = b, a
        parent[b] = a
        queue.append(b)

    def coincidence(a: int, b: int) -> None:
        queue: list[int] = []
        merge(a, b, queue)
        i = 0
        while i < len(queue):
            e = queue[i]
            i += 1
            for x in range(L):
                f = table[e][x]
                if f < 0:
                    continue
                if table[f][x ^ 1] == e:
                    table[f][x ^ 1] = -1
                e1, f1 = find(e), find(f)
                if table[e1][x] >= 0:
                    merge(f1, table[e1][x], queue)
                elif table[f1][x ^ 1] >= 0:
                    merge(e1, table[f1][x ^ 1], queue)
                else:
                    table[e1][x] = f1
                    table[f1][x ^ 1] = e1

    def scan_and_fill(c: int, w: Word) -> None:
        # (the inner loop of the enumeration: each entry is read once, and a new coset is made
        # here as `define` makes it)
        f, b = c, c
        i, j = 0, len(w) - 1
        while True:
            while i <= j:
                nxt = table[f][w[i]]
                if nxt < 0:
                    break
                f = nxt
                i += 1
            else:
                if f != b:
                    coincidence(f, b)
                return
            while j >= i:
                nxt = table[b][w[j] ^ 1]
                if nxt < 0:
                    break
                b = nxt
                j -= 1
            else:
                coincidence(f, b)
                return
            x = w[i]
            if i == j:
                table[f][x] = b
                table[b][x ^ 1] = f
                return
            d = len(table)
            if d >= limit:
                raise CosetLimit
            row = [-1] * L
            row[x ^ 1] = f
            table.append(row)
            parent.append(d)
            table[f][x] = d

    rels = [w for w in rels if w]
    try:
        c = 0
        while c < len(table):
            # (c is live exactly while it is its own parent)
            for w in rels:
                if parent[c] != c:
                    break
                scan_and_fill(c, w)
            if parent[c] == c:
                for x in range(L):
                    if table[c][x] < 0:
                        define(c, x)
            c += 1
    except CosetLimit:
        return None
    live = [c for c in range(len(table)) if find(c) == c]
    index = {c: i for i, c in enumerate(live)}
    out = [[index[find(table[c][x])] for x in range(L)] for c in live]
    # Check: a permutation action in which every relator acts trivially.
    for row in out:
        if -1 in row:
            return None
    for c in range(len(out)):
        for w in rels:
            d = c
            for x in w:
                d = out[d][x]
            if d != c:
                return None
    return out


def perm_word(perms: list[tuple[int, ...]], w: Word, k: int) -> tuple[int, ...]:
    """The permutation of a word (right action: apply letters left to right)."""
    out = list(range(k))
    for x in w:
        p = perms[x]
        out = [p[i] for i in out]
    return tuple(out)


def permutation_reps(gens: int, rels: Sequence[Word], degrees: Sequence[int] = (3, 4, 5),
                     max_nodes: int = 20000, want: Callable[[list], bool] | None = None,
                     ) -> list | None:
    """A homomorphism to S_k (list of generator images, then inverses) accepted by `want`."""
    from itertools import permutations
    for k in degrees:
        group = list(permutations(range(k)))
        inv = {p: tuple(sorted(range(k), key=lambda i: p[i])) for p in group}
        by_max: dict[int, list[Word]] = defaultdict(list)
        for w in rels:
            if w:
                by_max[max(x >> 1 for x in w)].append(w)
        images: list = [None] * (2 * gens)
        nodes = [0]
        ident = tuple(range(k))

        def holds(g: int) -> bool:
            for w in by_max.get(g, ()):
                if perm_word(images, w, k) != ident:
                    return False
            return True

        def go(g: int):
            if g == gens:
                return list(images) if want is None or want(images) else None
            for p in group:
                nodes[0] += 1
                if nodes[0] > max_nodes:
                    return None
                images[2 * g], images[2 * g + 1] = p, inv[p]
                if holds(g):
                    found = go(g + 1)
                    if found is not None:
                        return found
            return None

        found = go(0)
        if found is not None:
            return found
    return None


@dataclass
class GroupFacts:
    trivial: bool | None = None
    abelian: bool | None = None
    finite: bool | None = None
    torsion_free: bool | None = None
    evidence: dict = field(default_factory=dict)   # fact -> check name
    order: int | None = None

    def set(self, fact: str, value: bool, check: str) -> bool:
        if getattr(self, fact) is None:
            setattr(self, fact, value)
            self.evidence[fact] = check
            return True
        return False


def analyse_factor(gens: int, rels: list[Word], stats: dict | None = None,
                   seconds: float = 5.0) -> GroupFacts:
    """Facts about ⟨gens | rels⟩ (every generator occurring in a relator)."""
    facts = GroupFacts()

    def fire(check: str, settled: bool) -> None:
        if stats is not None:
            s = stats.setdefault(check, [0, 0])
            s[0] += 1
            s[1] += int(settled)

    if gens == 1:
        m = 0
        for w in rels:
            m = gcd(m, abs(sum(1 if x % 2 == 0 else -1 for x in w)))
        if m == 1:
            for f in ("trivial", "abelian", "finite", "torsion_free"):
                facts.set(f, True, "cyclic")
        elif m == 0:
            facts.set("trivial", False, "cyclic")
            facts.set("abelian", True, "cyclic")
            facts.set("finite", False, "cyclic")
            facts.set("torsion_free", True, "cyclic")
        else:
            facts.set("trivial", False, "cyclic")
            facts.set("abelian", True, "cyclic")
            facts.set("finite", True, "cyclic")
            facts.set("torsion_free", False, "cyclic")
            facts.order = m
        fire("cyclic", True)
        return facts
    vectors = [exponent_vector(w, gens) for w in rels]
    free_rank, torsion = smith_invariants(vectors, gens)
    settled = False
    if free_rank > 0:
        settled |= facts.set("trivial", False, "abelianisation-rank")
        settled |= facts.set("finite", False, "abelianisation-rank")
    elif torsion:
        settled |= facts.set("trivial", False, "abelianisation-torsion")
    fire("abelianisation", settled)
    if len(rels) == 1:
        power = proper_power(rels[0])
        settled = facts.set("torsion_free", power is None, "one-relator (Karrass–Magnus–Solitar)")
        fire("one-relator", settled)
    try:
        with time_limit(seconds):
            table = todd_coxeter(gens, rels)
            settled = False
            if table is not None:
                n = len(table)
                facts.order = n
                settled |= facts.set("finite", True, "todd-coxeter")
                settled |= facts.set("trivial", n == 1, "todd-coxeter")
                settled |= facts.set("torsion_free", n == 1, "todd-coxeter")
                ab = all(table[table[c][2 * a]][2 * b] == table[table[c][2 * b]][2 * a]
                         for c in range(n) for a in range(gens) for b in range(a + 1, gens))
                settled |= facts.set("abelian", ab, "todd-coxeter")
            fire("todd-coxeter", settled)
            if facts.abelian is None:
                def nonabelian(images: list) -> bool:
                    k = len(images[0])
                    return any(perm_word(images, (2 * a, 2 * b), k) != perm_word(images, (2 * b, 2 * a), k)
                               for a in range(gens) for b in range(a + 1, gens))
                rep = permutation_reps(gens, rels, want=nonabelian)
                settled = False
                if rep is not None:
                    settled |= facts.set("abelian", False, "permutation-rep")
                    settled |= facts.set("trivial", False, "permutation-rep")
                fire("permutation-rep", settled)
            if facts.torsion_free is None:
                settled = False
                for w in rels:
                    power = proper_power(w)
                    if power is None:
                        continue
                    u, _ = power
                    if not in_lattice(exponent_vector(u, gens), vectors):
                        settled |= facts.set("torsion_free", False, "torsion-power (abelianisation)")
                        break
                    rep = permutation_reps(
                        gens, rels, max_nodes=5000,
                        want=lambda im, u=u: perm_word(im, u, len(im[0])) != tuple(range(len(im[0]))))
                    if rep is not None:
                        settled |= facts.set("torsion_free", False, "torsion-power (permutation-rep)")
                        break
                fire("torsion-power", settled)
            if facts.abelian is None or facts.torsion_free is None or facts.trivial is None:
                settled = knuth_bendix_facts(gens, rels, facts)
                fire("knuth-bendix", settled)
    except Timeout:
        fire("group-timeout", False)
    if facts.abelian:
        # An abelian group is its abelianisation.
        facts.set("finite", free_rank == 0, "abelian = abelianisation")
        facts.set("trivial", free_rank == 0 and not torsion, "abelian = abelianisation")
        facts.set("torsion_free", not torsion, "abelian = abelianisation")
    if facts.trivial:
        for f in ("abelian", "finite", "torsion_free"):
            facts.set(f, True, facts.evidence["trivial"])
    if facts.finite and facts.trivial is False:
        facts.set("torsion_free", False, "finite nontrivial")
    return facts


def knuth_bendix_facts(gens: int, rels: list[Word], facts: GroupFacts, max_rules: int = 300) -> bool:
    """Bounded Knuth–Bendix completion (`finite_t0_group_certificates.KnuthBendix`). Its rules
    are consequences of the relators even when completion stops early, so a word reducing to
    the identity is trivial; inequalities need a completed (confluent) system."""
    import finite_t0_group_certificates as gc

    kb, confluent = gc.normal_form_system(gens, rels, max_rules)  # (only normal forms are read)
    settled = False
    comms = [gc.comm_word(a, b) for a in range(gens) for b in range(a + 1, gens)]
    if all(kb.normal_form(c) == () for c in comms):
        settled |= facts.set("abelian", True, "knuth-bendix")
    if not confluent:
        if all(kb.normal_form((2 * g,)) == () for g in range(gens)):
            settled |= facts.set("trivial", True, "knuth-bendix")
        return settled
    settled |= facts.set("trivial", all(kb.normal_form((2 * g,)) == () for g in range(gens)),
                         "knuth-bendix (confluent)")
    settled |= facts.set("abelian", all(kb.normal_form(c) == () for c in comms),
                         "knuth-bendix (confluent)")
    if facts.torsion_free is None:
        words = [(x,) for x in range(2 * gens)] + [(x, y) for x in range(2 * gens)
                                                     for y in range(2 * gens) if y != x ^ 1]
        for w in words:
            power = kb.normal_form(w)
            if power == ():
                continue
            trivial_power = False
            for _ in range(2, 13):  # (the normal form of each power, from that of the one before)
                power = kb.normal_form(w, power)
                if power == ():
                    trivial_power = True
                    break
            if trivial_power:
                settled |= facts.set("torsion_free", False, "knuth-bendix (confluent)")
                break
    if facts.finite is None:
        try:
            nfs = kb.normal_forms(limit=5000)
            settled |= facts.set("finite", True, "knuth-bendix (confluent)")
            facts.order = len(nfs)
        except RuntimeError:
            pass
    return settled


def presentation_target(gens: int, rels: Sequence[Word]):
    """Match a simplified presentation against the checked library targets."""
    import finite_t0_pi1_certificates as pc

    current = SimpleNamespace(kept=list(range(gens)), final=rels)
    lengths = sorted(map(len, rels))
    for name, target in pc.targets().items():
        if gens == target.pres.gens and lengths == sorted(map(len, target.pres.rels)):
            if pc.find_matching(current, target.pres) is not None:
                return name, target
    return None


def analyse_group(gens: int, rels: list[Word], stats: dict | None = None,
                  seconds: float = 5.0) -> GroupFacts:
    """Facts about a (Tietze-simplified) presentation: free-product decomposition by the
    generators the relators link, each factor analysed by `analyse_factor`. A free product
    of two nontrivial groups is infinite and nonabelian; it is torsion-free exactly when the
    factors are (torsion is conjugate into a factor; Lyndon–Schupp IV.1.6, not checked against
    the source)."""
    parent = list(range(gens))

    def find(a: int) -> int:
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a

    used = set()
    for w in rels:
        gs = sorted({x >> 1 for x in w})
        used.update(gs)
        for g in gs[1:]:
            parent[find(g)] = find(gs[0])
    free_rank = gens - len(used)
    blocks: dict[int, list[int]] = defaultdict(list)
    for g in sorted(used):
        blocks[find(g)].append(g)
    factors = []
    for members in blocks.values():
        rename = {g: i for i, g in enumerate(members)}
        frels = [tuple(2 * rename[x >> 1] + (x & 1) for x in w) for w in rels
                 if w and (w[0] >> 1) in rename]
        matched = presentation_target(len(members), frels)
        if matched is None or matched[1].values[2]:
            factors.append(analyse_factor(len(members), frels, stats, seconds))
        else:
            name, target = matched
            facts = GroupFacts()
            for c, value in zip(("trivial", "abelian", "finite", "torsion_free"), target.values):
                facts.set(c, value, f"presentation target {name}")
            factors.append(facts)
    if stats is not None:
        stats.setdefault("free-product", [0, 0])
        if len(factors) + (1 if free_rank else 0) >= 2:
            stats["free-product"][0] += 1
    out = GroupFacts()
    tf = [f.torsion_free for f in factors]
    if all(t is True for t in tf):
        out.set("torsion_free", True, "free product of torsion-free factors" if factors else "free group")
    elif any(t is False for t in tf):
        out.set("torsion_free", False, next(f.evidence["torsion_free"] for f in factors
                                            if f.torsion_free is False))
    nontrivial = sum(1 for f in factors if f.trivial is False) + free_rank
    unknown = sum(1 for f in factors if f.trivial is None)
    if nontrivial >= 2:
        for fact in ("trivial", "abelian", "finite"):
            out.set(fact, False, "free product of two nontrivial groups")
        if stats is not None and len(factors) + (1 if free_rank else 0) >= 2:
            stats["free-product"][1] += 1
    elif unknown == 0:
        if nontrivial == 0:
            for fact in ("trivial", "abelian", "finite", "torsion_free"):
                out.set(fact, True, "trivial factors")
        elif free_rank == 1:
            out.set("trivial", False, "free group")
            out.set("abelian", True, "free group of rank one")
            out.set("finite", False, "free group")
        else:
            f = next(f for f in factors if f.trivial is False)
            for fact in ("trivial", "abelian", "finite", "torsion_free"):
                if getattr(f, fact) is not None:
                    out.set(fact, getattr(f, fact), f.evidence[fact])
            out.order = f.order
    elif nontrivial == 1 and free_rank == 1:
        out.set("trivial", False, "free group")
        out.set("finite", False, "free group")
    elif nontrivial == 1:
        out.set("trivial", False, next(f.evidence["trivial"] for f in factors if f.trivial is False))
    for coordinate in ("trivial", "abelian", "finite"):
        negative = next((f for f in factors if getattr(f, coordinate) is False), None)
        if negative is not None:
            out.set(coordinate, False, f"free factor: {negative.evidence[coordinate]}")
    return out


# ---------------------------------------------------------------- small cancellation
# Definitions as in Lyndon–Schupp, Chapter V (not checked against the source). R is the
# symmetrised closure of the relators: cyclically reduced, closed under cyclic permutation and
# inversion. A piece is a common prefix of two distinct elements of R. C(p): no element of R is
# a product of fewer than p pieces. C′(λ): a piece that is a prefix of r ∈ R has length < λ|r|
# (C′(1/6) ⟹ C(7), C′(1/4) ⟹ C(5)). T(q): for 3 ≤ h < q there are no r₁, …, r_h ∈ R with every
# product r_i r_{i+1} (i < h) and r_h r₁ cancelling, with r_{i+1} ≠ r_i⁻¹ for i < h. (We do not
# also require r₁ ≠ r_h⁻¹: more tuples are tested, so this T(q) implies the book's.)

def symmetrise(rels: Sequence[Word]) -> list[Word]:
    out: set[Word] = set()
    for r in rels:
        r = cyclic_reduce(r)
        for u in (r, inverse(r)):
            out.update(u[k:] + u[:k] for k in range(len(u)))
    return sorted(out)


def _lcp(a: Word, b: Word) -> int:
    k = 0
    for x, y in zip(a, b):
        if x != y:
            break
        k += 1
    return k


def piece_prefixes(R: list[Word]) -> dict[Word, int]:
    """For each r in the (sorted, duplicate-free) symmetrised set, the length of its longest
    prefix that is a piece: the longest common prefix with a neighbour in sorted order."""
    out = {}
    for i, r in enumerate(R):
        best = 0
        if i > 0:
            best = _lcp(r, R[i - 1])
        if i + 1 < len(R):
            best = max(best, _lcp(r, R[i + 1]))
        out[r] = best
    return out


def min_pieces(R: list[Word], mp: dict[Word, int] | None = None) -> float:
    """The least number of pieces whose product (without cancellation) is an element of R."""
    mp = mp if mp is not None else piece_prefixes(R)
    least = float("inf")
    for r in R:
        n = len(r)
        dist = [float("inf")] * (n + 1)
        dist[0] = 0
        for i in range(n):
            if dist[i] == float("inf"):
                continue
            reach = min(mp[r[i:] + r[:i]], n - i)
            for k in range(1, reach + 1):
                if dist[i] + 1 < dist[i + k]:
                    dist[i + k] = dist[i] + 1
        least = min(least, dist[n])
    return least


def max_piece_ratio(R: list[Word], mp: dict[Word, int] | None = None) -> float:
    mp = mp if mp is not None else piece_prefixes(R)
    return max((mp[r] / len(r) for r in R), default=0.0)


def condition_t(R: list[Word], q: int) -> bool:
    """T(q) in the stronger form, by bitset propagation over the cancellation graph."""
    index = {r: i for i, r in enumerate(R)}
    n = len(R)
    by_first: dict[int, int] = defaultdict(int)
    for i, r in enumerate(R):
        by_first[r[0]] |= 1 << i
    close = [by_first[r[-1] ^ 1] for r in R]                      # r → s cancels
    strict = [close[i] & ~(1 << index[inverse(r)]) for i, r in enumerate(R)]
    for start in range(n):
        frontier = 1 << start
        for h in range(1, q - 1):        # after h strict steps: walks r₁ … r_{h+1}
            nxt = 0
            for j in R_bits(frontier):
                nxt |= strict[j]
            frontier = nxt
            if not frontier:
                break
            if h + 1 >= 3 and any(close[j] >> start & 1 for j in R_bits(frontier)):
                return False
    return True


def R_bits(mask: int) -> Iterator[int]:
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def small_cancellation(gens: int, rels: Sequence[Word]) -> str | None:
    """The first of C(6), C(4)–T(4), C(3)–T(6) that the presentation satisfies, or None.

    Returns None unless the hypotheses of the asphericity theorem hold: at least one relator,
    every relator cyclically reduced, nonempty and not a proper power, and no two relators equal
    up to cyclic permutation and inversion. Under them the presentation complex is aspherical
    (Huebschmann 1979, Thm 4, with Lyndon–Schupp V; not checked against the source).
    """
    if not rels:
        return None
    keys = set()
    for r in rels:
        if tuple(r) != cyclic_reduce(r) or not r or proper_power(tuple(r)) is not None:
            return None
        k = cyclic_key(tuple(r))
        if k in keys:
            return None
        keys.add(k)
    R = symmetrise(rels)
    if len(R) > 4000:
        return None
    mp = piece_prefixes(R)
    p = min_pieces(R, mp)
    if p >= 6:
        return "C′(1/6)" if max_piece_ratio(R, mp) < 1 / 6 else "C(6)"
    if p >= 4 and condition_t(R, 4):
        return "C′(1/4)-T(4)" if max_piece_ratio(R, mp) < 1 / 4 else "C(4)-T(4)"
    if p >= 3 and condition_t(R, 6):
        return "C(3)-T(6)"
    return None


def sc_group_facts(gens: int, rels: Sequence[Word], trivial: bool | None = None
                   ) -> list[tuple[str, bool, str]]:
    """Coordinates of G = ⟨gens | rels⟩ given that the presentation complex P is aspherical, so
    a 2-dimensional K(G, 1):

    * G is torsion-free (a finite-dimensional K(G, 1); Hatcher Prop. 2.45);
    * χ(P) = 1 − gens + |rels| = χ(G); G trivial would make P contractible, so χ(P) ≠ 1 gives G
      nontrivial; a torsion-free nontrivial group is infinite;
    * an abelian G with a 2-dimensional K(G, 1) is 1, ℤ or ℤ² (finitely generated, torsion-free,
      cohomological dimension ≤ 2), so χ(P) < 0, or an abelianisation with torsion or of rank
      > 2, gives G nonabelian.
    """
    out = [("torsion-free-fundamental-group", True, "aspherical presentation complex")]
    chi = 1 - gens + len(rels)
    nontrivial = trivial is False
    if chi != 1:
        out.append(("simply-connected", False, f"χ(P) = {chi} ≠ 1"))
        nontrivial = True
    if nontrivial:
        out.append(("finite-fundamental-group", False, "torsion-free and nontrivial"))
    rank, torsion = smith_invariants([exponent_vector(tuple(w), gens) for w in rels], gens)
    if chi < 0:
        out.append(("abelian-fundamental-group", False, f"χ(P) = {chi} < 0"))
    elif torsion or rank > 2:
        out.append(("abelian-fundamental-group", False,
                    "abelianisation not 0, ℤ or ℤ²"))
    return out


def shorten_by_relator_products(presentation: Tietze) -> Tietze:
    """Shorten a small presentation by homotopy-preserving relator products.

    Replacing a relator by a product with a cyclic conjugate of another relator or its
    inverse changes its loop by a nullhomotopic loop after attaching the other cell.
    The attaching maps are free-homotopic in that subcomplex, so attaching the last
    cell gives homotopy equivalent complexes (Hatcher, Proposition 0.18).
    """
    result = presentation
    for _ in range(4):
        if not 2 <= len(result.rels) <= 4 or sum(map(len, result.rels)) > 48:
            break
        rotations = [symmetrise([r]) for r in result.rels]
        best = None
        best_saved = 0
        for i, forms in enumerate(rotations):
            for j, others in enumerate(rotations):
                if j == i:
                    continue
                for left in forms:
                    ll = len(left)
                    if not ll:
                        continue
                    l0_inv = left[0] ^ 1
                    l1_inv = left[-1] ^ 1
                    for right in others:
                        rl = len(right)
                        if not rl:
                            continue
                        # Both `left` and `right` are cyclically reduced, so `left + right`
                        # can only cancel at the join `(left[-1], right[0])` or wrap-around
                        # `(left[0], right[-1])`. Without any cancellation, `saved <= 0`.
                        if right[0] != l1_inv and right[-1] != l0_inv:
                            continue
                        min_len = ll if ll < rl else rl
                        k1 = 0
                        while k1 < min_len and left[ll - 1 - k1] == (right[k1] ^ 1):
                            k1 += 1
                        k2 = 0
                        rem = min_len - k1
                        while k2 < rem and left[k2] == (right[rl - 1 - k2] ^ 1):
                            k2 += 1
                        total_cancel = k1 + k2
                        if total_cancel < min_len:
                            # Neither word is exhausted, so no further free/cyclic reduction
                            # is possible: the exact reduced length is `ll + rl - 2 * total_cancel`.
                            saved = (total_cancel << 1) - rl
                            if saved > best_saved:
                                best_saved = saved
                                best = (saved, i, left[k2:ll - k1] + right[k1:rl - k2])
                        else:
                            product = cyclic_reduce(left + right)
                            saved = ll - len(product)
                            if saved > best_saved:
                                best_saved = saved
                                best = (saved, i, product)
        if best is None:
            break
        _, i, new = best
        updated = tietze_simplify(result.gens, [*result.rels[:i], new, *result.rels[i + 1:]])
        result = Tietze(updated.gens, updated.rels, result.dropped + updated.dropped,
                        result.eliminated + updated.eliminated)
    return result


# ---------------------------------------------------------------- facts and the index

Fact = tuple  # (value: bool, evidence: str)
NO_WITNESS = (float("inf"),)   # the key of a row without a witness: larger than every poset


def est_row(est: dict[str, Fact]) -> tuple[int, int]:
    """(known mask, value bits) of an established assignment."""
    known = vals = 0
    for c, (v, _) in est.items():
        i = INDEX[c]
        known |= 1 << i
        if v:
            vals |= 1 << i
    return known, vals


@dataclass
class IndexEntry:
    values: dict[str, bool]     # carried coordinate values
    source: str


class CoreIndex:
    """Canonical digests of beat cores and weak cores of established spaces."""

    def __init__(self) -> None:
        self.beat: dict[str, IndexEntry] = {}
        self.weak: dict[str, IndexEntry] = {}

    def add(self, beat_digest: str, weak_digest: str, values: dict[str, bool], source: str) -> None:
        if beat_digest not in self.beat:
            self.beat[beat_digest] = IndexEntry({c: values[c] for c in BEAT_PRESERVED}, source)
        if weak_digest not in self.weak:
            self.weak[weak_digest] = IndexEntry({c: values[c] for c in WHI}, source)

    def to_json(self) -> dict:
        return {"beat": {k: [e.values, e.source] for k, e in self.beat.items()},
                "weak": {k: [e.values, e.source] for k, e in self.weak.items()}}

    @classmethod
    def from_json(cls, data: dict) -> CoreIndex:
        out = cls()
        out.beat = {k: IndexEntry(v, s) for k, (v, s) in data.get("beat", {}).items()}
        out.weak = {k: IndexEntry(v, s) for k, (v, s) in data.get("weak", {}).items()}
        return out


def core_digests(down: Order) -> tuple[str, str]:
    up = upper_sets(down)
    whole = (1 << len(down)) - 1
    beat = beat_core_mask(whole, down, up, linear=True)
    weak = weak_core_mask(beat, down, up, linear=True)
    return canonical(restrict(down, beat)).digest, canonical(restrict(down, weak)).digest


# ---------------------------------------------------------------- the evaluator

@dataclass
class Space:
    """A canonically labelled poset with its established coordinates."""
    canon: Canon
    est: dict[str, Fact] = field(default_factory=dict)
    checks: dict[str, list[str]] = field(default_factory=lambda: defaultdict(list))
    origin: str = ""
    status: str = "new"          # new / realises / pruned / pending / contradiction / deferred
    steps: set = field(default_factory=set)
    _up: Order | None = None
    _comps: list[int] | None = None
    recipe: object = None        # a finite_poset_constructions term building this poset, if known
    # The random sampler's record of how this very poset was drawn (`finite_t0_random`:
    # generator, seed, index, candidate, params). Only the rule modules' recipe routes use it,
    # and they check by canonical digest that the recipe rebuilds this poset.
    sample_origin: dict | None = None

    @property
    def down(self) -> Order:
        return self.canon.down

    @property
    def n(self) -> int:
        return self.canon.n

    @property
    def key(self) -> tuple:
        return self.canon.key

    @property
    def digest(self) -> str:
        return self.canon.digest

    @property
    def up(self) -> Order:
        if self._up is None:
            self._up = upper_sets(self.down)
        return self._up

    @property
    def comps(self) -> list[int]:
        if self._comps is None:
            self._comps = components(self.down, self.up)
        return self._comps

    def unknown(self, coords: Iterable[str]) -> list[str]:
        return [c for c in coords if c not in self.est]

    def complete(self) -> bool:
        return len(self.est) == NPROP

    def row(self) -> int:
        return row_bits({c: v for c, (v, _) in self.est.items()})


@dataclass
class Profile:
    """Component-level facts of a connected poset (its own cache entry)."""
    facts: dict[str, Fact] = field(default_factory=dict)   # comp-level coords + "contractible"
    chi: int = 0
    higher: bool | None = None       # nonzero homology in degree >= 2
    h1_rank: int | None = None
    h1_torsion: bool | None = None
    hom: tuple | None = None
    canon: Canon | None = None
    done: set = field(default_factory=set)
    checks: dict[str, list[str]] = field(default_factory=lambda: defaultdict(list))
    pres: tuple | None = None        # (Tietze result, dimension of the complex used)
    collapsed: set[int] | None = None

    def aspherical_model_mismatch(self, chi: int) -> str | None:
        """An obstruction to a two-dimensional aspherical model for this component."""
        if self.chi != chi:
            return "Euler characteristic differs"
        if self.hom is not None:
            if len(self.hom) > 3:
                return "integral homology above degree 2"
            if len(self.hom) > 2 and self.hom[2][1]:
                return "torsion in H₂ (homology above degree 2 over a prime field)"
        return None

    def reject_aspherical_model(self, chi: int, rule: str) -> None:
        """Reject asphericity if the component disagrees with a 2D K(π₁, 1)."""
        reason = self.aspherical_model_mismatch(chi)
        if reason is not None:
            self.facts.setdefault(ASPH, (False, f"tier2:2-dimensional K(π₁,1) ({rule}): {reason}"))


COMP_COORDS = HOMOLOGY_COORDS + PI1_COORDS + (ASPH, "contractible")


@dataclass
class Settings:
    sat_short: float = 2.0
    sat_long: float = 20.0
    aut_short: float = 5.0
    aut_long: float = 60.0
    group_seconds: float = 5.0
    propagation_nodes: int = 3000
    propagation_max_points: int = 200
    theory: bool = True
    # The tier-2 rule modules (`RULE_STEPS`). Wall-clock budget per module call (0: none), count
    # budgets (cosets, Knuth–Bendix rules), and a CPU-time guard against hangs (0: none).
    rules: bool = True
    rule_seconds: float = 5.0
    rule_tc_limit: int = 20_000
    rule_kb_rules: int = 400
    rule_cpu: float = 90.0
    rule_max_core: int = 600     # skip a component whose weak core has more points
    # SAT for a fixed-point-free map with a conflict budget instead of a time limit (0: off).
    sat_conflicts: int = 0
    strict_rules: bool = False   # raise `RuleContradiction` instead of logging and discarding


def deterministic_settings(**kw) -> Settings:
    """Count-based budgets only (no wall-clock limit decides an outcome): Todd–Coxeter coset
    counts, Knuth–Bendix rule counts, SAT conflict budgets, the propagation node budget. The
    automorphism search runs unbounded (it is used on small cores here). The CPU guard of the
    rule modules is kept as a hang guard only."""
    base = dict(sat_short=0.0, sat_long=0.0, aut_short=0.0, aut_long=0.0, group_seconds=0.0,
                rule_seconds=0.0, sat_conflicts=20_000, rule_cpu=300.0)
    base.update(kw)
    return Settings(**base)


class RuleContradiction(Exception):
    """A rule module disagreed with an established coordinate (`Settings.strict_rules`)."""


class RuleBudget(BaseException):
    """The CPU guard of a rule-module call ran out (a BaseException, so that no `except
    Exception` inside the module swallows it)."""


@contextmanager
def cpu_budget(seconds: float | None):
    """Raise `RuleBudget` after `seconds` of CPU time (ITIMER_VIRTUAL, independent of the
    SIGALRM timer of `time_limit`, which the rule modules use inside)."""
    if not seconds or seconds <= 0:
        yield
        return

    remaining, interval = signal.getitimer(signal.ITIMER_VIRTUAL)
    if remaining and remaining <= seconds:
        yield
        return

    def handler(signum, frame):
        raise RuleBudget()

    start = time.process_time()
    old = signal.signal(signal.SIGVTALRM, handler)
    signal.setitimer(signal.ITIMER_VIRTUAL, seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_VIRTUAL, 0)
        signal.signal(signal.SIGVTALRM, old)
        if remaining:
            signal.setitimer(signal.ITIMER_VIRTUAL,
                             max(1e-6, remaining - (time.process_time() - start)), interval)


def _capped(f, **adjust):
    """`f` with some arguments (by name, defaults included) passed through `adjust[name]`."""
    import inspect
    sig = inspect.signature(f)

    def g(*args, **kwargs):
        b = sig.bind(*args, **kwargs)
        b.apply_defaults()
        for name, fn in adjust.items():
            b.arguments[name] = fn(b.arguments[name])
        return f(*b.args, **b.kwargs)
    g.__wrapped__ = f
    return g


@contextmanager
def rule_budgets(settings: Settings):
    """Impose the reducer's count budgets (and, with `rule_seconds` = 0, no wall clock) on the
    internal searches of the rule modules that take no budget argument, for the duration of a
    call: the trivial-subgroup coset enumeration and the Knuth–Bendix systems of
    `finite_t0_rules_finite`, the torsion search of `finite_t0_rules_aspherical` and the
    cyclic-subgroup coset enumerations (R12) of `finite_t0_rules_groups`. Only the
    budgets change; every hypothesis check of the modules is untouched."""
    import finite_t0_rules_aspherical as A
    import finite_t0_rules_finite as F
    import finite_t0_rules_groups as G
    tc, kb = settings.rule_tc_limit, settings.rule_kb_rules
    no_clock = (lambda s: 0.0) if not settings.rule_seconds else (lambda s: s)
    patches = [
        (F, "coset_enumeration", dict(limit=lambda v: min(v, tc), seconds=no_clock)),
        (F, "kb_system", dict(max_rules=lambda v: min(v, kb), seconds=no_clock)),
        (A, "torsion_search", dict(max_rules=lambda v: min(v, kb), seconds=no_clock)),
        (G, "cyclic_subgroup_rules", dict(limit=lambda v: min(v, tc))),
    ]
    saved = []
    for mod, name, adjust in patches:
        orig = getattr(mod, name)
        saved.append((mod, name, orig))
        setattr(mod, name, _capped(orig, **adjust))
    try:
        yield
    finally:
        for mod, name, orig in reversed(saved):
            setattr(mod, name, orig)


def budgeted_fixed_point_free_map(down: Order, up: Order, conflicts: int) -> bool | None:
    """`finite_t0_fpp_models.fast_fixed_point_free_map` (the same encoding) with a CaDiCaL
    conflict budget instead of a timer: True / False, or None when the budget runs out."""
    from pysat.solvers import Solver
    from finite_t0_fpp_models import fixed_point_free_clauses

    with Solver(name="cadical153") as sat:
        if not fixed_point_free_clauses(sat, down, up):
            return False
        sat.conf_budget(conflicts)
        return sat.solve_limited()


# The tier-2 rule modules, cheapest first (median cost on the sampler's pending pool: groups
# 0.1 s, aspherical about 0.5 s, finite 0.6 s with a long tail). Each settles π₁ and asphericity
# coordinates of a connected component; see `Evaluator.step_rules`.
RULE_STEPS = ("rules-groups", "rules-aspherical", "rules-finite")


class Evaluator:
    """Coordinate-by-coordinate evaluation with pruning against the best table."""

    def __init__(self, allowed: list[int], best_key: dict[int, tuple], index: CoreIndex,
                 settings: Settings | None = None, stats: dict | None = None) -> None:
        self.allowed = allowed
        self.best_key = best_key
        self.index = index
        self.settings = settings or Settings()
        self.cache: dict[str, Space] = {}
        self.profiles: dict[str, Profile] = {}
        self.stats = stats if stats is not None else {}
        self.contradictions: list[dict] = []
        self.cores: dict[str, tuple] = {}
        self.homology_memo: dict[str, tuple] = {}     # digest -> (beat mask, weak mask, beat digest, weak digest)
        self.steps: list[tuple[str, int, Callable[[Space], None], tuple[str, ...]]] = [
            ("order", 1, self.step_order, ORDER_COORDS),
            ("euler", 1, self.step_euler, (CHI,)),
            ("h-space", 1, self.step_hspace, (HSPACE,)),
            ("core-iso", 1, self.step_core_iso, BEAT_PRESERVED),
            ("homology-f2", 1, self.step_homology_f2, HOMOLOGY_COORDS),
            ("homology", 1, self.step_homology, HOMOLOGY_COORDS),
            ("automorphisms-small", 1, self.step_automorphisms_small, AUT_COORDS),
            ("pi1", 2, self.step_pi1, PI1_COORDS + (ASPH,)),
            ("small-cancellation", 2, self.step_small_cancellation, PI1_COORDS + (ASPH,)),
            ("automorphisms", 1, self.step_automorphisms_short, AUT_COORDS),
            ("fpp-rules", 1, self.step_fpp_rules, (FPP,)),
            ("fpp-sat-short", 1, self.step_sat_short, (FPP,)),
        ] + [
            (name, 2, (lambda sp, name=name: self.step_rules(sp, name)), PI1_COORDS + (ASPH,))
            for name in (RULE_STEPS if self.settings.rules else ())
        ] + [
            ("automorphisms-long", 2, self.step_automorphisms_long, AUT_COORDS),
            ("fpp-sat-long", 2, self.step_sat_long, (FPP,)),
            ("fpp-propagation", 2, self.step_propagation, (FPP,)),
        ]

    # ------------------------------------------------------------ bookkeeping

    def fire(self, check: str, settled: bool) -> None:
        s = self.stats.setdefault("checks", {}).setdefault(check, [0, 0])
        s[0] += 1
        s[1] += int(settled)

    def setf(self, sp: Space, coord: str, value: bool, evidence: str) -> bool:
        if coord in sp.est:
            if sp.est[coord][0] != value:
                self.contradictions.append({"digest": sp.digest, "n": sp.n, "coord": coord,
                                            "have": list(sp.est[coord]), "new": [value, evidence]})
            return False
        sp.est[coord] = (bool(value), evidence)
        return True

    def consistent(self, sp: Space) -> list[int]:
        known, vals = est_row(sp.est)
        return [r for r in self.allowed if not (r ^ vals) & known]

    def alive(self, sp: Space) -> list[int]:
        known, vals = est_row(sp.est)
        key = sp.key
        best = self.best_key
        return [r for r in self.allowed if not (r ^ vals) & known and best.get(r, NO_WITNESS) > key]

    def theory(self, sp: Space) -> bool:
        """Coordinates forced by the allowed-row upper bound; False on a contradiction."""
        if not self.settings.theory:
            return True
        rows = self.consistent(sp)
        if not rows:
            self.contradictions.append({"digest": sp.digest, "n": sp.n, "coord": None,
                                        "est": {c: list(v) for c, v in sp.est.items()}})
            return False
        conj, disj = -1, 0
        for r in rows:
            conj &= r
            disj |= r
        for c in PROPERTIES:
            if c not in sp.est:
                i = INDEX[c]
                if conj >> i & 1:
                    sp.est[c] = (True, "upper-bound")
                elif not disj >> i & 1:
                    sp.est[c] = (False, "upper-bound")
        return True

    # ------------------------------------------------------------ main entry

    def space(self, down: Order) -> Space:
        canon = canonical(down)
        sp = self.cache.get(canon.digest)
        if sp is None:
            sp = Space(canon)
            self.cache[canon.digest] = sp
        return sp

    def evaluate(self, down: Order, carried: dict[str, Fact] | None = None, origin: str = "",
                 canon: Canon | None = None, sample_origin: dict | None = None) -> Space:
        """Evaluate a candidate; `sp.status` says what happened. `sample_origin` is the random
        sampler's record of how this poset was drawn, when it is one (see `Space`)."""
        if canon is None:
            canon = canonical(down)
        if canon.digest in DEFERRED_DIGESTS:
            return Space(canon, origin=origin, status="deferred")
        sp = self.cache.get(canon.digest)
        fresh = sp is None
        if fresh:
            sp = Space(canon, origin=origin)
            self.cache[canon.digest] = sp
            self.stats["evaluated"] = self.stats.get("evaluated", 0) + 1
        else:
            self.stats["cache-hits"] = self.stats.get("cache-hits", 0) + 1
        new_info = False
        if sample_origin is not None and sp.sample_origin is None:
            sp.sample_origin = sample_origin
            if not fresh:
                sp.steps.difference_update(RULE_STEPS)
                new_info = True
        for c, fact in (carried or {}).items():
            if c not in sp.est:
                sp.est[c] = fact
                new_info = True
            elif sp.est[c][0] != fact[0]:
                self.contradictions.append({"digest": sp.digest, "coord": c, "have": list(sp.est[c]),
                                            "carried": list(fact)})
        if not fresh and not new_info and sp.status != "new":
            if sp.status == "realises" or sp.status == "contradiction":
                return sp
            if not self.alive(sp):
                sp.status = "pruned"
                return sp
            if sp.status == "pending":
                return sp
        self.run(sp)
        return sp

    def run(self, sp: Space) -> None:
        if not self.theory(sp):
            sp.status = "contradiction"
            return
        if not self.alive(sp):
            sp.status = "pruned"
            return
        if sp.n == 0:
            from finite_poset_search import evaluate
            for c, v in evaluate(()).items():
                self.setf(sp, c, v, "computed:empty")
        for name, tier, step, coords in self.steps:
            if sp.complete():
                break
            if not sp.unknown(coords) or name in sp.steps:
                continue
            sp.steps.add(name)
            step(sp)
            if not self.theory(sp):
                sp.status = "contradiction"
                return
            if not self.alive(sp):
                sp.status = "pruned"
                return
        if sp.complete():
            sp.status = "realises"
        else:
            sp.status = "pending"

    # ------------------------------------------------------------ tier 1

    def step_order(self, sp: Space) -> None:
        values = decoration_values(sp.down, sp.up, with_automorphisms=False)
        for c in ORDER_COORDS:
            self.setf(sp, c, values[c], "computed:order")

    def step_euler(self, sp: Space) -> None:
        chi = euler_characteristic(sp.down)
        self.setf(sp, CHI, chi == 0, "computed:euler")
        if chi != 1 and sp.n:
            # χ = Σ (−1)ⁱ bᵢ(ℚ), which is 1 on a rationally acyclic space.
            for c in ("rationally-acyclic", "acyclic"):
                self.setf(sp, c, False, "computed:euler (χ ≠ 1)")

    def step_hspace(self, sp: Space) -> None:
        cores = [beat_core_mask(c, sp.down, sp.up, linear=True) for c in sp.comps]
        self.setf(sp, HSPACE, any(c.bit_count() == 1 for c in cores), "computed:beat-cores")

    def core_data(self, canon: Canon) -> tuple:
        """(beat mask, weak mask, beat-core digest, weak-core digest), memoised by digest."""
        got = self.cores.get(canon.digest)
        if got is None:
            down = canon.down
            up = upper_sets(down)
            beat = beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
            weak = weak_core_mask(beat, down, up, linear=True)
            bd = canonical(restrict(down, beat)).digest
            wd = bd if weak == beat else canonical(restrict(down, weak)).digest
            got = (beat, weak, bd, wd)
            self.cores[canon.digest] = got
        return got

    def core_lookup(self, canon: Canon) -> tuple[IndexEntry, str] | tuple[None, None]:
        _, _, bd, wd = self.core_data(canon)
        if bd in self.index.beat:
            return self.index.beat[bd], f"core-iso:beat:{bd[:12]}"
        if wd in self.index.weak:
            return self.index.weak[wd], f"core-iso:weak:{wd[:12]}"
        return None, None

    def step_core_iso(self, sp: Space) -> None:
        if sp.n == 0:
            return
        entry, how = self.core_lookup(sp.canon)
        settled = False
        if entry is not None:
            for c, v in entry.values.items():
                settled |= self.setf(sp, c, v, f"{how}:{entry.source}")
        self.fire("core-iso", settled)

    def profile(self, comp: Order, canon: Canon | None = None) -> Profile:
        canon = canon or canonical(comp)
        pr = self.profiles.get(canon.digest)
        if pr is None:
            pr = Profile()
            pr.chi = euler_characteristic(canon.down)
            self.profiles[canon.digest] = pr
            beat, _, _, _ = self.core_data(canon)
            pr.facts["contractible"] = (beat.bit_count() == 1, "computed:beat-core")
            if pr.chi != 1:
                # χ = Σ (−1)ⁱ bᵢ(ℚ) is 1 on a rationally acyclic space.
                for c in ("rationally-acyclic", "acyclic"):
                    pr.facts.setdefault(c, (False, "computed:euler (χ ≠ 1)"))
            entry, how = self.core_lookup(canon)
            if entry is not None and entry.values.get("connected"):
                for c in HOMOLOGY_COORDS + PI1_COORDS + (ASPH,):
                    pr.facts.setdefault(c, (entry.values[c], f"{how}:{entry.source}"))
            if pr.facts["contractible"][0]:
                for c in PI1_COORDS + (ASPH, "acyclic", "rationally-acyclic", "torsion-free-homology",
                                       "trivial-first-homology"):
                    pr.facts.setdefault(c, (True, "contractible"))
        pr.canon = canon
        return pr

    def profile_homology(self, pr: Profile) -> None:
        if "homology" in pr.done:
            return
        pr.done.add("homology")
        need = [c for c in HOMOLOGY_COORDS if c not in pr.facts]
        if not need and pr.facts.get("simply-connected") is not None:
            return
        down = pr.canon.down
        _, weak, _, wd = self.core_data(pr.canon)
        groups = self.homology_memo.get(wd)
        if groups is None:     # the weak core is weakly equivalent; memoised by its digest
            groups = self.homology_memo[wd] = integral_homology(down, weak)
        pr.hom = groups
        b1, t1 = (groups[1] if len(groups) > 1 else (0, ()))
        pr.h1_rank, pr.h1_torsion = b1, bool(t1)
        pr.higher = any(b or t for b, t in groups[2:])
        rat = not any(b for b, _ in groups[1:])
        tfree = not any(t for _, t in groups)
        ev = "computed:homology"
        for c, v in (("rationally-acyclic", rat), ("torsion-free-homology", tfree),
                     ("acyclic", rat and tfree), ("trivial-first-homology", b1 == 0 and not t1)):
            pr.facts.setdefault(c, (v, ev))
        if b1 > 0:
            pr.facts.setdefault("simply-connected", (False, "computed:homology (H1 != 0)"))
            pr.facts.setdefault("finite-fundamental-group", (False, "computed:homology (map onto Z)"))
        elif t1:
            pr.facts.setdefault("simply-connected", (False, "computed:homology (H1 != 0)"))
        self.profile_rules(pr)

    def profile_rules(self, pr: Profile) -> None:
        """Rules between the component-level coordinates."""
        f = pr.facts
        sc = f.get("simply-connected", (None,))[0]
        acyclic = f.get("acyclic", (None,))[0]
        if sc and acyclic is not None and ASPH not in f:
            # Simply connected: aspherical iff weakly contractible iff acyclic (Hurewicz, Whitehead).
            f[ASPH] = (acyclic, "simply connected: aspherical iff acyclic (Hurewicz)")
        if sc:
            for c in PI1_COORDS[1:]:
                f.setdefault(c, (True, "simply connected"))
        if f.get("torsion-free-fundamental-group", (None,))[0] is False and ASPH not in f:
            f[ASPH] = (False, "torsion in π₁ (Hatcher Prop. 2.45)")
        if f.get("torsion-free-fundamental-group", (None,))[0] is True and pr.h1_torsion:
            f.setdefault("abelian-fundamental-group",
                         (False, "torsion-free π₁ has abelianisation with torsion"))
        if (f.get("finite-fundamental-group", (None,))[0] and sc is False) and ASPH not in f:
            f[ASPH] = (False, "finite nontrivial π₁ (Hatcher Prop. 2.45)")

    def profile_pi1(self, pr: Profile) -> None:
        if "pi1" in pr.done or all(c in pr.facts for c in PI1_COORDS + (ASPH,)):
            return
        pr.done.add("pi1")
        import finite_t0_pi1_certificates as pc
        from finite_poset_search import order_complex
        down = pr.canon.down
        up = upper_sets(down)
        beat = beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
        weak = weak_core_mask(beat, down, up, linear=True)
        core = canonical(restrict(down, weak)).down
        h = height(core)
        before = set(pr.facts)
        collapses = 0
        collapsed = None
        if h > 1 and chain_count(core) <= 20_000:
            simplices = order_complex((1 << len(core)) - 1, core)
            remaining = simplicial_collapse(simplices)
            dimension = max(s.bit_count() for s in remaining) - 1
            if dimension < h and dimension <= 2:
                collapses = (len(simplices) - len(remaining)) // 2
                collapsed = remaining
                h = dimension
            self.fire("simplicial-collapse-to-graph", h <= 1)
        if h <= 1:
            # The order complex is homotopy equivalent to a connected graph.
            rank = 1 - pr.chi
            ev = ("tier2:graph (core height <= 1)" if not collapses else
                  f"tier2:graph ({collapses} elementary collapses of the weak core's order complex)")
            for c, v in (("simply-connected", rank == 0), ("abelian-fundamental-group", rank <= 1),
                         ("finite-fundamental-group", rank == 0),
                         ("torsion-free-fundamental-group", True), (ASPH, True)):
                pr.facts.setdefault(c, (v, ev))
            self.fire("graph", True)
            self.profile_rules(pr)
            return
        pres = (pc.edge_pres(core, pc.bfs_tree(core)) if collapsed is None else
                edge_pres_of_complex(collapsed, len(core), 0))
        tz = tietze_simplify(pres.gens, pres.rels)
        pr.pres = (tz, h)
        pr.collapsed = collapsed
        if ASPH not in pr.facts and pr.hom is not None and len(pr.hom) > 2:
            # Hopf's surjection from H₂ of the presentation complex to H₂(π₁).
            # The domain is free abelian of rank r − g + b₁ by the cellular chain complex.
            h2_rank, h2_torsion = pr.hom[2]
            vectors = [exponent_vector(w, tz.gens) for w in tz.rels]
            h1_rank, _ = smith_invariants(vectors, tz.gens)
            bound = len(tz.rels) - tz.gens + h1_rank
            if h2_rank > bound or (h2_rank == bound and h2_torsion):
                pr.facts[ASPH] = (False, f"tier2:Hopf's H₂ bound: group H₂ is generated by at most "
                                  f"{bound} elements, unlike H₂ of the order complex")
        if collapsed is not None:
            pr.checks[ASPH].append(f"order complex collapsed to dimension {h} in {collapses} steps")
        pr.checks["pi1"].append(f"tietze: {tz.gens} generators, {len(tz.rels)} relators, "
                                f"{tz.dropped} dropped, height {h}")
        # Library targets of finite_t0_pi1_certificates (matching up to renaming).
        matched = None
        if tz.gens <= 4:
            # The edge presentation depends on the spanning tree; matching is up to renaming,
            # inverting generators and cyclic permutation/inversion of relators only, so a few
            # roots are tried.
            n_core = len(core)
            roots = [0] + sorted({n_core - 1, n_core // 2, n_core // 3, (2 * n_core) // 3} - {0})
            for root in roots if n_core <= 1500 else [0]:
                if root == 0:
                    t2 = tz
                else:
                    p2 = (pc.edge_pres(core, pc.bfs_tree(core, root)) if collapsed is None else
                          edge_pres_of_complex(collapsed, n_core, root))
                    t2 = tietze_simplify(p2.gens, p2.rels)
                if t2.gens <= 4:
                    matched = presentation_target(t2.gens, t2.rels)
                if matched is not None:
                    break
        if matched is not None:
            name, tg = matched
            trivial, abelian, finite, tfree = tg.values
            ev = f"tier2:pi1-target:{name}"
            for c, v in (("simply-connected", trivial), ("abelian-fundamental-group", abelian),
                         ("finite-fundamental-group", finite), ("torsion-free-fundamental-group", tfree)):
                pr.facts.setdefault(c, (v, ev))
            self.fire("pi1-target", True)
        else:
            self.fire("pi1-target", False)
            gstats: dict = {}
            facts = analyse_group(tz.gens, tz.rels, gstats, self.settings.group_seconds)
            for check, (fired, ok) in gstats.items():
                s = self.stats.setdefault("checks", {}).setdefault(check, [0, 0])
                s[0] += fired
                s[1] += ok
            for c, fact in (("simply-connected", "trivial"), ("abelian-fundamental-group", "abelian"),
                            ("finite-fundamental-group", "finite"),
                            ("torsion-free-fundamental-group", "torsion_free")):
                v = getattr(facts, fact)
                if v is not None:
                    pr.facts.setdefault(c, (v, f"tier2:{facts.evidence[fact]}"))
                else:
                    pr.checks[c].append("group analysis: undecided")
        # Asphericity.
        if ASPH not in pr.facts:
            short = shorten_by_relator_products(tz) if h <= 2 and not tz.dropped else tz
            why = " after shortening by relator products" if short != tz else ""
            if h <= 2 and short.dropped > 0:
                # K ≃ P ∨ (S²)^d with d > 0: π₂ ≠ 0 (S² is a retract).
                pr.facts[ASPH] = (False, "tier2:2-dimensional, Tietze dropped a relator"
                                  f"{why} (S² summand)")
                self.fire("s2-summand", True)
            elif h <= 2 and not short.rels:
                pr.facts[ASPH] = (True, f"tier2:2-dimensional, presentation collapses to a graph{why}")
                self.fire("collapse-to-graph", True)
            elif h <= 2 and len(short.rels) == 1 and proper_power(short.rels[0]) is None:
                pr.facts[ASPH] = (True, f"tier2:Lyndon (one relator{why}, not a proper power; "
                                        "Lyndon–Schupp III.11, not checked against the source)")
                self.fire("lyndon", True)
            if h <= 2 and not short.rels and short != tz:
                for c, value in zip(PI1_COORDS, (short.gens == 0, short.gens <= 1,
                                                 short.gens == 0, True)):
                    pr.facts.setdefault(c, (value, f"tier2:free presentation{why}"))
        if ASPH not in pr.facts and not tz.rels and pr.higher:
            pr.facts[ASPH] = (False, "tier2:free π₁ and nonzero higher homology")
            self.fire("free-higher", True)
        if ASPH not in pr.facts and len(tz.rels) == 1 and proper_power(tz.rels[0]) is None:
            pr.reject_aspherical_model(2 - tz.gens, "Lyndon's one-relator theorem")
        if ASPH not in pr.facts and matched is not None and matched[0] == "higmanPres":
            pr.reject_aspherical_model(1, "Higman's presentation complex")
        self.profile_rules(pr)
        if ASPH not in pr.facts:
            pr.checks[ASPH].append(f"no rule applies (height {h}, {tz.gens} generators, "
                                   f"{len(tz.rels)} relators, {tz.dropped} dropped)")
        if before != set(pr.facts):
            self.fire("pi1", True)
        else:
            self.fire("pi1", False)

    def assemble(self, sp: Space, profiles: list[Profile], evidence: str) -> None:
        """Whole-space coordinates from the component profiles."""
        k = len(profiles)
        if k == 0:
            return
        if k == 1:
            for c in HOMOLOGY_COORDS + PI1_COORDS + (ASPH,):
                if c in profiles[0].facts:
                    self.setf(sp, c, profiles[0].facts[c][0], profiles[0].facts[c][1])
            return
        for c in ("simply-connected", "acyclic", "rationally-acyclic"):
            self.setf(sp, c, False, "disconnected")
        for c in ("torsion-free-homology", "trivial-first-homology", ASPH) + PI1_COORDS[1:]:
            vals = [p.facts.get(c, (None,))[0] for p in profiles]
            if any(v is False for v in vals):
                self.setf(sp, c, False, f"{evidence}:some component")
            elif all(v is True for v in vals):
                self.setf(sp, c, True, f"{evidence}:every component")

    def comp_profiles(self, sp: Space) -> list[Profile]:
        if len(sp.comps) == 1:
            return [self.profile(sp.down, sp.canon)]
        return [self.profile(restrict(sp.down, c)) for c in sp.comps]

    def profile_f2(self, pr: Profile) -> None:
        """Necessary conditions from Betti numbers over 𝔽₂ (bᵢ(𝔽₂) = bᵢ + t_i(2) + t_{i−1}(2),
        universal coefficients): b₁(𝔽₂) > 0 gives H₁ ≠ 0; some bᵢ(𝔽₂) > 0 (i ≥ 1) gives H̃ ≠ 0;
        all zero gives every rational Betti number zero."""
        if "f2" in pr.done or all(c in pr.facts for c in HOMOLOGY_COORDS):
            return
        pr.done.add("f2")
        from finite_poset_search import order_complex
        down = pr.canon.down
        _, weak, _, _ = self.core_data(pr.canon)
        b = f2_betti(order_complex(weak, down))
        ev = "computed:betti mod 2"
        if len(b) > 1 and b[1] > 0:
            pr.facts.setdefault("trivial-first-homology", (False, ev))
            pr.facts.setdefault("simply-connected", (False, ev + " (H1 != 0)"))
        if any(b[1:]):
            pr.facts.setdefault("acyclic", (False, ev))
        else:
            pr.facts.setdefault("rationally-acyclic", (True, ev))
        self.profile_rules(pr)

    def step_homology_f2(self, sp: Space) -> None:
        if sp.n == 0:
            return
        profiles = self.comp_profiles(sp)
        for pr in profiles:
            self.profile_f2(pr)
        before = len(sp.est)
        self.assemble(sp, profiles, "components")
        self.fire("homology-f2", len(sp.est) > before)

    def step_automorphisms_small(self, sp: Space) -> None:
        # Before π₁ only where cheap: small spaces.
        if sp.n <= 120:
            self.run_automorphisms(sp, self.settings.aut_short, "automorphisms")
        else:
            sp.steps.discard("automorphisms-small")

    def step_homology(self, sp: Space) -> None:
        if sp.n == 0:
            return
        profiles = self.comp_profiles(sp)
        for pr in profiles:
            self.profile_homology(pr)
        before = len(sp.est)
        self.assemble(sp, profiles, "components")
        self.fire("homology", len(sp.est) > before)

    def run_automorphisms(self, sp: Space, seconds: float, label: str) -> None:
        try:
            with time_limit(seconds):
                rigid, abelian, hfpp = automorphism_properties(sp.down, sp.up)
        except Timeout:
            for c in AUT_COORDS:
                sp.checks[c].append(f"{label}: timeout {seconds:g}s")
            self.fire(label, False)
            return
        settled = False
        for c, v in zip(AUT_COORDS, (rigid, abelian, hfpp)):
            settled |= self.setf(sp, c, v, f"computed:{label}" if label == "automorphisms"
                                 else f"tier2:{label}")
        self.fire(label, settled)

    def step_automorphisms_short(self, sp: Space) -> None:
        self.run_automorphisms(sp, self.settings.aut_short, "automorphisms")

    def step_automorphisms_long(self, sp: Space) -> None:
        self.run_automorphisms(sp, self.settings.aut_long, "automorphisms-long")

    def step_fpp_rules(self, sp: Space) -> None:
        e = sp.est
        if e.get("connected", (None,))[0] is False:
            self.setf(sp, FPP, False, "disconnected (or empty)")
        elif e.get("homeomorphism-fixed-point-property", (None,))[0] is False:
            self.setf(sp, FPP, False, "a fixed-point-free automorphism")
        elif e.get("rationally-acyclic", (None,))[0] is True:
            self.setf(sp, FPP, True, "rationally acyclic (finite-poset Lefschetz)")

    def sat(self, sp: Space, seconds: float, label: str) -> None:
        from finite_poset_constructions import _in_child
        from finite_t0_fpp_models import fast_fixed_point_free_map
        import pysat.card  # noqa: F401  (imported before forking)
        import pysat.solvers  # noqa: F401
        core = restrict(sp.down, beat_core_mask((1 << sp.n) - 1, sp.down, sp.up, linear=True))
        start = time.time()
        if self.settings.sat_conflicts:
            budget = self.settings.sat_conflicts * (10 if label == "sat-long" else 1)
            free_map = budgeted_fixed_point_free_map(core, upper_sets(core), budget)
            if free_map is None:
                sp.checks[FPP].append(f"{label}: conflict budget {budget} on the "
                                      f"{len(core)}-point core")
                self.fire(label, False)
                return
            ev = (f"computed:{label}" if label == "sat-short" else f"tier2:{label}") + \
                f" ({len(core)}-point core, conflict budget {budget})"
            self.fire(label, self.setf(sp, FPP, not free_map, ev))
            return
        try:
            free_map = _in_child(fast_fixed_point_free_map, (core, upper_sets(core)), seconds)
        except TimeoutError:
            sp.checks[FPP].append(f"{label}: timeout {seconds:g}s on the {len(core)}-point core")
            self.fire(label, False)
            return
        except RuntimeError as e:
            sp.checks[FPP].append(f"{label}: failed ({e})")
            self.fire(label, False)
            return
        ev = (f"computed:{label}" if label == "sat-short" else f"tier2:{label}") + \
            f" ({len(core)}-point core, {time.time() - start:.1f}s)"
        self.fire(label, self.setf(sp, FPP, not free_map, ev))

    def step_sat_short(self, sp: Space) -> None:
        self.sat(sp, self.settings.sat_short, "sat-short")

    def step_sat_long(self, sp: Space) -> None:
        self.sat(sp, self.settings.sat_long, "sat-long")

    def step_propagation(self, sp: Space) -> None:
        import finite_t0_certificates as tc
        core = restrict(sp.down, beat_core_mask((1 << sp.n) - 1, sp.down, sp.up, linear=True))
        if len(core) > self.settings.propagation_max_points:
            sp.checks[FPP].append(f"propagation: skipped ({len(core)} points)")
            return
        try:
            tc.fpp_certificate(tc.Poset(core), max_nodes=self.settings.propagation_nodes)
        except tc.Counterexample:
            self.fire("propagation", self.setf(sp, FPP, False, "tier2:propagation (explicit map)"))
            return
        except tc.Budget:
            sp.checks[FPP].append(f"propagation: budget {self.settings.propagation_nodes} nodes")
            self.fire("propagation", False)
            return
        self.fire("propagation", self.setf(sp, FPP, True, "tier2:propagation (search tree)"))

    # ------------------------------------------------------------ tier 2

    def step_pi1(self, sp: Space) -> None:
        if sp.n == 0:
            return
        profiles = self.comp_profiles(sp)
        for pr in profiles:
            self.profile_homology(pr)
            try:
                self.profile_pi1(pr)
            except Timeout:
                pr.checks["pi1"].append("timeout")
        self.assemble(sp, profiles, "components")
        for pr in profiles:
            for c, msgs in pr.checks.items():
                for m in msgs:
                    if m not in sp.checks[c]:
                        sp.checks[c].append(m)

    def profile_small_cancellation(self, pr: Profile) -> None:
        """π₁ and asphericity facts from a small-cancellation presentation complex.

        The Tietze-simplified edge-path presentation (`profile_pi1`) presents π₁. When it is
        C(6), C(4)–T(4) or C(3)–T(6) with no proper powers and no repeated relators
        (`small_cancellation`), its presentation complex P is aspherical, so P is a K(π₁, 1) of
        dimension two and `sc_group_facts` applies. Asphericity of the *space* is concluded only
        when the order complex of the weak core has dimension at most 2, possibly after
        elementary collapses, and Tietze dropped no relator. Collapsing a spanning tree and
        applying the Tietze eliminations then give a homotopy equivalence with P."""
        if "small-cancellation" in pr.done or all(c in pr.facts for c in PI1_COORDS + (ASPH,)):
            return
        pr.done.add("small-cancellation")
        if pr.facts.get("contractible", (False,))[0]:
            return
        import finite_t0_pi1_certificates as pc
        down = pr.canon.down
        up = upper_sets(down)
        beat = beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
        weak = weak_core_mask(beat, down, up, linear=True)
        core = canonical(restrict(down, weak)).down
        h = pr.pres[1] if pr.collapsed is not None else height(core)
        if h <= 1:
            return    # a graph: `profile_pi1` settles everything
        # The Tietze result depends on the spanning tree; every root gives a presentation of π₁
        # whose complex is the order complex up to the dropped S² summands. Try a few.
        n_core = len(core)
        roots = [0] + sorted({n_core - 1, n_core // 2, n_core // 3, (2 * n_core) // 3} - {0})
        tz = sc = None
        for i, root in enumerate(roots if n_core <= 1500 else [0]):
            if i == 0 and pr.pres is not None:
                t = pr.pres[0]
            else:
                pres = (pc.edge_pres(core, pc.bfs_tree(core, root)) if pr.collapsed is None else
                        edge_pres_of_complex(pr.collapsed, n_core, root))
                t = tietze_simplify(pres.gens, pres.rels)
            got = small_cancellation(t.gens, t.rels)
            if got is not None:
                tz, sc = t, got
                if t.dropped == 0:
                    break
        if sc is None:
            pr.checks[ASPH].append("small cancellation: no C(6), C(4)-T(4) or C(3)-T(6)")
            self.fire("small-cancellation", False)
            return
        before = dict(pr.facts)
        trivial = pr.facts.get("simply-connected", (None,))[0]
        for c, v, why in sc_group_facts(tz.gens, tz.rels, trivial):
            pr.facts.setdefault(c, (v, f"tier2:small-cancellation {sc} ({why}; Huebschmann 1979, "
                                       "not checked against the source)"))
        if h <= 2 and tz.dropped == 0:
            complex_desc = ("order complex collapsed to dimension 2" if pr.collapsed is not None
                            else "2-dimensional order complex")
            pr.facts.setdefault(ASPH, (True, f"tier2:small-cancellation {sc} ({complex_desc}, "
                                             "no relator dropped)"))
        elif ASPH not in pr.facts:
            pr.reject_aspherical_model(1 - tz.gens + len(tz.rels), f"small cancellation {sc}")
        self.profile_rules(pr)
        self.fire("small-cancellation", pr.facts != before)

    def step_small_cancellation(self, sp: Space) -> None:
        if sp.n == 0:
            return
        profiles = self.comp_profiles(sp)
        for pr in profiles:
            try:
                self.profile_small_cancellation(pr)
            except Timeout:
                pr.checks["pi1"].append("small cancellation: timeout")
        self.assemble(sp, profiles, "components")

    # ------------------------------------------------------------ tier 2: the rule modules

    def step_rules(self, sp: Space, name: str) -> None:
        """One rule module (`RULE_STEPS`) on every component whose π₁ or asphericity
        coordinates are still undecided. The modules are used exactly as documented in them:

        * `finite_t0_rules_groups.settle` (R1–R13): group facts from presentations of π₁ (the
          Tietze-simplified edge-path presentation, and the recipe presentation of a
          `presentation` sample whose rebuild is digest-checked); asphericity of the space only
          through R1 (the digest-checked recipe) or the 2-skeleton route (weak core of height
          ≤ 2, no relator dropped: `tietze_is_space`).
        * `finite_t0_rules_aspherical.rules`: the recipe replay (digest-checked) first, then the
          poset alone; asphericity from the poset only when the weak core has height ≤ 2.
        * `finite_t0_rules_finite.settle`: group facts from the recipe or edge-path
          presentations. An aspherical two-dimensional presentation decides asphericity
          when its complex models the space or when the homology comparison fails.

        The sample origin is passed only for a connected space that carries one (`Space`).
        Every value a module returns is checked against the coordinates already established for
        the component (and, for a connected space, for the space); on any disagreement the
        module's whole result is discarded and the disagreement logged (`contradictions`, the
        `rule-contradictions` count, standard error), or raised with `strict_rules`."""
        if sp.n == 0:
            return
        profiles = self.comp_profiles(sp)
        single = len(profiles) == 1
        settled = False
        for pr in profiles:
            if pr.facts.get("contractible", (False,))[0] or \
                    all(c in pr.facts for c in PI1_COORDS + (ASPH,)):
                continue
            origin = sp.sample_origin if single else None
            tag = name + ("+origin" if origin else "")
            if tag in pr.done:
                continue
            pr.done.add(tag)
            try:
                self.profile_homology(pr)
                self.profile_pi1(pr)
            except Timeout:
                pass
            known = {c: v for c, (v, _) in pr.facts.items() if c in COMP_COORDS}
            if single:
                for c in PI1_COORDS + (ASPH,) + HOMOLOGY_COORDS:
                    if c in sp.est and c not in known:
                        known[c] = sp.est[c][0]
            _, weak, _, _ = self.core_data(pr.canon)
            if weak.bit_count() > self.settings.rule_max_core:
                pr.checks[ASPH].append(f"{name}: skipped (weak core of {weak.bit_count()} points)")
                continue
            start = time.process_time()
            try:
                got, flagged = self.call_rule_module(name, pr, origin, sp.digest if single else
                                                     pr.canon.digest, known)
            except RuleBudget:
                pr.checks[ASPH].append(f"{name}: CPU guard {self.settings.rule_cpu:g}s")
                self.fire(name + ":cpu-guard", True)
                continue
            except Timeout:
                pr.checks[ASPH].append(f"{name}: timeout")
                continue
            except AssertionError as e:      # a module's own internal contradiction check
                got, flagged = {}, [("internal", None, repr(e)[:300], None)]
            except Exception as e:          # a module failure gives nothing
                pr.checks[ASPH].append(f"{name}: failed ({type(e).__name__}: {str(e)[:120]})")
                continue
            finally:
                t = self.stats.setdefault("rule-cpu", {})
                t[name] = round(t.get(name, 0.0) + time.process_time() - start, 3)
            got = {c: (bool(v[0]), str(v[1])) for c, v in got.items()
                   if c in PI1_COORDS + (ASPH,) and v is not None and v[0] is not None}
            clashes = flagged + [(c, v, why, known[c]) for c, (v, why) in got.items()
                                 if c in known and known[c] != v]
            if clashes:
                entry = {"kind": "rule", "rule": name, "digest": sp.digest, "n": sp.n,
                         "component": pr.canon.digest, "origin": bool(origin),
                         "clashes": [[c, v, why, have] for c, v, why, have in clashes]}
                self.contradictions.append(entry)
                self.stats["rule-contradictions"] = self.stats.get("rule-contradictions", 0) + 1
                print(f"RULE CONTRADICTION ({name}, discarded): {json.dumps(entry)[:600]}",
                      file=sys.stderr, flush=True)
                if self.settings.strict_rules:
                    raise RuleContradiction(entry)
                continue
            for c, (v, why) in got.items():
                if c not in pr.facts:
                    pr.facts[c] = (v, f"tier2:{name}: {why}")
                    settled = True
            for c in PI1_COORDS + (ASPH,):
                if c not in pr.facts:
                    pr.checks[c].append(f"{name}: undecided")
            self.profile_rules(pr)
        before = len(sp.est)
        self.assemble(sp, profiles, "components")
        for pr in profiles:
            for c, msgs in pr.checks.items():
                for m in msgs:
                    if m not in sp.checks[c]:
                        sp.checks[c].append(m)
        self.fire(name, settled or len(sp.est) > before)

    def call_rule_module(self, name: str, pr: Profile, origin: dict | None, digest: str,
                         known: dict[str, bool]) -> tuple[dict, list]:
        """Run one rule module on a connected component: ({coordinate: (value, reason)}, the
        module's own reported disagreements with `known`)."""
        s = self.settings
        down = pr.canon.down
        with rule_budgets(s), cpu_budget(s.rule_cpu):
            if name == "rules-groups":
                import finite_t0_rules_groups as G
                obstruction = None
                if pr.pres is not None:
                    tz, h = pr.pres
                    tietze = (tz.gens, [tuple(w) for w in tz.rels])
                    is_space = h <= 2 and tz.dropped == 0
                    if not is_space and ASPH not in known:
                        obstruction = pr.aspherical_model_mismatch(1 - tz.gens + len(tz.rels))
                else:
                    got = G.tietze_of(down)
                    tietze = None if got is None else (got[0], [tuple(w) for w in got[1]])
                    is_space = bool(got and got[2])
                profile = {"down": down, "digest": digest, "known": dict(known),
                           "tietze": tietze, "tietze_is_space": is_space,
                           "tietze_obstruction": obstruction}
                if origin is not None:
                    profile["origin"] = origin
                facts = G.settle(profile, tc_limit=s.rule_tc_limit, seconds=s.rule_seconds)
                flagged = [(c, v, why, known.get(c)) for c, v, why in
                           G.settle.last_diag.get("contradictions", [])]
                return facts, flagged
            if name == "rules-aspherical":
                import finite_t0_rules_aspherical as A
                seconds = s.rule_seconds / 5
                facts = {}
                if pr.pres is not None:
                    tz, h = pr.pres
                    if tz.gens <= 4 and sum(map(len, tz.rels)) <= 60:
                        facts = A.presentation_facts(tz.gens, tz.rels, seconds, mechanical=False)
                        if h > 2 or tz.dropped:
                            model = facts.pop(ASPH, None)
                            reason = pr.aspherical_model_mismatch(1 - tz.gens + len(tz.rels))
                            if reason and model is not None and model[0]:
                                facts[ASPH] = (False, f"2-dimensional K(π₁,1): {reason}; {model[1]}")
                if all(c in known or c in facts for c in PI1_COORDS + (ASPH,)):
                    return facts, []
                additional = A.rules(down, origin=origin, digest=digest, seconds=seconds)
                clashes = [(c, value, why, facts[c][0]) for c, (value, why) in additional.items()
                           if c in facts and facts[c][0] != value]
                return additional | facts, clashes
            if name == "rules-finite":
                import finite_t0_rules_finite as F
                data = {"order": down,
                        "established": {c: [v, "established"] for c, v in known.items()}}
                if origin is not None:
                    data["origin"] = origin
                return F.settle(data, seconds=s.rule_seconds,
                                model_mismatch=pr.aspherical_model_mismatch), []
        raise ValueError(name)


# ---------------------------------------------------------------- passes
# Each pass yields (candidate down masks, move name); PRESERVED[move] is carried.

def pass_delete_block(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    n = sp.n
    k = state.setdefault("k", max(n // 2, 2))
    while k >= 2:
        i = state.get("i", 0)
        while i < n:
            state["i"] = i + k
            alive = ((1 << n) - 1) & ~(((1 << k) - 1) << i)
            if alive and alive != (1 << n) - 1:
                yield restrict(sp.down, alive), "delete-block"
            i += k
        k //= 2
        state["k"], state["i"] = k, 0


def classify_deletion(sp: Space, x: int) -> str:
    whole = (1 << sp.n) - 1
    if is_beat_point(x, whole, sp.down, sp.up, linear=True):
        return "beat-deletion"
    if is_weak_point(x, whole, sp.down, sp.up, linear=True):
        return "weak-deletion"
    return "delete-point"


def pass_delete_point(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    whole = (1 << sp.n) - 1
    for x in range(state.get("i", 0), sp.n):
        state["i"] = x
        yield restrict(sp.down, whole & ~(1 << x)), classify_deletion(sp, x)


def pass_beat(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    whole = (1 << sp.n) - 1
    for x in range(sp.n):
        if is_beat_point(x, whole, sp.down, sp.up, linear=True):
            yield restrict(sp.down, whole & ~(1 << x)), "beat-deletion"


def pass_weak(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    whole = (1 << sp.n) - 1
    for x in range(sp.n):
        if not is_beat_point(x, whole, sp.down, sp.up, linear=True) and is_weak_point(x, whole, sp.down, sp.up, linear=True):
            yield restrict(sp.down, whole & ~(1 << x)), "weak-deletion"


def contract(down: Order, a: int, b: int) -> Order:
    """Identify b with a (a ⋖ b): the order generated by the old one and b ≤ a."""
    n = len(down)

    def m(x: int) -> int:
        x = a if x == b else x
        return x - (x > b)

    pairs = {(m(lo), m(hi)) for lo, hi in covers_of(down)}
    pairs = {(lo, hi) for lo, hi in pairs if lo != hi}
    return from_covers(n - 1, pairs)


def contraction_has_contractible_fibres(down: Order, up: Order, lo: int, hi: int) -> bool:
    """Sufficient test for a cover contraction to preserve weak homotopy type.

    For the quotient identifying lo with hi, the inverse lower ideal of the merged point
    is down[hi]. For any other point y its inverse lower ideal is down[y], augmented by
    down[hi] if lo <= y. Only the points strictly above lo and not above hi give a new
    union to test. If each such union reduces to a point by weak deletions, its order
    complex is contractible. Apply McCord–Quillen's fibre lemma, trying the opposite
    orders too (Barmak, On Quillen's Theorem A for posets, Theorem 1.1).
    """
    for lower, upper, a, b in ((down, up, lo, hi), (up, down, hi, lo)):
        changed = upper[a] & ~upper[b] & ~(1 << a)
        if all(weak_core_mask(lower[y] | lower[b], lower, upper).bit_count() == 1
               for y in bits(changed)):
            return True
    return False


def pass_contract(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    for lo, hi in covers_of(sp.down)[state.get("i", 0):]:
        state["i"] = state.get("i", 0) + 1
        move = "contract-cover"
        # Keep the fibre search small on large witnesses, where it would run for every cover.
        if sp.n <= 200 and contraction_has_contractible_fibres(sp.down, sp.up, lo, hi):
            move = "weak-contract-cover"
        yield contract(sp.down, lo, hi), move


def pass_delete_cover(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    cov = covers_of(sp.down)
    for j in range(state.get("i", 0), len(cov)):
        state["i"] = j
        yield from_covers(sp.n, cov[:j] + cov[j + 1:]), "delete-cover"


def pass_chain_to_v(sp: Space, state: dict) -> Iterator[tuple[Order, str]]:
    """a ⋖ b ⋖ c becomes a ⋖ b, a ⋖ c (b ≤ c dropped)."""
    lc, uc = cover_lists(sp.down)
    cov = set(covers_of(sp.down))
    count = 0
    for b in range(sp.n):
        for c in uc[b]:
            for a in lc[b]:
                count += 1
                if count <= state.get("i", 0):
                    continue
                state["i"] = count
                yield from_covers(sp.n, (cov - {(b, c)}) | {(a, c)}), "chain-to-v"


def pass_move(sp: Space, state: dict, max_points: int = 150, max_moves: int = 2000) -> Iterator[tuple[Order, str]]:
    """Move the lower end of a covering pair to a point of the same depth; kept only when the
    counts do not grow and the canonical encoding drops (point-moving moves)."""
    if sp.n > max_points:
        return
    down = sp.down
    lc, uc = cover_lists(down)
    depth, _ = _depths(sp.n, lc, uc, down)
    cov = covers_of(down)
    covset = set(cov)
    tried = 0
    for lo, hi in cov:
        for other in range(sp.n):
            if other == lo or depth[other] != depth[lo] or (other, hi) in covset:
                continue
            if down[other] >> hi & 1:
                continue
            tried += 1
            if tried > max_moves:
                return
            try:
                cand = from_covers(sp.n, (covset - {(lo, hi)}) | {(other, hi)})
            except ValueError:
                continue
            if (len(cand), relations(cand)) <= (sp.n, relations(down)):
                yield cand, "move-cover"


def component_profile_key(pr: Profile) -> tuple | None:
    """What a component contributes to the whole-space coordinates of a disconnected space."""
    keys = ("torsion-free-homology", "trivial-first-homology", ASPH) + PI1_COORDS[1:] + ("contractible",)
    if any(c not in pr.facts for c in keys):
        return None
    return (pr.chi,) + tuple(pr.facts[c][0] for c in keys)


def make_pass_swap(pool: dict) -> Callable:
    def pass_swap(sp: Space, state: dict, ev: Evaluator) -> Iterator[tuple[Order, str]]:
        if len(sp.comps) < 2:
            return
        parts = [restrict(sp.down, c) for c in sp.comps]
        for i, part in enumerate(parts):
            pr = ev.profile(part)
            ev.profile_homology(pr)
            ev.profile_pi1(pr)
            key = component_profile_key(pr)
            if key is None:
                continue
            mine = pr.canon.key
            for other_key, other_down in pool.get(key, []):
                if other_key < mine:
                    rest = [p for j, p in enumerate(parts) if j != i]
                    yield disjoint_union(*(rest + [other_down])), "component-swap"
    return pass_swap


# ---------------------------------------------------------------- the reduction of one row

@dataclass
class Context:
    allowed: list[int]
    best: dict[int, dict]          # row -> record (see `record_of`)
    index: CoreIndex
    pool: dict                     # component profile key -> [(key, down)]
    settings: Settings


def record_of(sp: Space, provenance: dict) -> dict:
    """A JSON record of an established space (the format of reduced-witnesses.json)."""
    row = row_string(sp.row())
    return {
        "name": f"reduced:{row}", "row": row,
        "n": sp.n, "relations": relations(sp.down), "digest": sp.digest,
        "exact": sp.canon.exact,
        "encoding": [list(p) for p in sp.canon.encoding],
        "covers": [[lo, hi] for hi, lo in sp.canon.encoding],
        "values": {c: sp.est[c][0] for c in PROPERTIES},
        "evidence": {c: sp.est[c][1] for c in PROPERTIES},
        "provenance": provenance,
        **({"recipe": sp.recipe} if sp.recipe is not None else {}),
        **({"sampler_origin": sp.sample_origin} if sp.sample_origin is not None else {}),
    }


def space_of_record(rec: dict) -> Space:
    down = down_of_encoding(rec["n"], rec["encoding"])
    canon = Canon(down, tuple(tuple(p) for p in rec["encoding"]), rec.get("exact", True), rec["digest"])
    return Space(canon, {c: (rec["values"][c], rec["evidence"][c]) for c in PROPERTIES},
                 status="realises", recipe=rec.get("recipe"), sample_origin=rec.get("sampler_origin"))


def record_key(rec: dict) -> tuple:
    return (rec["n"], rec["relations"], tuple(tuple(p) for p in rec["encoding"]))


# ---------------------------------------------------------------- recipe-level moves

DECORATIONS = ("add-beat-points", "add-maximal-points", "semiregularise", "beat-extension")
SAFE_CONTEXT = ("disjoint-union", "suspension", "dual", "product")
# Smaller models of the same piece, tried in place of a named piece (everything recomputed).
PIECE_SWAPS = {
    "circle-model": ["circle-4", "circle-eleven"],
}


def _subterms(term, path=(), ctx=()):
    yield path, term, ctx
    if isinstance(term, dict):
        if isinstance(term.get("of"), list):
            for i, t in enumerate(term["of"]):
                yield from _subterms(t, path + ("of", i), ctx + (term["op"],))
        elif "of" in term:
            yield from _subterms(term["of"], path + ("of",), ctx + (term["op"],))


def _replace(term, path, new):
    if not path:
        return new
    term = dict(term)
    if path[0] == "of" and len(path) > 1 and isinstance(path[1], int):
        of = list(term["of"])
        of[path[1]] = _replace(of[path[1]], path[2:], new)
        term["of"] = of
    else:
        term["of"] = _replace(term["of"], path[1:], new)
    return term


def recipe_moves(term) -> Iterator[tuple[str, object]]:
    """Smaller recipe terms, coarse to fine: drop decorations, drop summands, hoist subterms,
    thin decorations, swap pieces for smaller models."""
    nodes = list(_subterms(term))
    safe = lambda ctx: all(op in SAFE_CONTEXT for op in ctx)
    for path, t, ctx in nodes:
        if isinstance(t, dict) and t.get("op") in DECORATIONS:
            yield ("recipe-drop-decoration" if safe(ctx) else "recipe-edit"), _replace(term, path, t["of"])
    for path, t, ctx in nodes:
        if isinstance(t, dict) and t.get("op") in ("wedge", "disjoint-union", "product") and len(t["of"]) > 1:
            for i in range(len(t["of"])):
                of = t["of"][:i] + t["of"][i + 1:]
                yield "recipe-drop-summand", _replace(term, path, of[0] if len(of) == 1 else {**t, "of": of})
    for path, t, ctx in nodes:
        if isinstance(t, dict) and path:
            yield "recipe-hoist", _replace(term, path[:-2] if isinstance(path[-1], int) else path[:-1], t)
    for path, t, ctx in nodes:
        if not isinstance(t, dict):
            continue
        move = "recipe-fewer-beats" if safe(ctx) else "recipe-edit"
        if t.get("op") == "add-beat-points":
            if t.get("copies", 1) > 1:
                yield move, _replace(term, path, {**t, "copies": t["copies"] - 1})
            below = list(t.get("below", ()))
            for i in range(len(below)):   # fewer points above the twins: still twins of a beat
                yield move, _replace(term, path, {**t, "below": below[:i] + below[i + 1:]})
        if t.get("op") == "beat-extension" and len(t.get("steps", ())) > 1:
            yield move, _replace(term, path, {**t, "steps": t["steps"][:-1]})
    for path, t, ctx in nodes:
        if isinstance(t, str):
            for alt in PIECE_SWAPS.get(t, ()):
                yield "recipe-swap-piece", _replace(term, path, alt)


def build_recipe(term, seconds: float = 20.0) -> Order | None:
    import finite_poset_constructions as fc

    def expand(t):
        if t == "circle-eleven":
            from finite_t0_fpp_models import CIRCLE_ELEVEN_COVERS
            return {"op": "covers", "n": 11, "covers": CIRCLE_ELEVEN_COVERS}
        if isinstance(t, dict) and "of" in t:
            return {**t, "of": [expand(x) for x in t["of"]] if isinstance(t["of"], list) else expand(t["of"])}
        return t
    try:
        with time_limit(seconds):
            return fc.build(expand(term))
    except Exception:
        return None


def recipe_is_structured(term) -> bool:
    return isinstance(term, dict) and term.get("op") != "covers"


def pass_recipe(sp: Space, state: dict) -> Iterator[tuple[Order, str, object]]:
    if not recipe_is_structured(sp.recipe):
        return
    seen = state.setdefault("seen", set())
    for move, term in recipe_moves(sp.recipe):
        key = json.dumps(term, sort_keys=True)
        if key in seen:
            continue
        seen.add(key)
        down = build_recipe(term)
        if down is not None and 0 < len(down) and (len(down), relations(down)) < sp.key[:2]:
            yield down, move, term


def attach_recipes(best: dict[int, dict]) -> int:
    """Give each unreduced best record the structured recipe of the stored witness it came from,
    where that recipe rebuilds exactly that poset (checked by canonical digest)."""
    by_file: dict[str, list[tuple[int, int]]] = defaultdict(list)
    for r, rec in best.items():
        ini = rec.get("initial") or {}
        src = ini.get("source") or ""
        if "recipe" in rec or "#" not in src or rec["n"] != ini.get("n"):
            continue
        f, i = src.rsplit("#", 1)
        by_file[f].append((r, int(i)))
    count = 0
    for f, items in by_file.items():
        try:
            ws = json.loads((STUDY / f).read_text())["witnesses"]
        except Exception:
            continue
        for r, i in items:
            term = ws[i].get("recipe") if i < len(ws) else None
            if not recipe_is_structured(term):
                continue
            down = build_recipe(term)
            if down is not None and canonical(down).digest == best[r]["digest"]:
                best[r]["recipe"] = term
                count += 1
    return count


PASS_ORDER = ("delete-block", "delete-point", "beat", "weak", "contract", "delete-cover",
              "chain-to-v", "move", "component-swap")


class RowReducer:
    def __init__(self, ctx: Context, row: int, deadline: float, log: Callable[[dict], None]) -> None:
        self.ctx = ctx
        self.row = row
        self.deadline = deadline
        self.log = log
        self.best_key = {r: record_key(rec) for r, rec in ctx.best.items()}
        self.stats: dict = {}
        self.ev = Evaluator(ctx.allowed, self.best_key, ctx.index, ctx.settings, self.stats)
        self.improved: dict[int, dict] = {}
        self.spray: list[dict] = []
        self.pending: dict[int, list[dict]] = defaultdict(list)
        self.passes = {
            "delete-block": pass_delete_block, "delete-point": pass_delete_point,
            "beat": pass_beat, "weak": pass_weak, "contract": pass_contract,
            "delete-cover": pass_delete_cover, "chain-to-v": pass_chain_to_v, "move": pass_move,
        }
        self.swap = make_pass_swap(ctx.pool)

    def candidate(self, down: Order, move: str, parent: Space, recipe=None) -> Space | None:
        if len(down) <= 300 and not is_poset(down):
            raise AssertionError(f"pass {move} produced a non-poset")
        carried = {c: (parent.est[c][0], f"carried:{move}:{parent.digest[:12]}")
                   for c in PRESERVED[move] if c in parent.est}
        try:
            sp = self.ev.evaluate(down, carried, origin=f"{move}:{parent.digest[:12]}")
        except Timeout:
            return None
        st = self.stats.setdefault("status", {})
        st[sp.status] = st.get(sp.status, 0) + 1
        mv = self.stats.setdefault("moves", {}).setdefault(move, [0, 0])
        mv[0] += 1
        if sp.status == "realises":
            r = sp.row()
            if recipe is not None and self.best_key.get(r, NO_WITNESS) > sp.key:
                sp.recipe = recipe
            if self.best_key.get(r, NO_WITNESS) > sp.key:
                prov = {"pass": move, "parent": parent.digest, "parent_n": parent.n,
                        "while_reducing": row_string(self.row), "time": time.time()}
                rec = record_of(sp, prov)
                old = self.best_key.get(r, NO_WITNESS)
                self.best_key[r] = sp.key
                self.improved[r] = rec
                event = {"event": "accept" if r == self.row else "spray", "row": row_string(r),
                         "target": row_string(self.row), "pass": move, "n": sp.n,
                         "old_n": old[0] if old != NO_WITNESS else None, "digest": sp.digest}
                mv[1] += 1
                if r != self.row:
                    self.spray.append(event)
                self.log(event)
        elif sp.status == "pending":
            self.record_pending(sp, move, parent)
        return sp

    def record_pending(self, sp: Space, move: str, parent: Space) -> None:
        unknown = sp.unknown(PROPERTIES)
        for r in self.ev.alive(sp):
            entries = self.pending[r]
            if any(e["digest"] == sp.digest for e in entries):
                continue
            entries.append({
                "n": sp.n, "relations": relations(sp.down), "digest": sp.digest,
                "covers": [[lo, hi] for hi, lo in sp.canon.encoding],
                "established": {c: list(v) for c, v in sp.est.items()},
                "unknown": unknown,
                "checks": {c: list(sp.checks.get(c, [])) for c in unknown},
                "origin": {"pass": move, "parent": parent.digest, "parent_n": parent.n},
            })
            entries.sort(key=lambda e: (e["n"], e["relations"], e["digest"]))
            del entries[5:]

    def current(self) -> Space:
        rec = self.improved.get(self.row) or self.ctx.best[self.row]
        sp = space_of_record(rec)
        got = self.ev.cache.setdefault(sp.digest, sp)
        if rec.get("recipe") is not None:
            got.recipe = rec["recipe"]
        if rec.get("sampler_origin") is not None:
            got.sample_origin = rec["sampler_origin"]
        return got

    def run(self) -> dict:
        cur = self.current()
        while time.time() < self.deadline:
            progress = False
            # Recipe passes first on witnesses with a structured recipe; flat passes after.
            for name in ("recipe",) + PASS_ORDER:
                state: dict = {}
                while time.time() < self.deadline:
                    hit = False
                    if name == "recipe":
                        moves = pass_recipe(cur, state)
                    elif name == "component-swap":
                        moves = ((d, m, None) for d, m in self.swap(cur, state, self.ev))
                    else:
                        moves = ((d, m, None) for d, m in self.passes[name](cur, state))
                    for down, move, recipe in moves:
                        if time.time() >= self.deadline:
                            break
                        sp = self.candidate(down, move, cur, recipe)
                        if sp is not None and sp.status == "realises" and sp.row() == self.row \
                                and sp.key < cur.key and self.best_key.get(self.row) == sp.key:
                            cur = sp
                            hit = progress = True
                            self.beat_core(cur)
                            cur = self.current()
                            break
                    if not hit:
                        break
            if not progress:
                break
        return {"row": row_string(self.row), "improved": {row_string(r): rec for r, rec in self.improved.items()},
                "spray": self.spray, "pending": {row_string(r): v for r, v in self.pending.items()},
                "stats": self.stats, "contradictions": self.ev.contradictions,
                "finished": time.time() < self.deadline}

    def beat_core(self, cur: Space) -> None:
        core = beat_core_mask((1 << cur.n) - 1, cur.down, cur.up, linear=True)
        if core != (1 << cur.n) - 1 and core:
            self.candidate(restrict(cur.down, core), "beat-core", cur)


# ---------------------------------------------------------------- loading the stored witnesses

def stored_witnesses() -> Iterator[tuple[str, dict]]:
    """Every stored witness with all 32 coordinates decided (the files `full32_collect.py` reads)."""
    paths = sorted(glob.glob(str(STUDY / "*.json")))
    paths = [p for p in paths if "full32" not in Path(p).name]
    paths += [str(STUDY / "full32-constructions.json")] + sorted(glob.glob(str(STUDY / "full32-term-search-*.json")))
    skip = {OUT.name, PENDING.name, PROGRESS.name, "RED-index.json"}
    for path in paths:
        if Path(path).name in skip or Path(path).stat().st_size > 60_000_000:
            continue
        try:
            data = json.loads(Path(path).read_text())
        except Exception:
            continue
        if not isinstance(data, dict) or not isinstance(data.get("witnesses"), list):
            continue
        for i, w in enumerate(data["witnesses"]):
            if not isinstance(w, dict) or "values" not in w:
                continue
            v = w["values"]
            if set(v) != set(PROPERTIES) or any(v[p] is None for p in PROPERTIES):
                continue
            yield f"{Path(path).name}#{i}", w


def witness_order(w: dict) -> Order | None:
    if w.get("covers") is not None:
        return from_covers(int(w["n"]), w["covers"])
    if w.get("recipe") is not None:
        import finite_poset_constructions as fc
        try:
            return fc.build(w["recipe"])
        except Exception:
            return None
    return None


def prepare(max_index_points: int = 3000) -> None:
    allowed = set(load_allowed())
    by_row: dict[int, list[tuple[tuple, str, dict]]] = defaultdict(list)
    seen: set[tuple] = set()
    t0 = time.time()
    for source, w in stored_witnesses():
        row = row_bits(w["values"])
        if row not in allowed:
            print("not an allowed row:", source, file=sys.stderr)
            continue
        n = int(w["n"]) if w.get("n") is not None else None
        sig = (row, n, json.dumps(w.get("covers"))[:2000] if w.get("covers") else source)
        if sig in seen:
            continue
        seen.add(sig)
        by_row[row].append(((n if n is not None else 10**9), source, w))
    print(f"collected {sum(map(len, by_row.values()))} witnesses for {len(by_row)} rows "
          f"in {time.time() - t0:.0f}s", flush=True)
    index = CoreIndex()
    best: dict[str, dict] = {}
    for count, (row, ws) in enumerate(sorted(by_row.items())):
        ws.sort(key=lambda t: t[0])
        chosen = None
        for rank, (n, source, w) in enumerate(ws):
            down = witness_order(w)
            if down is None:
                continue
            canon = canonical(down)
            values = {p: bool(w["values"][p]) for p in PROPERTIES}
            if rank < 3 and len(down) <= max_index_points:
                beat_d, weak_d = core_digests(canon.down)
                index.add(beat_d, weak_d, values, source)
            if chosen is None or canon.key < chosen[0].key:
                chosen = (canon, source, w, values)
            if rank >= 2:
                break
        if chosen is None:
            print("no buildable witness for", row_string(row), file=sys.stderr)
            continue
        canon, source, w, values = chosen
        sp = Space(canon, {c: (values[c], f"stored:{source}") for c in PROPERTIES})
        rec = record_of(sp, {"pass": "stored", "source": source, "name": w.get("name")})
        rec["initial"] = {"n": canon.n, "relations": relations(canon.down), "source": source,
                          "name": w.get("name"), "base": w.get("base")}
        best[row_string(row)] = rec
        assert rec["row"] == row_string(row)
        if count % 200 == 0:
            print(f"  {count} rows, {time.time() - t0:.0f}s", flush=True)
    missing = [row_string(r) for r in sorted(allowed) if row_string(r) not in best]
    write_json(OUT, {"properties": list(PROPERTIES),
                     "note": "smallest known witness per allowed row (finite_t0_reduce.py); "
                             "evidence per coordinate: stored:<source>, computed:<check>, "
                             "tier2:<check>, carried:<pass>:<parent>, core-iso:..., upper-bound",
                     "missing": missing, "witnesses": [best[r] for r in sorted(best)]})
    write_json(STUDY / "RED-index.json", index.to_json())
    print(f"prepared {len(best)} rows ({len(missing)} missing), index {len(index.beat)} beat / "
          f"{len(index.weak)} weak cores, {time.time() - t0:.0f}s")


# ---------------------------------------------------------------- state

def write_json(path: Path, data) -> None:
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(data))
    os.replace(tmp, path)


def active_pending(data: dict) -> dict:
    """Keep the active queue free of deferred spaces, including records from older runs."""
    rows = {}
    for row, entries in data.get("rows", {}).items():
        active = [entry for entry in entries if entry["digest"] not in DEFERRED_DIGESTS]
        if active:
            rows[row] = active
    return {**data, "rows": rows}


def load_state() -> tuple[dict, dict, dict, CoreIndex]:
    out = json.loads(OUT.read_text())
    pending = json.loads(PENDING.read_text()) if PENDING.exists() else {"rows": {}}
    progress = json.loads(PROGRESS.read_text()) if PROGRESS.exists() else {}
    index = CoreIndex.from_json(json.loads((STUDY / "RED-index.json").read_text()))
    return out, active_pending(pending), progress, index


def build_pool(best: dict[int, dict], max_points: int = 400) -> dict:
    """Connected established spaces by component profile (for component swaps)."""
    pool: dict = defaultdict(list)
    for rec in best.values():
        v = rec["values"]
        if not v["connected"] or v["empty"] or rec["n"] > max_points:
            continue
        down = down_of_encoding(rec["n"], rec["encoding"])
        chi = euler_characteristic(down)
        key = (chi, v["torsion-free-homology"], v["trivial-first-homology"], v[ASPH]) + \
            tuple(v[c] for c in PI1_COORDS[1:]) + (v[HSPACE],)
        pool[key].append((record_key(rec), down))
    for k in pool:
        pool[k].sort(key=lambda t: t[0])
        del pool[k][3:]
    return dict(pool)


_CTX: Context | None = None


def _worker(row: int, seconds: float, conn) -> None:
    signal.signal(signal.SIGINT, signal.SIG_DFL)
    signal.signal(signal.SIGTERM, signal.SIG_DFL)
    events: list[dict] = []
    try:
        reducer = RowReducer(_CTX, row, time.time() + seconds, events.append)
        result = reducer.run()
        result["events"] = events
    except Exception as e:  # report, do not lose the pool
        import traceback
        result = {"row": row_string(row), "error": repr(e), "traceback": traceback.format_exc(),
                  "events": events}
    conn.send(result)
    conn.close()


def merge_stats(total: dict, part: dict) -> None:
    for k, v in part.items():
        if isinstance(v, dict):
            merge_stats(total.setdefault(k, {}), v)
        elif isinstance(v, list):
            cur = total.setdefault(k, [0] * len(v))
            for i, x in enumerate(v):
                cur[i] += x
        else:
            total[k] = total.get(k, 0) + v


def xbxc_rows(out: dict) -> list[str]:
    return sorted(rec["row"] for rec in out["witnesses"]
                  if (rec.get("initial") or {}).get("base") in ("XB", "XC"))


def run(args) -> None:
    import multiprocessing as mp
    from multiprocessing.connection import wait

    global _CTX
    out, pending, progress, index = load_state()
    allowed = load_allowed()
    best = {string_row(rec["row"]): rec for rec in out["witnesses"]}
    settings = Settings(sat_short=args.sat_short, sat_long=args.sat_long, theory=not args.no_theory,
                        group_seconds=args.group_seconds)
    print(f"attached {attach_recipes(best)} structured recipes", flush=True)
    pool = build_pool(best)
    _CTX = Context(allowed, best, index, pool, settings)
    if args.rows:
        targets = [string_row(r) for r in args.rows]
    elif args.group == "xbxc":
        targets = [string_row(r) for r in xbxc_rows(out)]
    else:
        targets = list(best)
    targets = [r for r in targets if r in best and best[r]["n"] <= args.max_points]
    progress.setdefault("round", 1)
    progress.setdefault("done", [])
    progress.setdefault("stats", {})
    progress.setdefault("spray", 0)
    tag = args.tag or ("rows" if args.rows else args.group or "all")
    done_key = f"done:{tag}"
    progress.setdefault(done_key, [])
    log_file = LOG.open("a")
    LOCK.write_text(f"{os.getpid()}\n")

    def log(event: dict) -> None:
        event.setdefault("time", time.time())
        log_file.write(json.dumps(event) + "\n")
        log_file.flush()

    def save() -> None:
        out["witnesses"] = [best[r] for r in sorted(best)]
        write_json(OUT, out)
        write_json(PENDING, pending)
        write_json(PROGRESS, progress)
        write_json(STUDY / "RED-index.json", index.to_json())

    def merge(res: dict) -> None:
        nonlocal pool
        for e in res.get("events", []):
            log(e)
        if "error" in res:
            log({"event": "error", "row": res["row"], "error": res["error"], "traceback": res["traceback"]})
            return
        for rstr, rec in res["improved"].items():
            r = string_row(rstr)
            if record_key(rec) < record_key(best[r]):
                rec["initial"] = best[r].get("initial")
                best[r] = rec
                beat_d, weak_d = core_digests(down_of_encoding(rec["n"], rec["encoding"]))
                index.add(beat_d, weak_d, rec["values"], f"reduced:{rec['digest'][:12]}")
        progress["spray"] += len(res["spray"])
        for rstr, entries in active_pending({"rows": res["pending"]})["rows"].items():
            cur = pending["rows"].setdefault(rstr, [])
            have = {e["digest"] for e in cur}
            cur.extend(e for e in entries if e["digest"] not in have)
            cur.sort(key=lambda e: (e["n"], e["relations"], e["digest"]))
            del cur[5:]
        merge_stats(progress["stats"], res["stats"])
        if res["contradictions"]:
            progress.setdefault("contradictions", []).extend(res["contradictions"][:20])
        progress[done_key].append(res["row"])
        log({"event": "row-done", "row": res["row"], "n": best[string_row(res["row"])]["n"],
             "improved": len(res["improved"]), "spray": len(res["spray"]),
             "finished": res["finished"], "status": res["stats"].get("status", {}),
             "evaluated": res["stats"].get("evaluated", 0)})

    ctx = mp.get_context("fork")
    rounds = args.rounds
    running: dict = {}

    def stop(signum, frame):
        raise KeyboardInterrupt

    # A background run (nohup, &) has SIGINT ignored: SIGTERM and SIGINT both stop it cleanly.
    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    try:
        for _ in range(rounds):
            done = {string_row(r) for r in progress[done_key]}
            queue = sorted((r for r in targets if r not in done), key=lambda r: record_key(best[r]))
            last_save = time.time()
            while queue or running:
                while queue and len(running) < args.jobs:
                    row = queue.pop(0)
                    _CTX = Context(allowed, best, index, pool, settings)
                    seconds = min(args.seconds_per_row, args.seconds_base + args.seconds_per_point * best[row]["n"])
                    recv, send = ctx.Pipe(duplex=False)
                    proc = ctx.Process(target=_worker, args=(row, seconds, send))
                    proc.start()
                    send.close()
                    running[recv] = (proc, row, time.time())
                for conn in wait(list(running), timeout=30):
                    proc, row, started = running.pop(conn)
                    try:
                        res = conn.recv()
                    except EOFError:
                        res = {"row": row_string(row), "error": "worker died", "traceback": "",
                               "events": []}
                    proc.join()
                    merge(res)
                if time.time() - last_save > 60:
                    save()
                    pool = build_pool(best)
                    last_save = time.time()
            save()
            progress[done_key] = []
            progress["round"] = progress.get("round", 1) + 1
            save()
    except KeyboardInterrupt:
        print("interrupted; saving", file=sys.stderr)
        for conn, (proc, row, _) in running.items():
            proc.terminate()
        save()
        raise SystemExit(130)
    finally:
        log_file.close()
        if running_pid() == os.getpid():
            LOCK.unlink(missing_ok=True)


# ---------------------------------------------------------------- adopting outside witnesses

LOCK = STUDY / "RED-run.lock"


def running_pid() -> int | None:
    """The pid of a live `run` (from its lock file), or None."""
    try:
        pid = int(LOCK.read_text().split()[0])
        os.kill(pid, 0)
    except (OSError, ValueError, IndexError):
        return None
    return pid


def incoming_posets(path: Path) -> Iterator[tuple[str, dict]]:
    """The posets of a file, as (source, item): a JSON list of items; a dict with `witnesses`
    (the format of reduced-witnesses.json); or a dict with `improvements`, row -> list of
    records (RAND-hits.json, RAND-resolved.json). An item has `n` and `covers` (pairs
    [lower, upper]) or a canonical `encoding` (pairs (upper, lower)); optionally the `row` it
    claims and the sampler's origin (`sampler_origin`, or an `origin` / `provenance` with
    generator, index and params)."""
    data = json.loads(Path(path).read_text())
    items: list[dict] = []
    if isinstance(data, list):
        items = data
    elif isinstance(data.get("witnesses"), list):
        items = data["witnesses"]
    elif isinstance(data.get("improvements"), dict):
        for row, recs in data["improvements"].items():
            items.extend({**rec, "row": rec.get("row", row)} for rec in recs)
    for i, item in enumerate(items):
        yield f"{Path(path).name}#{i}", item


def poset_of_item(item: dict) -> Order | None:
    if item.get("n") is None:
        return None
    n = int(item["n"])
    if item.get("covers") is not None:
        return from_covers(n, [tuple(p) for p in item["covers"]])
    if item.get("encoding") is not None:
        return from_covers(n, [(lo, hi) for hi, lo in item["encoding"]])
    return None


def origin_of_item(item: dict) -> dict | None:
    for key in ("sampler_origin", "origin", "provenance"):
        o = item.get(key)
        if isinstance(o, dict) and {"generator", "index", "params"} <= set(o):
            return o
    return None


SIZE_BANDS = ((0, 50), (51, 100), (101, 200), (201, 500), (501, 1000), (1001, 10**6))


def size_table(before: dict[str, int], after: dict[str, int]) -> list[str]:
    """Before/after lines: total, largest, rows with fewer points, size bands."""
    lines = [f"total points: before {sum(before.values()):,}, after {sum(after.values()):,}",
             f"largest witness: before {max(before.values()):,}, after {max(after.values()):,}",
             f"rows with fewer points: {sum(1 for r in after if after[r] < before[r])}"]
    for lo, hi in SIZE_BANDS:
        lines.append(f"  witnesses with {lo}-{hi} points: before "
                     f"{sum(1 for v in before.values() if lo <= v <= hi)}, after "
                     f"{sum(1 for v in after.values() if lo <= v <= hi)}")
    return lines


def adopt_items(items: Iterable[tuple[str, dict]], ev: Evaluator, best: dict[int, dict],
                index: CoreIndex, log: Callable[[dict], None] = lambda e: None) -> dict:
    """Re-evaluate outside witnesses with `ev` (the registered evaluator, no carried values) and
    accept each one that is established on all 32 coordinates, realises the row it claims (if
    it claims one) and is smaller than that row's best in the shortlex order. `ev.best_key`
    and `best` are updated in place. Returns {"accepted": [...], "rejected": [...]}."""
    report: dict = {"accepted": [], "rejected": []}

    def reject(source, reason, **kw):
        report["rejected"].append({"source": source, "reason": reason, **kw})

    for source, item in items:
        down = poset_of_item(item)
        if down is None or not is_poset(down):
            reject(source, "no poset")
            continue
        claimed = item.get("row")
        try:
            sp = ev.evaluate(down, None, origin=f"adopt:{source}", sample_origin=origin_of_item(item))
        except Timeout:
            reject(source, "timeout", n=len(down))
            continue
        info = {"n": sp.n, "digest": sp.digest, "claimed_row": claimed}
        if sp.status == "contradiction":
            reject(source, "contradiction", **info)
            print(f"ADOPT CONTRADICTION: {source} {sp.digest}", file=sys.stderr, flush=True)
            continue
        if sp.status == "deferred":
            reject(source, "deferred to an open problem", **info)
            continue
        if sp.status == "pruned":
            reject(source, "not smaller than the best of any consistent row", **info)
            continue
        if sp.status != "realises":
            unknown = sp.unknown(PROPERTIES)
            reject(source, "undecided", unknown=unknown,
                   checks={c: list(sp.checks.get(c, []))[-4:] for c in unknown}, **info)
            continue
        r = sp.row()
        if claimed is not None and string_row(claimed) != r:
            reject(source, "row mismatch", row=row_string(r), **info)
            print(f"ADOPT ROW MISMATCH: {source} claims {claimed}, evaluates to {row_string(r)}",
                  file=sys.stderr, flush=True)
            continue
        if not ev.best_key.get(r, NO_WITNESS) > sp.key:
            reject(source, "not smaller than the current best", row=row_string(r), **info)
            continue
        old = best.get(r)
        rec = record_of(sp, {"pass": "adopt", "source": source, "time": time.time(),
                             "claimed_provenance": item.get("provenance")})
        rec["initial"] = (old or {}).get("initial")
        best[r] = rec
        ev.best_key[r] = sp.key
        beat_d, weak_d = core_digests(sp.down)
        index.add(beat_d, weak_d, rec["values"], f"reduced:{sp.digest[:12]}")
        report["accepted"].append({"source": source, "row": row_string(r), "n": sp.n,
                                   "old_n": old["n"] if old else None, "digest": sp.digest})
        log({"event": "adopt", "row": row_string(r), "n": sp.n,
             "old_n": old["n"] if old else None, "digest": sp.digest, "source": source})
    return report


def adopt(args) -> None:
    pid = running_pid()
    if pid is not None and not args.force:
        raise SystemExit(f"the reducer is running (pid {pid}); stop it (SIGTERM) first")
    out, pending, progress, index = load_state()
    allowed = load_allowed()
    best = {string_row(rec["row"]): rec for rec in out["witnesses"]}
    before = {row_string(r): rec["n"] for r, rec in best.items()}
    best_key = {r: record_key(rec) for r, rec in best.items()}
    settings = Settings(sat_short=args.sat_short, sat_long=args.sat_long,
                        group_seconds=args.group_seconds)
    stats: dict = {}
    ev = Evaluator(allowed, best_key, index, settings, stats)
    reports = {}
    with LOG.open("a") as log_file:
        def log(event: dict) -> None:
            if args.dry_run:          # nothing is merged: nothing goes to the event log
                return
            event.setdefault("time", time.time())
            log_file.write(json.dumps(event) + "\n")
            log_file.flush()
        for path in args.files:
            reports[str(path)] = rep = adopt_items(incoming_posets(Path(path)), ev, best, index, log)
            print(f"{path}: {len(rep['accepted'])} accepted, {len(rep['rejected'])} rejected "
                  f"({dict(Counter(x['reason'] for x in rep['rejected']))})", flush=True)
    if not args.dry_run:
        out["witnesses"] = [best[r] for r in sorted(best)]
        write_json(OUT, out)
        write_json(STUDY / "RED-index.json", index.to_json())
    after = {row_string(r): rec["n"] for r, rec in best.items()}
    lines = size_table(before, after)
    print("\n".join(lines))
    if args.report:
        write_json(Path(args.report), {"files": reports, "table": lines, "stats": stats,
                                       "contradictions": ev.contradictions,
                                       "dry_run": bool(args.dry_run)})


# ---------------------------------------------------------------- the size table

def core_chain_count(rec: dict) -> int:
    down = down_of_encoding(rec["n"], rec["encoding"]) if "encoding" in rec else from_covers(rec["n"], rec["covers"])
    up = upper_sets(down)
    total = 0
    for comp in components(down, up):
        core = beat_core_mask(comp, down, up, linear=True)
        total += chain_count(restrict(down, core))
    return total


TIER2_CHECKS = {"pi1", "pi1-target", "graph", "s2-summand", "collapse-to-graph", "lyndon",
                "free-higher", "cyclic", "abelianisation", "one-relator", "todd-coxeter",
                "permutation-rep", "torsion-power", "knuth-bendix", "free-product", "group-timeout",
                "small-cancellation",
                "automorphisms-long", "sat-long", "propagation"}


def table(args) -> None:
    out, pending, progress, _ = load_state()
    rows = {rec["row"]: rec for rec in out["witnesses"]}
    before = {r: rec["initial"]["n"] for r, rec in rows.items()}
    after = {r: rec["n"] for r, rec in rows.items()}
    lines = []
    lines.append(f"rows: {len(rows)}")
    lines.append(f"total points: before {sum(before.values()):,}, after {sum(after.values()):,}")
    lines.append(f"largest witness: before {max(before.values()):,}, after {max(after.values()):,}")
    improved = [r for r in rows if rows[r]["provenance"]["pass"] != "stored"]
    lines.append(f"rows with a smaller witness: {len(improved)} "
                 f"(fewer points: {sum(1 for r in rows if after[r] < before[r])})")
    for lo, hi in ((0, 50), (51, 100), (101, 200), (201, 500), (501, 1000), (1001, 10**6)):
        b = sum(1 for r in rows if lo <= before[r] <= hi)
        a = sum(1 for r in rows if lo <= after[r] <= hi)
        lines.append(f"  witnesses with {lo}-{hi} points: before {b}, after {a}")
    lines.append("XB/XC rows (before -> after):")
    for r in xbxc_rows(out):
        rec = rows[r]
        lines.append(f"  {r} {rec['initial'].get('name')}: {before[r]} -> {after[r]}")
    if args.chains:
        initial_path = STUDY / "RED-initial-witnesses.json"
        initial = {rec["row"]: rec for rec in json.loads(initial_path.read_text())["witnesses"]} \
            if initial_path.exists() else rows
        cb, ca = {}, {}
        for r, rec in rows.items():
            cb[r] = core_chain_count(initial[r])
            ca[r] = cb[r] if rec["digest"] == initial[r]["digest"] else core_chain_count(rec)
        for label, c in (("before", cb), ("after", ca)):
            lines.append(f"core chains {label}: total {sum(c.values()):,}, max {max(c.values()):,}, "
                         f"rows over 500: {sum(1 for v in c.values() if v > 500)}")
    lines.append(f"spray hits: {progress.get('spray', 0)}")
    checks = progress.get("stats", {}).get("checks", {})
    moves = progress.get("stats", {}).get("moves", {})
    status = progress.get("stats", {}).get("status", {})
    lines.append(f"candidates by outcome: {status}")
    lines.append("moves (tried, accepted for some row): " +
                 ", ".join(f"{k} {v[0]}/{v[1]}" for k, v in sorted(moves.items())))
    for tier, names in (("tier 1", sorted(k for k in checks if k not in TIER2_CHECKS)),
                        ("tier 2", sorted(k for k in checks if k in TIER2_CHECKS))):
        lines.append(f"{tier} checks (fired, settled a coordinate): " +
                     ", ".join(f"{k} {checks[k][0]}/{checks[k][1]}" for k in names))
    per_coord: Counter = Counter()
    for entries in pending["rows"].values():
        for e in entries:
            for c in e["unknown"]:
                per_coord[c] += 1
    live = {r: [e for e in v if (e["n"], e["relations"]) < (after[r], rows[r]["relations"])]
            for r, v in pending["rows"].items()}
    lines.append(f"pending: {len(pending['rows'])} rows, {sum(len(v) for v in pending['rows'].values())} "
                 f"candidates ({sum(len(v) for v in live.values())} still smaller than the best)")
    for c, k in per_coord.most_common():
        lines.append(f"  unknown {c}: {k} candidates")
    lines.append(f"contradictions: {len(progress.get('contradictions', []))}")
    print("\n".join(lines))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("prepare")
    p = sub.add_parser("run")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--rows", nargs="*")
    p.add_argument("--group", choices=["xbxc", "all"], default=None)
    p.add_argument("--tag", default=None, help="name of the resumable pass (default from the selection)")
    p.add_argument("--max-points", type=int, default=10**9)
    p.add_argument("--seconds-per-row", type=float, default=900.0, help="cap on the time per row")
    p.add_argument("--seconds-base", type=float, default=30.0)
    p.add_argument("--seconds-per-point", type=float, default=1.0)
    p.add_argument("--sat-short", type=float, default=2.0)
    p.add_argument("--sat-long", type=float, default=20.0)
    p.add_argument("--group-seconds", type=float, default=5.0)
    p.add_argument("--rounds", type=int, default=1)
    p.add_argument("--no-theory", action="store_true")
    t = sub.add_parser("table")
    t.add_argument("--chains", action="store_true")
    a = sub.add_parser("adopt", help="re-evaluate outside witnesses and merge the smaller ones")
    a.add_argument("files", nargs="+")
    a.add_argument("--report", default=None, help="write the accepted/rejected report here")
    a.add_argument("--dry-run", action="store_true")
    a.add_argument("--force", action="store_true", help="even if a run's lock file is live")
    a.add_argument("--sat-short", type=float, default=2.0)
    a.add_argument("--sat-long", type=float, default=60.0)
    a.add_argument("--group-seconds", type=float, default=10.0)
    args = parser.parse_args()
    if args.command == "prepare":
        prepare()
    elif args.command == "run":
        run(args)
    elif args.command == "adopt":
        adopt(args)
    else:
        table(args)


if __name__ == "__main__":
    main()
