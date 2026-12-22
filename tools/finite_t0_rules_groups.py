"""Rules settling π₁ and asphericity coordinates of finite T₀ spaces whose fundamental group the
reducer's tier-2 automations (`finite_t0_reduce.analyse_group`, `small_cancellation`) leave
unidentified.

Entry point: `settle(profile)` takes a dict with any of

* ``down`` (the order, as the reducer's tuple of lower-set bitmasks) or ``covers`` + ``n``;
* ``tietze``: a Tietze-simplified edge-path presentation ``(gens, rels)`` of π₁ (letters 2s, 2s+1);
* ``origin``: the sample's recipe (`finite_t0_random`), e.g. ``{"generator": "presentation",
  "candidate": "beat-core", "params": {"gens": 2, "relators": [[1, -2, ...], ...]}}``;
* ``digest``: the canonical digest of the space (used to check the recipe rebuilds it);
* ``known``: coordinates already established, ``{coord: bool}``;

and returns ``{coordinate: (bool, reason)}``, setting a coordinate only when it is proved by a
rule below. The coordinates are the reducer's: ``simply-connected``,
``abelian-fundamental-group``, ``finite-fundamental-group``, ``torsion-free-fundamental-group``
and ``aspherical``. The space is assumed connected.

Rules (hypotheses exact; each has a test in `tests/test_finite_t0_rules_groups.py`):

R1 *Recipe presentation complex.* Hypothesis: the origin is the `presentation` generator, and
   rebuilding `finite_poset_constructions.presentation_complex(gens, relators)` and taking the
   raw poset, its beat core or its weak core (per ``candidate``) gives a poset whose canonical
   digest equals the space's. Then the space is weakly homotopy equivalent to the standard
   presentation complex P of ⟨gens | relators⟩ (the construction's docstring: McCord and
   Barmak's non-Hausdorff mapping cylinder; beat-point and weak-point deletion are weak
   equivalences, Stong and Barmak–Minian). So π₁ is the recipe group and the space is
   aspherical iff P is. Freely or cyclically reducing a relator, and inverting or cyclically
   permuting it, changes the attaching map by a homotopy, so P is unchanged up to homotopy.
   A relator that reduces to the empty word, or that duplicates another up to cyclic
   permutation and inversion, splits off an S² wedge summand (homotopy-equivalent attaching
   maps), so P is not aspherical (S² is a retract, π₂ ≠ 0).

R2 *Abelianisation* (Smith normal form of the exponent matrix): a map onto ℤ gives infinite and
   nontrivial; torsion gives nontrivial.

R3 *Finite quotients.* A homomorphism to a finite permutation group, found by search (images of
   the first generator over conjugacy-class representatives, the others over the whole group;
   every relator checked). A nonabelian image gives nonabelian and nontrivial; a nontrivial image
   gives nontrivial. Groups searched: S_n (n ≤ 6, or 7 for two generators) and PSL(2, p) on the
   projective line (p ≤ 13), as permutation groups.

R4 *Reidemeister–Schreier.* For a finite-index subgroup H (a point stabiliser of a transitive
   action from R3), the abelianisation of H is H₁ of the corresponding cover of P, computed from
   the Schreier graph (cellular chain complex of the cover). Free rank > 0 gives H infinite,
   hence the group infinite (and nontrivial). The cover's χ is the index times χ(P).
   Standard (Lyndon–Schupp II.4, Hatcher 1.3; not checked against the source).

R5 *Coset enumeration* with a larger budget (`finite_t0_reduce.todd_coxeter`): a complete
   coset table of the trivial subgroup with N cosets gives |G| = N: trivial iff N = 1, abelian
   read off the regular representation, nontrivial finite gives torsion and not aspherical
   (Hatcher Prop. 2.45).

R6 *Perfect group.* If the abelianisation is trivial, G is abelian iff G is trivial. So a
   nontrivial perfect group is nonabelian.

R7 *One relator (recipe or Tietze presentation, P = the presentation complex).* For one
   cyclically reduced relator r on ≥ 1 generators: if r is not a proper power, P is aspherical
   (Lyndon's identity theorem; Lyndon–Schupp III.11, not checked against the source) and G is
   torsion-free (Karrass–Magnus–Solitar; Lyndon–Schupp IV.5.2, not checked against the source).
   If r = uᵏ (k ≥ 2, u ≠ 1 in the free group), G has an element of order exactly k (the same
   theorem), so G has torsion and P is not aspherical. Nonabelian cases: on g ≥ 2 generators,
   if some generator does not occur in r, then G ≅ ⟨the others | r⟩ ∗ F, nonabelian when the
   free factor F has rank ≥ 2 or the other factor is nontrivial (it is, unless it is ⟨x | x^{±1}⟩).
   If g ≥ 3 and every generator occurs, the g − 1 generators other than one occurring in r
   freely generate a free subgroup of rank ≥ 2 (Freiheitssatz, Magnus; Lyndon–Schupp IV.5.1,
   not checked against the source). Two generators: R13.

R8 *Small cancellation of the recipe presentation.* The reducer's `small_cancellation`
   (C(6), C(4)–T(4), C(3)–T(6); no proper powers, no repeated relators) applied to the
   cyclically reduced recipe relators. Then P is aspherical (Huebschmann 1979, Thm 4, as cited
   by the reducer; not checked against the source) and `sc_group_facts` applies; with R1 the
   space is aspherical.

R9 *Gersten's weight test on the recipe presentation.* A presentation (cyclically reduced
   relators, none a proper power, no two equal up to cyclic permutation and inversion) whose
   star graph carries a weight function w on its edges (the corners of the relators) with
   (i) w ≥ 0 on every edge, (ii) Σ_corners of r (1 − w) ≥ 2 for every relator r, and (iii)
   every reduced cycle in the star graph of weight ≥ 2, is diagrammatically reducible, hence
   its presentation complex is aspherical (Gersten, "Reducible diagrams and equations over
   groups", 1987, Thm 4.7; Pride's survey; not checked against the source). Found by a linear
   programme with cycle cuts (exact rationals checked afterwards).

R10 *Aspherical 2-complex consequences* (`finite_t0_reduce.sc_group_facts`): torsion-free; χ ≠ 1
   gives nontrivial, hence infinite; χ < 0 or an abelianisation not 0, ℤ or ℤ² gives
   nonabelian. Plus R6: an aspherical P with trivial abelianisation and nontrivial π₁ is
   nonabelian.

R11 *Not aspherical* when π₁ is finite and nontrivial, or has torsion (Hatcher Prop. 2.45).
   Simply connected: aspherical iff acyclic (Hurewicz and Whitehead).

R12 *Cyclic subgroups of finite index* (`cyclic_subgroup_rules`). Coset enumeration of
   H = ⟨g⟩ for each generator g; a completed table of index N gives: N = 1, G cyclic (so
   G ≅ its abelianisation); a nonabelian coset action, G nonabelian; H, the stabiliser of coset
   0, is cyclic, so its Reidemeister–Schreier abelianisation is H itself: ℤ/m gives |G| = N·m,
   ℤ gives G infinite and virtually ℤ, hence with torsion unless G ≅ ℤ (a torsion-free virtually
   infinite cyclic group is infinite cyclic; Stallings 1968, not checked against the source).
   Soundness of a completed HLT enumeration: Holt–Eick–O'Brien, Handbook of Computational
   Group Theory, ch. 5 (not checked against the source).

R13 *Two-generator one-relator groups* (`two_generator_one_relator_abelian`): for r cyclically
   reduced and not a proper power, ⟨a, b | r⟩ is abelian iff Whitehead minimisation takes r to
   length 1 (ℤ) or to a length-4 word with zero exponent sums (ℤ²). Uses Karrass–Magnus–Solitar,
   Nielsen equivalence of generating pairs of ℤ and ℤ², Magnus' theorem on equal normal
   closures (Lyndon–Schupp II.5.8) and Whitehead's peak reduction (Lyndon–Schupp I.4); none
   checked against the source.

Nothing here is new mathematics; the sources are as marked. Nothing is certified in Lean.

This module was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
"""
from __future__ import annotations

import ast
from collections import defaultdict
from fractions import Fraction
import json
import time
from itertools import permutations
from pathlib import Path
import sys
from typing import Sequence

sys.path.insert(0, str(Path(__file__).parent))

import finite_t0_reduce as red  # noqa: E402
from finite_t0_reduce import (  # noqa: E402
    Word, cyclic_key, cyclic_reduce, exponent_vector, free_reduce, inverse, proper_power,
    smith_invariants,
)

SC, AB, FIN, TF, ASPH = ("simply-connected", "abelian-fundamental-group",
                         "finite-fundamental-group", "torsion-free-fundamental-group",
                         "aspherical")
COORDS = (SC, AB, FIN, TF, ASPH)


# ---------------------------------------------------------------- presentations

def letters_to_word(rel: Sequence[int]) -> Word:
    """±(i + 1) letters (the recipe convention) to the 2s / 2s+1 convention."""
    return tuple(2 * (abs(x) - 1) + (1 if x < 0 else 0) for x in rel)


def normalise(gens: int, rels: Sequence[Word]) -> tuple[list[Word], int]:
    """Cyclically reduced relators with duplicates (up to cyclic permutation and inversion) and
    empty relators removed; returns (relators, number removed). Each removal is an S² wedge
    summand of the presentation complex (R1)."""
    out: dict[Word, Word] = {}
    removed = 0
    for r in rels:
        w = cyclic_reduce(tuple(r))
        if not w:
            removed += 1
            continue
        k = cyclic_key(w)
        if k in out:
            removed += 1
        else:
            out[k] = w
    return list(out.values()), removed


# ---------------------------------------------------------------- permutation groups

Perm = tuple[int, ...]


def pmul(p: Perm, q: Perm) -> Perm:
    """p then q (right action, as `finite_t0_reduce.perm_word`)."""
    return tuple(q[i] for i in p)


def pinv(p: Perm) -> Perm:
    out = [0] * len(p)
    for i, x in enumerate(p):
        out[x] = i
    return tuple(out)


def closure(gens: Sequence[Perm]) -> list[Perm]:
    k = len(gens[0])
    ident = tuple(range(k))
    seen = {ident}
    frontier = [ident]
    while frontier:
        nxt = []
        for g in frontier:
            for s in gens:
                h = pmul(g, s)
                if h not in seen:
                    seen.add(h)
                    nxt.append(h)
        frontier = nxt
    return sorted(seen)


def class_reps(elements: list[Perm], gens: Sequence[Perm]) -> list[Perm]:
    """Conjugacy-class representatives of the group with these elements and generators."""
    seen: set[Perm] = set()
    reps = []
    ginv = [pinv(s) for s in gens]
    for x in elements:
        if x in seen:
            continue
        reps.append(x)
        seen.add(x)
        frontier = [x]
        while frontier:
            nxt = []
            for y in frontier:
                for s, si in zip(gens, ginv):
                    z = pmul(pmul(si, y), s)
                    if z not in seen:
                        seen.add(z)
                        nxt.append(z)
            frontier = nxt
    return reps


def symmetric_group(n: int) -> tuple[str, list[Perm], list[Perm]]:
    els = list(permutations(range(n)))
    gens = [tuple([1, 0] + list(range(2, n))), tuple(list(range(1, n)) + [0])] if n > 1 else [(0,)]
    return f"S{n}", els, gens


def psl2(p: int) -> tuple[str, list[Perm], list[Perm]]:
    """PSL(2, p), p an odd prime, acting on the projective line {0, …, p−1, ∞ = p}."""
    def mobius(a, b, c, d):
        img = []
        for x in range(p + 1):
            if x == p:
                img.append(p if c == 0 else (a * pow(c, -1, p)) % p)
            else:
                num, den = (a * x + b) % p, (c * x + d) % p
                img.append(p if den == 0 else (num * pow(den, -1, p)) % p)
        return tuple(img)
    gens = [mobius(1, 1, 0, 1), mobius(0, p - 1, 1, 0)]
    return f"PSL(2,{p})", closure(gens), gens


_GROUPS: dict[str, tuple[list[Perm], list[Perm]]] = {}


def target_groups(gens: int) -> list[tuple[str, list[Perm], list[Perm]]]:
    if gens <= 2:
        names = [("S", n) for n in range(2, 8)] + [("PSL", p) for p in (5, 7, 11, 13)]
    elif gens == 3:
        names = [("S", n) for n in range(2, 6)] + [("PSL", p) for p in (5, 7)]
    else:
        names = [("S", n) for n in range(2, 5)]
    out = []
    for kind, m in names:
        key = f"{kind}{m}" if kind == "S" else f"PSL(2,{m})"
        if key not in _GROUPS:
            _, els, gs = symmetric_group(m) if kind == "S" else psl2(m)
            _GROUPS[key] = (els, gs)
        els, gs = _GROUPS[key]
        out.append((key, els, gs))
    return out


def word_perm(images: Sequence[Perm], w: Word, k: int) -> Perm:
    out = tuple(range(k))
    for x in w:
        out = pmul(out, images[x])
    return out


def homomorphisms(gens: int, rels: Sequence[Word], elements: list[Perm], gset: list[Perm],
                  max_nodes: int = 400_000):
    """Yield homomorphisms ⟨gens | rels⟩ → G (images of generators, then inverses interleaved),
    the first generator's image running over conjugacy-class representatives only."""
    if gens == 0:
        return
    k = len(elements[0])
    ident = tuple(range(k))
    reps = class_reps(elements, gset)
    inv = {p: pinv(p) for p in elements}
    by_max: dict[int, list[Word]] = defaultdict(list)
    for w in rels:
        if w:
            by_max[max(x >> 1 for x in w)].append(w)
    images: list = [None] * (2 * gens)
    nodes = [0]

    def go(g: int):
        if g == gens:
            yield list(images)
            return
        for p in (reps if g == 0 else elements):
            nodes[0] += 1
            if nodes[0] > max_nodes:
                return
            images[2 * g], images[2 * g + 1] = p, inv[p]
            if all(word_perm(images, w, k) == ident for w in by_max.get(g, ())):
                yield from go(g + 1)
    yield from go(0)


def orbit_action(images: Sequence[Perm], gens: int, start: int = 0) -> list[list[int]]:
    """The transitive action on the orbit of `start`: table[c][letter] (cosets of the stabiliser)."""
    pts = [start]
    index = {start: 0}
    for p in pts:
        for x in range(2 * gens):
            q = images[x][p]
            if q not in index:
                index[q] = len(pts)
                pts.append(q)
    return [[index[images[x][p]] for x in range(2 * gens)] for p in pts]


def reidemeister_schreier_h1(gens: int, rels: Sequence[Word], table: list[list[int]]
                             ) -> tuple[int, list[int]]:
    """Abelianisation (free rank, torsion) of the stabiliser H of coset 0 in the transitive
    action `table`: H₁ of the cover of the presentation complex (R4). Cellular: 1-cells
    (c, s) for cosets c and generators s; a spanning tree of the Schreier graph is collapsed;
    2-cells are the lifts of each relator at each coset."""
    n = len(table)
    # Spanning tree by BFS.
    tree: set[tuple[int, int]] = set()
    seen = {0}
    queue = [0]
    for c in queue:
        for s in range(gens):
            for x in (2 * s, 2 * s + 1):
                d = table[c][x]
                if d not in seen:
                    seen.add(d)
                    queue.append(d)
                    tree.add((c, s) if x % 2 == 0 else (d, s))
    cols = {}
    for c in range(n):
        for s in range(gens):
            if (c, s) not in tree:
                cols[(c, s)] = len(cols)
    rows = []
    for w in rels:
        for c in range(n):
            v = [0] * len(cols)
            d = c
            for x in w:
                s = x >> 1
                if x % 2 == 0:
                    e = (d, s)
                    d2 = table[d][x]
                    if e in cols:
                        v[cols[e]] += 1
                else:
                    d2 = table[d][x]
                    e = (d2, s)
                    if e in cols:
                        v[cols[e]] -= 1
                d = d2
            rows.append(v)
    return smith_invariants(rows, len(cols))


# ---------------------------------------------------------------- coset enumeration (R12)

try:  # the Rust kernel of `coset_enumerate` (the script also runs without the package)
    from topology_by_example._query import todd_coxeter as _NATIVE_COSETS
except ImportError:
    _NATIVE_COSETS = None


def coset_enumerate(gens: int, rels: Sequence[Word], subgens: Sequence[Word],
                    limit: int = 50000) -> list[list[int]] | None:
    """Coset table of H = ⟨subgens⟩ in ⟨gens | rels⟩ by HLT with coincidences (as
    `finite_t0_reduce.todd_coxeter`, with the subgroup generators scanned at coset 0 first), or
    None past `limit` cosets. The table is checked to be a permutation action in which every
    relator acts trivially and every subgroup generator fixes coset 0. A completed HLT
    enumeration is the action on the cosets of H itself, so [G : H] = len(table) (soundness of
    coset enumeration: every coincidence is a consequence of the relators and the subgroup
    generators; Todd–Coxeter 1936, Holt–Eick–O'Brien, Handbook of Computational Group Theory,
    ch. 5; not checked against the source).

    Computed by the Rust kernel (``_query.todd_coxeter``) where the extension is there: the
    procedure of :func:`coset_enumerate_reference` step for step, so the same table."""
    if _NATIVE_COSETS is not None:
        return _NATIVE_COSETS(gens, [list(w) for w in rels], limit, [list(w) for w in subgens])
    return coset_enumerate_reference(gens, rels, subgens, limit)


def coset_enumerate_reference(gens: int, rels: Sequence[Word], subgens: Sequence[Word],
                              limit: int = 50000) -> list[list[int]] | None:
    """:func:`coset_enumerate` in Python: the reference for the kernel."""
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

    class Full(Exception):
        pass

    def define(c: int, x: int) -> int:
        if len(table) >= limit:
            raise Full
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
        f, b = c, c
        i, j = 0, len(w) - 1
        while True:
            while i <= j and table[f][w[i]] >= 0:
                f = table[f][w[i]]
                i += 1
            if i > j:
                if f != b:
                    coincidence(f, b)
                return
            while j >= i and table[b][w[j] ^ 1] >= 0:
                b = table[b][w[j] ^ 1]
                j -= 1
            if j < i:
                coincidence(f, b)
                return
            if i == j:
                table[f][w[i]] = b
                table[b][w[i] ^ 1] = f
                return
            define(f, w[i])

    rels = [tuple(w) for w in rels if w]
    try:
        for w in subgens:
            if w:
                scan_and_fill(0, tuple(w))
        c = 0
        while c < len(table):
            for w in rels:
                if find(c) != c:
                    break
                scan_and_fill(c, w)
            if find(c) == c:
                for x in range(L):
                    if find(c) != c:
                        break
                    if table[c][x] < 0:
                        define(c, x)
            c += 1
    except Full:
        return None
    live = [c for c in range(len(table)) if find(c) == c]
    index = {c: i for i, c in enumerate(live)}
    out = [[index[find(table[c][x])] for x in range(L)] for c in live]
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
    for w in subgens:
        d = 0
        for x in w:
            d = out[d][x]
        if d != 0:
            return None
    return out


# ---------------------------------------------------------------- Whitehead (R13)

def cyclic_length(w: Word) -> int:
    return len(cyclic_reduce(w))


def apply_aut(images: dict[int, Word], w: Word) -> Word:
    """Apply the endomorphism of the free group with generator images `images[s]`."""
    out: list[int] = []
    for x in w:
        img = images[x >> 1] if x % 2 == 0 else inverse(images[x >> 1])
        out.extend(img)
    return free_reduce(out)


def whitehead_rank2() -> list[dict[int, Word]]:
    """The Whitehead automorphisms of F(a, b) of the second kind: for a letter z and the other
    generator y, y ↦ yz, y ↦ z⁻¹y, y ↦ z⁻¹yz (z fixed)."""
    autos = []
    for zg in (0, 1):
        y = 1 - zg
        for z in (2 * zg, 2 * zg + 1):
            for img in (((2 * y), z), (z ^ 1, 2 * y), (z ^ 1, 2 * y, z)):
                autos.append({zg: (2 * zg,), y: tuple(img)})
    return autos


def whitehead_minimise(w: Word) -> Word:
    """A cyclic word of minimal length in the Aut(F₂)-orbit of w (Whitehead's peak reduction:
    a cyclic word that is not of minimal length is shortened by some Whitehead automorphism;
    Lyndon–Schupp I.4, not checked against the source)."""
    w = cyclic_reduce(w)
    autos = whitehead_rank2()
    improved = True
    while improved:
        improved = False
        for f in autos:
            v = cyclic_reduce(apply_aut(f, w))
            if len(v) < len(w):
                w, improved = v, True
                break
    return w


def two_generator_one_relator_abelian(r: Word) -> tuple[bool, str] | None:
    """R13. For G = ⟨a, b | r⟩ with r cyclically reduced, nonempty and not a proper power:
    G is abelian iff r is Aut(F₂)-equivalent to a generator (G ≅ ℤ) or to [a, b] (G ≅ ℤ²).

    Proof: an abelian G is its abelianisation, ℤ or ℤ² here (rank ≥ 1 with two generators and
    one relator; torsion-free by Karrass–Magnus–Solitar). Every generating pair of ℤ or ℤ² is
    Nielsen equivalent to a standard one ((1, 0); a basis), so the isomorphism lifts to an
    automorphism φ of F₂ with N(r) = N(φ(b)) or N(φ([a, b])); by Magnus' theorem (equal normal
    closures of single relators: r conjugate to s^{±1}; Lyndon–Schupp II.5.8, not checked
    against the source) r is conjugate to φ(b)^{±1} or φ([a, b])^{±1}. Whitehead minimisation
    reaches length 1 for a primitive word and length 4 for an image of [a, b]; conversely
    minimal length 1 gives ℤ, and minimal length 4 with zero exponent sums is a commutator
    [x^±, y^±] up to cyclic permutation, giving ℤ²."""
    if not r or proper_power(r) is not None or max(x >> 1 for x in r) > 1:
        return None
    m = whitehead_minimise(r)
    if len(m) == 1:
        return True, "R13 relator is primitive (Whitehead): G ≅ ℤ"
    if len(m) == 4 and exponent_vector(m, 2) == [0, 0]:
        return True, "R13 relator is a basis commutator (Whitehead): G ≅ ℤ²"
    if len(m) == 2 or (len(m) == 4 and len({x >> 1 for x in m}) < 2):
        return None
    return False, f"R13 relator not Aut(F₂)-equivalent to a generator or [a, b] " \
                  f"(Whitehead-minimal length {len(m)}; Magnus, Nielsen)"


def cyclic_subgroup_rules(out, gens: int, rels: list[Word], label: str, limit: int = 100000,
                          seconds: float = 20.0) -> dict:
    """R12. Enumerate the cosets of H = ⟨g⟩ for each generator g. A complete table of index N:

    * N = 1: G = ⟨g⟩ is cyclic, so abelian and isomorphic to its abelianisation;
    * the coset action is a homomorphism to S_N: generators not commuting in it give a
      nonabelian G (and nontrivial);
    * H is cyclic and is the stabiliser of coset 0, so its abelianisation (Reidemeister–Schreier,
      R4) is H itself: ℤ/m (m ≥ 1) gives G finite of order N·m; ℤ gives G infinite and
      virtually ℤ, and then G is torsion-free only if G ≅ ℤ (a torsion-free virtually infinite
      cyclic group is infinite cyclic; Stallings 1968, not checked against the source), so an
      abelianisation other than ℤ gives torsion."""
    info = {}
    vectors = [exponent_vector(w, gens) for w in rels]
    rank, torsion = smith_invariants(vectors, gens)
    for g in range(gens):
        try:
            with red.time_limit(seconds):
                table = coset_enumerate(gens, rels, [(2 * g,)], limit=limit)
        except red.Timeout:
            table = None
        if table is None:
            continue
        n = len(table)
        info[f"index<{g}>"] = n
        why = f"R12 [G : ⟨generator {g}⟩] = {n} ({label})"
        if n == 1:
            out.set(AB, True, why + ": G cyclic")
            out.set(SC, rank == 0 and not torsion, why + ": G ≅ abelianisation")
            out.set(FIN, rank == 0, why + ": G ≅ abelianisation")
            out.set(TF, not torsion, why + ": G ≅ abelianisation")
            return info
        nonab = any(table[table[c][2 * a]][2 * b] != table[table[c][2 * b]][2 * a]
                    for c in range(n) for a in range(gens) for b in range(a + 1, gens))
        if nonab:
            out.set(AB, False, why + ": the coset action is nonabelian")
            out.set(SC, False, why + ": the coset action is nonabelian")
        r2, t2 = reidemeister_schreier_h1(gens, rels, table)
        if r2 == 0:
            m = 1
            for t in t2:
                m *= t
            order = n * m
            out.set(FIN, True, why + f", ⟨g⟩ ≅ ℤ/{m}: |G| = {order}")
            out.set(SC, order == 1, why + f": |G| = {order}")
            if order > 1:
                out.set(TF, False, why + f": finite nontrivial, |G| = {order}")
                out.set(ASPH, False, f"R11 finite nontrivial π₁ (|G| = {order})")
            info["order"] = order
        else:
            out.set(FIN, False, why + ", ⟨g⟩ ≅ ℤ: G infinite")
            out.set(SC, False, why + ", ⟨g⟩ ≅ ℤ: G infinite")
            if not (rank == 1 and not torsion):
                out.set(TF, False, why + ", ⟨g⟩ ≅ ℤ: G virtually ℤ but not ℤ, so has torsion")
                out.set(ASPH, False, "R11 torsion in π₁")
            else:
                pass
        return info
    return info


# ---------------------------------------------------------------- weight test (R9)

def star_graph(rels: Sequence[Word]) -> list[tuple[int, int, int, int]]:
    """Edges of the star graph (the link of the vertex of the presentation complex): one per
    corner of each relator. Vertex 2s is the outgoing end of the edge of generator s, 2s + 1
    its incoming end. Entering the vertex along letter x arrives at end x ^ 1; leaving along
    letter y departs from end y. The corner between x = r[i] and y = r[i+1] (cyclically) joins
    x ^ 1 to y. Returns (relator, position, u, v)."""
    out = []
    for j, r in enumerate(rels):
        L = len(r)
        for i in range(L):
            x, y = r[i], r[(i + 1) % L]
            out.append((j, i, x ^ 1, y))
    return out


try:
    from topology_by_example._query import lp_feasible as _native_lp_feasible
except ImportError:
    _native_lp_feasible = None


def lp_feasible(A_le: list[list[Fraction]], b_le: list[Fraction], A_ge: list[list[Fraction]],
                b_ge: list[Fraction], m: int) -> list[Fraction] | None:
    """An exact point x ≥ 0 with A_le x ≤ b_le (b_le ≥ 0) and A_ge x ≥ b_ge (b_ge ≥ 0), by the
    two-phase simplex method over the rationals with Bland's rule; None if infeasible."""
    if _native_lp_feasible is not None:
        try:
            def _to_pair(v) -> tuple[int, int]:
                if isinstance(v, Fraction):
                    return (v.numerator, v.denominator)
                if isinstance(v, int):
                    return (v, 1)
                f = Fraction(v)
                return (f.numerator, f.denominator)

            res = _native_lp_feasible(
                [[_to_pair(v) for v in row] for row in A_le],
                [_to_pair(v) for v in b_le],
                [[_to_pair(v) for v in row] for row in A_ge],
                [_to_pair(v) for v in b_ge],
                m,
            )
        except OverflowError:
            res = "overflow"
        if res != "overflow":
            return None if res is None else [Fraction(n, d) for n, d in res]
    rows = []      # each row: coefficients over all columns, rhs
    nle, nge = len(A_le), len(A_ge)
    # columns: x (m), slack for ≤ (nle), surplus for ≥ (nge), artificial for ≥ (nge)
    ncol = m + nle + 2 * nge
    basis = []
    for i, (row, bi) in enumerate(zip(A_le, b_le)):
        r = [Fraction(0)] * ncol
        for j, v in enumerate(row):
            r[j] = Fraction(v)
        r[m + i] = Fraction(1)
        rows.append([r, Fraction(bi)])
        basis.append(m + i)
    for i, (row, bi) in enumerate(zip(A_ge, b_ge)):
        r = [Fraction(0)] * ncol
        for j, v in enumerate(row):
            r[j] = Fraction(v)
        r[m + nle + i] = Fraction(-1)
        r[m + nle + nge + i] = Fraction(1)
        rows.append([r, Fraction(bi)])
        basis.append(m + nle + nge + i)
    art = set(range(m + nle + nge, ncol))
    # Phase 1: minimise the sum of artificials, i.e. maximise −Σ art.
    cost = [Fraction(-1) if j in art else Fraction(0) for j in range(ncol)]
    # reduced costs: c_j − c_B B⁻¹ A_j (tableau form: rows already B⁻¹A), kept through the pivots
    # as one more row of the tableau (the same numbers as computing them afresh for each basis)
    red_cost = list(cost)
    for (r, _), bj in zip(rows, basis):
        cb = cost[bj]
        if cb:
            for j in range(ncol):
                if r[j]:
                    red_cost[j] -= cb * r[j]
    for _ in range(10000):
        enter = next((j for j in range(ncol) if red_cost[j] > 0 and j not in basis), None)
        if enter is None:
            break
        ratios = [(rhs / r[enter], bj, i) for i, ((r, rhs), bj) in enumerate(zip(rows, basis))
                  if r[enter] > 0]
        if not ratios:
            return None          # unbounded: cannot happen in phase 1
        best = min(ratios)[0]
        i = min((bj, i) for q, bj, i in ratios if q == best)[1]
        r, rhs = rows[i]
        piv = r[enter]
        # (the tableau is mostly zeros, and exact arithmetic on them is the cost: only the
        # columns where the pivot row is not zero change)
        if piv != 1:
            r = [v / piv if v else v for v in r]
            rhs = rhs / piv
            rows[i] = [r, rhs]
        support = [(j, c) for j, c in enumerate(r) if c]
        for k in range(len(rows)):
            if k != i and rows[k][0][enter]:
                f = rows[k][0][enter]
                new = list(rows[k][0])
                for j, c in support:
                    new[j] -= f * c
                rows[k] = [new, rows[k][1] - f * rhs if rhs else rows[k][1]]
        f = red_cost[enter]
        for j, c in support:
            red_cost[j] -= f * c
        basis[i] = enter
    if any(bj in art and rhs != 0 for (_, rhs), bj in zip(rows, basis)):
        return None
    x = [Fraction(0)] * m
    for (_, rhs), bj in zip(rows, basis):
        if bj < m:
            x[bj] = rhs
    return x


def weight_test(gens: int, rels: Sequence[Word], max_rounds: int = 200) -> dict | None:
    """Gersten's weight test (R9). Returns the weights (Fractions, one per corner) or None.

    Hypotheses checked: at least one relator, cyclically reduced, nonempty, not proper powers,
    no two equal up to cyclic permutation and inversion. The weights are found by an exact LP
    with cycle cuts; the final weights are checked exactly (relator sums, non-negativity, and a
    least-weight reduced cycle of weight ≥ 2)."""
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
    edges = star_graph(rels)
    m = len(edges)
    A_le = [[Fraction(1) if edges[e][0] == j else Fraction(0) for e in range(m)]
            for j in range(len(rels))]
    b_le = [Fraction(len(r) - 2) for r in rels]
    if any(x < 0 for x in b_le):
        return None
    cuts: list[list[Fraction]] = []
    for _ in range(max_rounds):
        w = lp_feasible(A_le, b_le, cuts, [Fraction(2)] * len(cuts), m)
        if w is None:
            return None
        assert all(x >= 0 for x in w)
        assert all(sum(w[e] for e in range(m) if edges[e][0] == j) <= len(r) - 2
                   for j, r in enumerate(rels))
        cyc = min_weight_reduced_cycle(edges, w, 2 * gens)
        if cyc is None or cyc[0] >= 2:
            return {"weights": w, "edges": edges}
        row = [Fraction(0)] * m
        for e in cyc[1]:
            row[e] += 1
        cuts.append(row)
    return None


def min_weight_reduced_cycle(edges, w, nv: int):
    """A least-weight closed walk in the star graph that does not immediately traverse an edge
    back (a reduced cycle), as (weight, list of edge ids), or None if the graph has no cycle.
    Computed exactly over Fractions by Dijkstra on the directed line graph (states = directed
    edges), weights being non-negative."""
    import heapq
    darts = []          # (edge id, from, to)
    for e, (_, _, u, v) in enumerate(edges):
        darts.append((e, u, v))
        darts.append((e, v, u))
    out_of = defaultdict(list)
    for d, (e, u, v) in enumerate(darts):
        out_of[u].append(d)
    best = None
    for e, (_, _, u, v) in enumerate(edges):
        if u == v and (best is None or w[e] < best[0]):
            best = (w[e], [e])          # a loop is a cycle of length one
    for s in range(len(darts)):
        e0, u0, v0 = darts[s]
        dist = {s: w[e0]}
        prev = {s: None}
        heap = [(w[e0], s)]
        found = None
        while heap:
            dd, d = heapq.heappop(heap)
            if dd > dist.get(d, dd) or (best is not None and dd >= best[0]):
                continue
            e, u, v = darts[d]
            for d2 in out_of[v]:
                e2, _, v2 = darts[d2]
                if e2 == e:
                    continue        # no backtracking
                if d2 == s:
                    if found is None or dd < found[0]:
                        found = (dd, d)
                    continue
                nd = dd + w[e2]
                if nd < dist.get(d2, nd + 1):
                    dist[d2] = nd
                    prev[d2] = d
                    heapq.heappush(heap, (nd, d2))
        if found is not None and (best is None or found[0] < best[0]):
            path = []
            d = found[1]
            while d is not None:
                path.append(darts[d][0])
                d = prev[d]
            best = (found[0], path)
    return best


# ---------------------------------------------------------------- the rules

class Out:
    def __init__(self, known: dict | None = None) -> None:
        self.known = dict(known or {})
        self.facts: dict[str, tuple[bool, str]] = {}
        self.contradictions: list[tuple[str, bool, str]] = []

    def get(self, c):
        if c in self.facts:
            return self.facts[c][0]
        return self.known.get(c)

    def set(self, c, v, why) -> None:
        have = self.get(c)
        if have is not None and have != bool(v):
            self.contradictions.append((c, bool(v), why))
        if c not in self.facts and c not in self.known:
            self.facts[c] = (bool(v), why)


def recipe_presentation(profile: dict) -> tuple[int, list[Word], str] | None:
    """R1: (gens, relators, how) when the recipe rebuilds the space; None otherwise."""
    o = profile.get("origin") or {}
    if o.get("generator") != "presentation" or "params" not in o:
        return None
    gens = o["params"]["gens"]
    rels = [letters_to_word(r) for r in o["params"]["relators"]]
    digest = profile.get("digest")
    if digest is None:
        return None
    import finite_poset_constructions as fc
    raw = fc.presentation_complex(gens, o["params"]["relators"])
    canon = red.canonical(raw)
    up = red.upper_sets(raw)
    beat = red.beat_core_mask((1 << len(raw)) - 1, raw, up, linear=True)
    weak = red.weak_core_mask(beat, raw, up, linear=True)
    cands = {"raw": canon.digest,
             "beat-core": red.canonical(red.restrict(raw, beat)).digest,
             "weak-core": red.canonical(red.restrict(raw, weak)).digest}
    for how, d in cands.items():
        if d == digest:
            return gens, rels, how
    return None


def group_rules(out: Out, gens: int, rels: list[Word], label: str, *, tc_limit: int = 200000,
                seconds: float = 20.0, deep: bool = True, max_homs: int = 300) -> dict:
    """R2–R6 on ⟨gens | rels⟩, a presentation of π₁. Returns diagnostic data."""
    info: dict = {}
    vectors = [exponent_vector(w, gens) for w in rels]
    rank, torsion = smith_invariants(vectors, gens)
    info["abelianisation"] = (rank, torsion)
    perfect = rank == 0 and not torsion
    if rank > 0:
        out.set(SC, False, f"R2 abelianisation ({label}) has free rank {rank}")
        out.set(FIN, False, f"R2 abelianisation ({label}) maps onto ℤ")
    elif torsion:
        out.set(SC, False, f"R2 abelianisation ({label}) ℤ/{torsion}")
    info.update(cyclic_subgroup_rules(out, gens, rels, label, seconds=seconds))
    if all(out.get(c) is not None for c in (SC, AB, FIN, TF)):
        return info
    # R5: coset enumeration.
    try:
        with red.time_limit(seconds):
            table = red.todd_coxeter(gens, rels, limit=tc_limit)
    except red.Timeout:
        table = None
    if table is not None:
        n = len(table)
        info["order"] = n
        out.set(FIN, True, f"R5 coset enumeration ({label}): order {n}")
        out.set(SC, n == 1, f"R5 coset enumeration ({label}): order {n}")
        ab = all(table[table[c][2 * a]][2 * b] == table[table[c][2 * b]][2 * a]
                 for c in range(n) for a in range(gens) for b in range(a + 1, gens))
        out.set(AB, ab, f"R5 coset enumeration ({label}): order {n}")
        out.set(TF, n == 1, f"R5 coset enumeration ({label}): order {n}")
        if n > 1:
            out.set(ASPH, False, f"R11 finite nontrivial π₁ of order {n}")
        return info
    # R3/R4: finite quotients and their point stabilisers.
    quotients = []
    if deep:
        for name, els, gs in target_groups(gens):
            for count, images in enumerate(homomorphisms(gens, rels, els, gs)):
                if count >= max_homs:
                    break
                k = len(els[0])
                ims = [images[2 * g] for g in range(gens)]
                if all(p == tuple(range(k)) for p in ims):
                    continue
                nonab = any(pmul(ims[a], ims[b]) != pmul(ims[b], ims[a])
                            for a in range(gens) for b in range(a + 1, gens))
                quotients.append(name)
                out.set(SC, False, f"R3 nontrivial homomorphism ({label}) to {name}")
                if nonab:
                    out.set(AB, False, f"R3 nonabelian image ({label}) in {name}")
                if out.get(FIN) is None:
                    for start in range(k):
                        table = orbit_action(images, gens, start)
                        if len(table) < 2:
                            continue
                        r2, t2 = reidemeister_schreier_h1(gens, rels, table)
                        if r2 > 0:
                            out.set(FIN, False, f"R4 index-{len(table)} subgroup ({label}, "
                                                f"stabiliser in {name}) has abelianisation of "
                                                f"free rank {r2}")
                            info["rs"] = (name, len(table), r2, t2)
                            break
                if out.get(AB) is False and out.get(FIN) is False:
                    break
            if out.get(AB) is False and out.get(FIN) is False:
                break
    info["quotients"] = sorted(set(quotients))
    if perfect and out.get(SC) is False:
        out.set(AB, False, f"R6 nontrivial perfect group ({label})")
    if out.get(FIN) is False and out.get(SC) is None:
        out.set(SC, False, "infinite")
    return info


def aspherical_complex_rules(out: Out, gens: int, rels: list[Word], why: str, asph_space: bool
                             ) -> None:
    """R10, given that the presentation complex of ⟨gens | rels⟩ is aspherical (and that it is
    a presentation of π₁); `asph_space` when the space itself is ≃ that complex."""
    trivial = out.get(SC)
    for c, v, w2 in red.sc_group_facts(gens, rels, trivial):
        out.set(c, v, f"R10 {why} ({w2})")
    if asph_space:
        out.set(ASPH, True, f"{why}; the space is weakly equivalent to it (R1)")
    rank, torsion = smith_invariants([exponent_vector(w, gens) for w in rels], gens)
    if out.get(SC) is False and rank == 0 and not torsion:
        out.set(AB, False, "R6 nontrivial perfect group")
    if out.get(SC) is False:
        out.set(FIN, False, f"R10 {why} (torsion-free and nontrivial)")


def one_relator_rules(out: Out, gens: int, r: Word, label: str, complex_is_space: bool) -> None:
    """R7 for ⟨gens | r⟩, r cyclically reduced and nonempty."""
    power = proper_power(r)
    if power is None:
        out.set(TF, True, f"R7 one relator, not a proper power ({label}; Karrass–Magnus–Solitar)")
        if complex_is_space:
            out.set(ASPH, True, f"R7 one relator, not a proper power ({label}; Lyndon identity "
                                "theorem), space ≃ presentation complex (R1)")
    else:
        out.set(TF, False, f"R7 relator is a proper power u^{power[1]} ({label}; "
                           f"Karrass–Magnus–Solitar: u has order {power[1]})")
        out.set(ASPH, False, "R11 torsion in π₁")
    if gens == 2:
        got = two_generator_one_relator_abelian(r)
        if got is not None:
            out.set(AB, got[0], f"{got[1]} ({label})")
            if got[0] is False:
                out.set(SC, False, f"{got[1]} ({label})")
    occurring = {x >> 1 for x in r}
    if gens >= 3 or (gens == 2 and len(occurring) < 2):
        if len(occurring) < gens:
            # G = ⟨occurring | r⟩ * F(gens − |occurring|).
            other_nontrivial = len(occurring) >= 2 or (len(occurring) == 1 and len(r) != 1)
            if (gens - len(occurring)) >= 2 or other_nontrivial:
                out.set(AB, False, f"R7 free product with ℤ ({label})")
                out.set(SC, False, f"R7 free product with ℤ ({label})")
                out.set(FIN, False, f"R7 free product with ℤ ({label})")
        elif gens >= 3:
            out.set(AB, False, f"R7 Freiheitssatz: {gens - 1} generators span a free group ({label})")
            out.set(SC, False, f"R7 Freiheitssatz ({label})")
            out.set(FIN, False, f"R7 Freiheitssatz ({label})")


def settle(profile: dict, *, deep: bool = True, tc_limit: int = 200000, seconds: float = 20.0
           ) -> dict[str, tuple[bool, str]]:
    """All rules; returns the coordinates newly proved (see the module docstring)."""
    out = Out(profile.get("known"))
    diag: dict = {}
    rec = recipe_presentation(profile) if profile.get("origin") else None
    pres = []
    if rec is not None:
        gens, raw_rels, how = rec
        rels, removed = normalise(gens, raw_rels)
        diag["recipe-presentation"] = (gens, rels, removed, how)
        if removed:
            out.set(ASPH, False, f"R1 recipe relator trivial or repeated: an S² summand ({how})")
        pres.append(("recipe", gens, rels, removed == 0))
    if profile.get("tietze") is not None:
        g2, r2 = profile["tietze"]
        # The Tietze presentation complex is ≃ the space only on the 2-skeleton route: weak core
        # of height ≤ 2 and no relator dropped (the reducer's Lyndon rule).
        pres.append(("tietze", g2, [tuple(w) for w in r2], bool(profile.get("tietze_is_space"))))
    for label, gens, rels, is_space in pres:
        obstruction = profile.get("tietze_obstruction") if label == "tietze" else None
        model = None
        if len(rels) == 1:
            one_relator_rules(out, gens, rels[0], label, is_space)
        elif not rels:
            out.set(TF, True, f"free group ({label})")
            out.set(SC, gens == 0, f"free group of rank {gens} ({label})")
            out.set(AB, gens <= 1, f"free group of rank {gens} ({label})")
            out.set(FIN, gens == 0, f"free group of rank {gens} ({label})")
            if is_space:
                out.set(ASPH, True, f"R1 presentation complex is a graph ({label})")
        if len(rels) == 1 and proper_power(rels[0]) is None:
            model = f"R7 Lyndon ({label})"
        else:
            sc = red.small_cancellation(gens, rels) if rels else None
            if sc is not None:
                model = (f"R8 small cancellation {sc} ({label}; "
                         "Huebschmann 1979, not checked against the source)")
            elif rels and (is_space or obstruction):
                wt = weight_test(gens, rels)
                if wt is not None:
                    model = f"R9 Gersten weight test ({label}; Gersten 1987, not checked against the source)"
                    diag["weight-test"] = True
        if model is not None:
            aspherical_complex_rules(out, gens, rels, model, is_space)
            if obstruction:
                out.set(ASPH, False, f"2-dimensional K(π₁,1) ({model}): {obstruction}")
    for label, gens, rels, is_space in pres:
        if all(out.get(c) is not None for c in COORDS):
            break
        diag[label] = group_rules(out, gens, rels, label, tc_limit=tc_limit, seconds=seconds,
                                  deep=deep)
    if out.get(SC) is True and out.get("acyclic") is not None:
        out.set(ASPH, out.get("acyclic"), "simply connected: aspherical iff acyclic (Hurewicz, "
                                          "Whitehead)")
    if out.get(TF) is False:
        out.set(ASPH, False, "R11 torsion in π₁ (Hatcher Prop. 2.45)")
    if out.get(FIN) is True and out.get(SC) is False:
        out.set(TF, False, "R11 finite nontrivial")
        out.set(ASPH, False, "R11 finite nontrivial π₁ (Hatcher Prop. 2.45)")
    diag["contradictions"] = out.contradictions
    settle.last_diag = diag
    return out.facts


settle.last_diag = {}


# ---------------------------------------------------------------- driver over the pending pools

STUDY = Path("work/finite-poset-study")


def tietze_of(down) -> tuple[int, list[Word], bool, int] | None:
    """The Tietze-simplified edge-path presentation of the weak core (as the reducer's
    `profile_pi1`, shortest over a few spanning-tree roots): (gens, rels, is_space, height)."""
    import finite_t0_pi1_certificates as pc
    up = red.upper_sets(down)
    beat = red.beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
    weak = red.weak_core_mask(beat, down, up, linear=True)
    core = red.canonical(red.restrict(down, weak)).down
    h = red.height(core)
    if h <= 1:
        return None
    n = len(core)
    best = None
    for root in sorted({0, n - 1, n // 2, n // 3}):
        pres = pc.edge_pres(core, pc.bfs_tree(core, root))
        tz = red.tietze_simplify(pres.gens, pres.rels)
        key = (tz.dropped, tz.gens, sum(map(len, tz.rels)))
        if best is None or key < best[0]:
            best = (key, tz)
    tz = best[1]
    return tz.gens, list(tz.rels), h <= 2 and tz.dropped == 0, h


def best_sizes() -> tuple[dict[str, int], dict[str, int]]:
    """(reducer best, best over the reducer and the sampler's improvements) per row."""
    data = json.loads((STUDY / "reduced-witnesses.json").read_text())
    red_best = {w["row"]: int(w["n"]) for w in data["witnesses"]}
    best = dict(red_best)
    for name in ("RAND-hits.json", "RAND-resolved.json"):
        path = STUDY / name
        if path.exists():
            for row, es in json.loads(path.read_text()).get("improvements", {}).items():
                for e in es:
                    best[row] = min(best.get(row, 10 ** 9), int(e["n"]))
    return red_best, best


def run_pending(out_path: Path) -> dict:
    from finite_poset_search import PROPERTIES
    allowed = red.load_allowed()
    pending = json.loads((STUDY / "RAND-pending.json").read_text())["rows"]
    resolved = json.loads((STUDY / "RAND-resolved.json").read_text())["still_pending"]
    red_best, best = best_sizes()
    entries: dict[str, dict] = {}
    rows_of: dict[str, set] = defaultdict(set)
    for row, es in pending.items():
        for e in es:
            if e["digest"] in red.DEFERRED_DIGESTS:
                continue
            entries.setdefault(e["digest"], e)
            rows_of[e["digest"]].add(row)
    for dg, v in resolved.items():
        if dg not in red.DEFERRED_DIGESTS:
            rows_of[dg].update(v.get("rows", []))
    results = []
    for dg in sorted(rows_of, key=lambda d: (entries.get(d) or resolved[d])["n"]):
        e = entries.get(dg)
        if e is None:
            v = resolved[dg]
            results.append({"digest": dg, "n": v["n"], "rows": sorted(rows_of[dg]),
                            "unknown_before": v["unknown"], "settled": {},
                            "outcome": "no data: only the digest is recorded (no covers or recipe)"})
            continue
        est = e["established"] if isinstance(e["established"], dict) else ast.literal_eval(e["established"])
        known = {c: v[0] for c, v in est.items()}
        covers = e["covers"] if isinstance(e["covers"], list) else json.loads(e["covers"])
        down = red.from_covers(e["n"], covers)
        prof = {"digest": dg, "origin": e.get("origin"), "known": known}
        t0 = time.time()
        tz = tietze_of(down)
        if tz is not None:
            prof["tietze"] = (tz[0], tz[1])
            prof["tietze_is_space"] = tz[2]
        facts = settle(prof)
        merged = dict(known)
        merged.update({c: v for c, (v, _) in facts.items()})
        unknown = [p for p in PROPERTIES if p not in merged]
        known_mask = sum(1 << i for i, p in enumerate(PROPERTIES) if p in merged)
        vals = sum(1 << i for i, p in enumerate(PROPERTIES) if merged.get(p))
        consistent = [red.row_string(r) for r in allowed if not (r ^ vals) & known_mask]
        rec = {"digest": dg, "n": e["n"], "rows": sorted(rows_of[dg]),
               "origin": e.get("origin"), "unknown_before": e["unknown"],
               "settled": {c: [v, why] for c, (v, why) in facts.items() if c in e["unknown"]},
               "unknown_after": unknown, "consistent_allowed_rows": consistent,
               "recipe_check": settle.last_diag["recipe-presentation"][3]
               if "recipe-presentation" in settle.last_diag else None,
               "contradictions": settle.last_diag.get("contradictions", []),
               "seconds": round(time.time() - t0, 2)}
        if not unknown:
            row = red.row_string(vals)
            rec["realises"] = row
            rec["reducer_best_n"] = red_best.get(row)
            rec["best_n_incl_sampling"] = best.get(row)
            rec["beats_best"] = best.get(row) is not None and e["n"] < best[row]
            rec["outcome"] = ("realises its row" if row in rows_of[dg] else
                              "realises a different row") + \
                (f" ({e['n']} vs reducer best {red_best.get(row)}, "
                 f"best incl. sampling {best.get(row)})")
        else:
            rec["outcome"] = "still unknown: " + ", ".join(unknown)
            rec["row_ruled_out"] = sorted(r for r in rows_of[dg] if r not in consistent)
        rec["best_of_rows"] = {r: [red_best.get(r), best.get(r)] for r in sorted(rows_of[dg])}
        results.append(rec)
        print(e["n"], rec["outcome"], rec["seconds"], flush=True)
    data = {"note": "Outcomes of tools/finite_t0_rules_groups.py over RAND-pending.json and "
                    "RAND-resolved.json still_pending (read-only inputs). best sizes are "
                    "[reduced-witnesses.json, min with RAND-hits/RAND-resolved improvements] at "
                    "run time.",
            "results": results}
    tmp = out_path.with_suffix(".tmp")
    tmp.write_text(json.dumps(data, indent=1, ensure_ascii=False))
    tmp.replace(out_path)
    return data


def main() -> None:
    import argparse
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("command", choices=["run-pending"])
    ap.add_argument("--out", default=str(STUDY / "PEND-groups-results.json"))
    args = ap.parse_args()
    run_pending(Path(args.out))


if __name__ == "__main__":
    main()
