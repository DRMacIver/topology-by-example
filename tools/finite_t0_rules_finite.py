"""Rules settling π₁ finiteness, torsion, commutativity and asphericity of finite T₀ spaces.

Written for the pending candidates of the random sampler (`finite_t0_random.py`): spaces
whose π₁ coordinates (or asphericity) the reducer's automated group analysis could not decide.
The entry point is `settle(data)`, which returns `{coordinate: (value, reason)}` and sets a
coordinate only when the stated argument proves it. Nothing here is certified in Lean.

`data` is a dict with
* `order`: the poset as a tuple of down-set bitmasks (the reducer's `Order`), or `n` + `covers`;
* `presentation` (optional): `(gens, rels)`, a presentation of π₁ of the space, in the
  reducer's word convention (letter 2s is generator s, 2s + 1 its inverse);
* `origin` (optional): the sampler's recipe (`generator`, `candidate`, `params`).

Groups are handled through presentations. Every presentation used is one of
* an edge-path presentation of the weak core (`finite_t0_pi1_certificates.edge_pres`, Tietze
  simplified by `finite_t0_reduce.tietze_simplify`): it presents π₁ of the space whatever the
  spanning tree; or
* the recipe presentation of a `presentation` sample, used only after the recipe is rebuilt
  and its beat core (weak core, or the raw poset) is checked to be the stored poset up to
  isomorphism (`recipe_presentation`). Then the space is weakly equivalent to the presentation
  complex P of the recipe: the order complex of `presentation_complex` is homotopy equivalent
  to P (McCord; Barmak's non-Hausdorff mapping cylinder; see that function's docstring), beat
  points are strong deformation retracts (Stong) and weak points weak equivalences (Barmak–
  Minian). Free and cyclic reduction of a relator, and Tietze eliminations, change P only up to
  homotopy equivalence (homotopic attaching maps; eliminating a generator with its relator).

The rules (hypotheses in each function's docstring):

* `rule_coset_enumeration`: a completed coset table of the trivial subgroup (Todd–Coxeter
  with a larger cap than the reducer's) gives |G|.
* `rule_cover_homology`: a transitive permutation representation of G of degree k gives a
  subgroup H of index k; H₁(H; ℚ) is computed exactly from the k-sheeted cover of the
  presentation complex. Rank > 0 proves G infinite. A non-commuting pair of generator images
  proves G nonabelian.
* `rule_torsion_witness`: a word w with wⁿ = 1 derived in G (a Knuth–Bendix rewriting of wⁿ
  to the empty word; every rule is a consequence of the relators, completed or not) and w ≠ 1
  shown by a nonzero image in H₁(G) or by a permutation representation.
* `rule_one_relator`: per free factor (generators linked by relators) of a recipe
  presentation after Tietze simplification, a single relator r: torsion-free iff r is not a
  proper power, and if r = uᵏ (k ≥ 2 maximal) then u has order exactly k (Karrass–Magnus–
  Solitar 1960; not checked against the source); the presentation complex of a one-relator
  presentation with r not a proper power is aspherical (Lyndon 1950, Cockcroft 1954; see
  Dyer–Vasquez 1973; not checked against the sources).
* `rule_weight_test`: Gersten's weight test on a recipe presentation (Gersten 1987, "Reducible
  diagrams and equations over groups"; not checked against the source), applied with the
  weights found by a small exact search: the presentation complex is then diagrammatically
  reducible and, with no relator a proper power and no two relators equal up to cyclic
  permutation and inversion, aspherical (Gersten; Chiswell–Collins–Huebschmann 1981; not
  checked against the sources).
* Consequences (`consequences`): an aspherical finite space has torsion-free π₁ (its order
  complex is a finite-dimensional K(G, 1); Hatcher Prop. 2.45); a nontrivial torsion-free group
  is infinite; a simply connected space is aspherical iff it is acyclic (Hurewicz and
  Whitehead); a finite nontrivial group has torsion; P ∨ S² is never aspherical (H₂ of its
  universal cover contains a copy of ℤ[G]).

This module was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
"""

from __future__ import annotations

from collections import defaultdict
from collections.abc import Callable, Sequence
from fractions import Fraction
from itertools import permutations, product
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import upper_sets  # noqa: E402

Word = tuple[int, ...]
Pres = tuple[int, list[Word]]
Result = dict[str, tuple[bool, str]]

SC = "simply-connected"
AB = "abelian-fundamental-group"
FIN = "finite-fundamental-group"
TF = "torsion-free-fundamental-group"
ASPH = "aspherical"


# ---------------------------------------------------------------- presentations

def letters_to_word(relator: Sequence[int]) -> Word:
    """Sampler letters ±(i + 1) to reducer letters (2i, 2i + 1), cyclically reduced."""
    return R.cyclic_reduce(tuple(2 * (abs(x) - 1) + (x < 0) for x in relator))


def order_of(data: dict) -> R.Order:
    if "order" in data:
        return tuple(data["order"])
    return R.from_covers(data["n"], data["covers"])


def recipe_presentation(data: dict) -> Pres | None:
    """The recipe presentation of a verified `presentation` sample, or None.

    Verified means: the sampler's generator is `presentation`, and rebuilding
    `presentation_complex(gens, relators)` and taking its beat core (`beat-core`), weak core
    (`weak-core`) or nothing (`raw`) gives a poset canonically equal to the stored one."""
    origin = data.get("origin") or {}
    if origin.get("generator") != "presentation":
        return None
    import finite_poset_constructions as fc
    params = origin["params"]
    P = fc.presentation_complex(params["gens"], params["relators"])
    up = upper_sets(P)
    whole = (1 << len(P)) - 1
    kind = origin.get("candidate")
    if kind == "raw":
        mask = whole
    else:
        mask = R.beat_core_mask(whole, P, up, linear=True)
        if kind == "weak-core":
            mask = R.weak_core_mask(mask, P, up, linear=True)
        elif kind != "beat-core":
            return None
    if R.canonical(R.restrict(P, mask)).key != R.canonical(order_of(data)).key:
        return None
    return params["gens"], [letters_to_word(r) for r in params["relators"]]


def weak_core(order: R.Order) -> R.Order:
    up = upper_sets(order)
    beat = R.beat_core_mask((1 << len(order)) - 1, order, up, linear=True)
    return R.canonical(R.restrict(order, R.weak_core_mask(beat, order, up, linear=True))).down


def edge_presentations(core: R.Order, roots: int = 5) -> list[R.Tietze]:
    """Tietze-simplified edge-path presentations of a connected weak core."""
    import finite_t0_pi1_certificates as pc
    n = len(core)
    picks = [0] + sorted({n - 1, n // 2, n // 3, (2 * n) // 3} - {0})
    out = []
    for root in picks[:roots]:
        p = pc.edge_pres(core, pc.bfs_tree(core, root))
        out.append(R.tietze_simplify(p.gens, p.rels))
    return out


def free_factors(gens: int, rels: Sequence[Word]) -> tuple[int, list[Pres]]:
    """(free rank, factors): the generators linked by relators, as in `analyse_group`."""
    parent = list(range(gens))

    def find(a: int) -> int:
        while parent[a] != a:
            parent[a] = parent[parent[a]]
            a = parent[a]
        return a

    used: set[int] = set()
    for w in rels:
        gs = sorted({x >> 1 for x in w})
        used.update(gs)
        for g in gs[1:]:
            parent[find(g)] = find(gs[0])
    blocks: dict[int, list[int]] = defaultdict(list)
    for g in sorted(used):
        blocks[find(g)].append(g)
    factors = []
    for members in blocks.values():
        rename = {g: i for i, g in enumerate(members)}
        frels = [tuple(2 * rename[x >> 1] + (x & 1) for x in w) for w in rels
                 if w and (w[0] >> 1) in rename]
        factors.append((len(members), frels))
    return gens - len(used), factors


# ---------------------------------------------------------------- group computations

def abelianisation(gens: int, rels: Sequence[Word]) -> tuple[int, list[int]]:
    return R.smith_invariants([R.exponent_vector(w, gens) for w in rels], gens)


def coset_enumeration(gens: int, rels: Sequence[Word], limit: int = 200_000,
                      seconds: float = 20.0) -> int | None:
    """|G| from a completed and checked coset table of the trivial subgroup, or None."""
    try:
        with R.time_limit(seconds):
            table = R.todd_coxeter(gens, list(rels), limit=limit)
    except R.Timeout:
        return None
    return None if table is None else len(table)


def act(perms: list[tuple[int, ...]], w: Word, i: int) -> int:
    for x in w:
        i = perms[x][i]
    return i


def transitive_reps(gens: int, rels: Sequence[Word], degrees: Sequence[int] = (2, 3, 4, 5, 6),
                    max_checks: int = 400_000, rng: random.Random | None = None,
                    random_tries: int = 0, random_degrees: Sequence[int] = (7, 8, 9, 10)):
    """Transitive homomorphisms to S_k (lists of letter images, inverses included), each checked
    on every relator. Exhaustive for small k (the first generator's image up to conjugacy, as a
    cycle-type representative), then random images in larger degrees."""
    try:
        from topology_by_example._query import transitive_reps as _native_reps
    except ImportError:
        _native_reps = None
    if _native_reps is not None and gens > 0 and all(1 <= k <= 12 for k in degrees):
        for raw_perms in _native_reps(gens, [list(w) for w in rels], list(degrees), max_checks):
            yield [tuple(p) for p in raw_perms]
    else:
        checks = 0
        for k in degrees:
            group = list(permutations(range(k)))
            inv = {p: tuple(sorted(range(k), key=lambda i: p[i])) for p in group}
            reps = {}
            for p in group:
                cyc = []
                seen = set()
                for i in range(k):
                    if i not in seen:
                        j, c = i, 0
                        while j not in seen:
                            seen.add(j)
                            j = p[j]
                            c += 1
                        cyc.append(c)
                reps.setdefault(tuple(sorted(cyc)), p)
            firsts = list(reps.values())
            for imgs in product(firsts, *([group] * (gens - 1))):
                checks += 1
                if checks > max_checks:
                    return
                perms: list = []
                for p in imgs:
                    perms += [p, inv[p]]
                if all(act(perms, w, i) == i for w in rels for i in range(k)) and transitive(perms, k):
                    yield perms
    if random_tries > 0:
        try:
            from topology_by_example._query import random_transitive_reps as _native_random_reps
        except ImportError:
            _native_random_reps = None
        if _native_random_reps is not None and gens > 0 and all(1 <= k <= 64 for k in random_degrees):
            seed = (rng.getrandbits(64) if rng is not None else 0x9e3779b97f4a7c15) or 1
            for raw_perms in _native_random_reps(
                gens, [list(w) for w in rels], list(random_degrees), random_tries, seed
            ):
                yield [tuple(p) for p in raw_perms]
            return
        rng = rng or random.Random(0)
        for _ in range(random_tries):
            k = rng.choice(list(random_degrees))
            perms = []
            for _g in range(gens):
                p = list(range(k))
                rng.shuffle(p)
                p = tuple(p)
                perms += [p, tuple(sorted(range(k), key=lambda i: p[i]))]
            if all(act(perms, w, i) == i for w in rels for i in range(k)) and transitive(perms, k):
                yield perms


def transitive(perms: list, k: int) -> bool:
    seen = {0}
    todo = [0]
    while todo:
        i = todo.pop()
        for p in perms:
            if p[i] not in seen:
                seen.add(p[i])
                todo.append(p[i])
    return len(seen) == k


def rank_q(rows: list[list[int]]) -> int:
    """Exact rank over ℚ (fraction-free elimination)."""
    m = [list(r) for r in rows if any(r)]
    rank = 0
    cols = len(m[0]) if m else 0
    for c in range(cols):
        piv = next((i for i in range(rank, len(m)) if m[i][c]), None)
        if piv is None:
            continue
        m[rank], m[piv] = m[piv], m[rank]
        p = m[rank]
        for i in range(len(m)):
            if i != rank and m[i][c]:
                f = m[i][c]
                m[i] = [p[c] * a - f * b for a, b in zip(m[i], p)]
                g = 0
                for a in m[i]:
                    g = R.gcd(g, a)
                if g > 1:
                    m[i] = [a // g for a in m[i]]
        rank += 1
    return rank


def cover_h1_rank(gens: int, rels: Sequence[Word], perms: list) -> int:
    """rank H₁(H; ℚ) for H the stabiliser of 0 in a transitive representation of degree k.

    The k-sheeted cover of the presentation complex P has vertices 0..k−1, an edge (i, s) from
    i to i·s for each generator s, and a 2-cell for each relator and starting vertex; its π₁ is
    H. So rank H₁(H) = #edges − (k − 1) − rank ∂₂ (the cover is connected)."""
    k = len(perms[0])
    ncols = k * gens
    rows = []
    for w in rels:
        for start in range(k):
            v = [0] * ncols
            c = start
            for x in w:
                s = x >> 1
                if x & 1:
                    c = perms[x][c]
                    v[c * gens + s] -= 1
                else:
                    v[c * gens + s] += 1
                    c = perms[x][c]
            rows.append(v)
    return ncols - (k - 1) - rank_q(rows)


def kb_system(gens: int, rels: Sequence[Word], max_rules: int = 400, seconds: float = 10.0,
              *, proofs: bool = False):
    """A (possibly incomplete) Knuth–Bendix system for G and whether it completed. Every rule is
    a consequence of the relators either way (`finite_t0_group_certificates.KnuthBendix`)."""
    import finite_t0_group_certificates as gc
    kb = gc.KnuthBendix(gc.Pres(gens, [tuple(w) for w in rels]), max_rules=max_rules, proofs=proofs)
    confluent = True
    try:
        with R.time_limit(seconds):
            kb.complete()
    except (RuntimeError, R.Timeout):
        confluent = False
    return kb, confluent


def short_words(gens: int, max_len: int) -> list[Word]:
    out: list[Word] = [()]
    frontier: list[Word] = [()]
    for _ in range(max_len):
        nxt = []
        for w in frontier:
            for x in range(2 * gens):
                if w and w[-1] == x ^ 1:
                    continue
                nxt.append(w + (x,))
        out += nxt
        frontier = nxt
    return out[1:]


def nontrivial_by(gens: int, rels: Sequence[Word], w: Word, reps: list) -> str | None:
    """A reason why w ≠ 1 in G: a nonzero image in H₁(G), or a permutation representation."""
    vectors = [R.exponent_vector(r, gens) for r in rels]
    if not R.in_lattice(R.exponent_vector(w, gens), vectors):
        return "nonzero image in H₁(G)"
    for perms in reps:
        k = len(perms[0])
        if any(act(perms, w, i) != i for i in range(k)):
            return f"nontrivial image in a permutation representation of degree {k}"
    return None


# ---------------------------------------------------------------- rules on a group

class Facts:
    def __init__(self) -> None:
        self.values: Result = {}

    def set(self, coord: str, value: bool, why: str) -> None:
        old = self.values.get(coord)
        if old is not None and old[0] != value:
            raise AssertionError(f"contradiction on {coord}: {old} vs {value}, {why}")
        if old is None:
            self.values[coord] = (value, why)

    def get(self, coord: str) -> bool | None:
        v = self.values.get(coord)
        return None if v is None else v[0]


def rule_coset_enumeration(gens: int, rels: Sequence[Word], f: Facts, label: str,
                           limit: int = 200_000, seconds: float = 20.0) -> int | None:
    """Hypothesis: Todd–Coxeter (HLT with coincidences) completes on ⟨gens | rels⟩, and the
    resulting table is checked to be a permutation action in which every relator acts
    trivially. Then |G| is the number of cosets (the reducer's `todd_coxeter`)."""
    if not rels:
        return None
    n = coset_enumeration(gens, rels, limit, seconds)
    if n is None:
        return None
    why = f"coset enumeration of {label}: |π₁| = {n}"
    f.set(FIN, True, why)
    f.set(SC, n == 1, why)
    if n == 1:
        f.set(AB, True, why)
        f.set(TF, True, why)
    else:
        f.set(TF, False, why + " (a finite nontrivial group has torsion)")
    return n


def rule_cover_homology(gens: int, rels: Sequence[Word], f: Facts, label: str, reps: list) -> None:
    """Hypothesis: a transitive homomorphism G → S_k (checked on every relator). If the
    stabiliser H (index k) has rank H₁(H; ℚ) > 0 then H, hence G, is infinite. If two generator
    images do not commute, G is nonabelian (and nontrivial)."""
    for perms in reps:
        k = len(perms[0])
        if f.get(FIN) is None:
            r = cover_h1_rank(gens, rels, perms)
            if r > 0:
                why = (f"{label}: a subgroup of index {k} has abelianisation of rank {r} "
                       "(k-sheeted cover of the presentation complex), so π₁ is infinite")
                f.set(FIN, False, why)
                f.set(SC, False, why)
        if f.get(AB) is None:
            for a in range(gens):
                for b in range(a + 1, gens):
                    if any(act(perms, (2 * a, 2 * b), i) != act(perms, (2 * b, 2 * a), i)
                           for i in range(k)):
                        why = f"{label}: a nonabelian image in S_{k}"
                        f.set(AB, False, why)
                        f.set(SC, False, why)
                        break
                if f.get(AB) is not None:
                    break
        if f.get(FIN) is not None and f.get(AB) is not None:
            return


def rule_torsion_witness(gens: int, rels: Sequence[Word], f: Facts, label: str, reps: list,
                         max_len: int = 3, max_power: int = 12, kb=None) -> None:
    """Hypothesis: a word w and n ≥ 2 with wⁿ rewriting to the empty word in a Knuth–Bendix
    system for G (so wⁿ = 1 is derived from the relators), and w ≠ 1 shown by `nontrivial_by`.
    Then w is a nontrivial element of finite order."""
    if f.get(TF) is not None or not rels:
        return
    if kb is None:
        kb, _ = kb_system(gens, rels)
    trie = getattr(kb, "_native", None)
    if trie is not None and hasattr(trie, "find_torsion_candidates"):
        cand_pairs = trie.find_torsion_candidates(gens, max_len, max_power)
    else:
        cand_pairs = []
        for w in short_words(gens, max_len):
            if len(w) > 1 and w[0] == w[-1] ^ 1:
                continue    # a conjugate of a shorter word has the same order
            power = kb.normal_form(w)
            if power == ():
                continue
            for n in range(2, max_power + 1):
                power = kb.normal_form(w, power)  # (the normal form of wⁿ, from that of wⁿ⁻¹)
                if power == ():
                    cand_pairs.append((w, n))
                    break
    for w, n in cand_pairs:
        why_ne = nontrivial_by(gens, rels, w, reps)
        if why_ne is None:
            continue
        import finite_t0_group_certificates as gc
        if kb.proofs:
            _, proof = kb.reduce(w * n)  # (the derivation, wanted only for a power that is trivial)
            deriv = kb.deriv
        else:
            kb_p = gc.KnuthBendix(kb.pres, max_rules=kb.max_rules, proofs=True)
            try:
                kb_p.complete(until=(w * n,))
            except RuntimeError:
                pass
            nf_p, proof = kb_p.reduce(w * n)
            if nf_p != ():
                continue
            deriv = kb_p.deriv
        if not gc.proves(deriv, w * n, proof):
            continue    # the derivation must check (`finite_t0_group_certificates.proves`)
        why = (f"{label}: w = {list(w)} has wⁿ = 1 for n = {n} (Knuth–Bendix "
               f"derivation) and w ≠ 1 ({why_ne})")
        f.set(TF, False, why)
        f.set(SC, False, why)
        return


def rule_kb_abelian(gens: int, rels: Sequence[Word], f: Facts, label: str, kb=None) -> None:
    """Hypothesis: every commutator of generators rewrites to the empty word in a Knuth–Bendix
    system for G (a derivation of the commutator relations). Then G is abelian, hence equal to
    its abelianisation."""
    if f.get(AB) is not None:
        return
    if kb is None:
        kb, _ = kb_system(gens, rels)
    import finite_t0_group_certificates as gc
    if all(kb.normal_form(gc.comm_word(a, b)) == () for a in range(gens) for b in range(a + 1, gens)):
        rank, tors = abelianisation(gens, rels)
        why = f"{label}: commutators derived by Knuth–Bendix, so π₁ ≅ ℤ^{rank} ⊕ {tors}"
        f.set(AB, True, why)
        f.set(FIN, rank == 0, why)
        f.set(TF, not tors, why)
        f.set(SC, rank == 0 and not tors, why)


def rule_one_relator(gens: int, rels: Sequence[Word], f: Facts, label: str) -> bool | None:
    """Hypothesis: a presentation (of π₁, with the presentation complex P weakly equivalent to
    the space when the result is used for asphericity) splitting into free factors, each with a
    single cyclically reduced relator, plus a free group. Karrass–Magnus–Solitar: the factor
    ⟨X | r⟩ is torsion-free iff r is not a proper power, and the root of r = uᵏ has order k
    (so is torsion). Lyndon/Cockcroft: if no r is a proper power, each factor's presentation
    complex is aspherical, hence so is P (a wedge of them and circles). Returns whether P is
    aspherical, or None when the rule does not apply."""
    free_rank, factors = free_factors(gens, rels)
    if not factors or any(len(fr) != 1 for _, fr in factors):
        return None
    powers = [R.proper_power(R.cyclic_reduce(fr[0])) for _, fr in factors]
    if any(p is not None for p in powers):
        k = next(p[1] for p in powers if p is not None)
        why = (f"{label}: a free factor is one-relator with relator a proper power "
               f"(exponent {k}); its root has order {k} (Karrass–Magnus–Solitar, not checked "
               "against the source)")
        f.set(TF, False, why)
        f.set(SC, False, why)
        return False
    why = (f"{label}: free product of one-relator groups whose relators are not proper powers "
           "(and a free group); torsion-free (Karrass–Magnus–Solitar, not checked against the "
           "source)")
    f.set(TF, True, why)
    return True


# ---------------------------------------------------------------- the weight test

def star_graph(gens: int, rels: Sequence[Word]) -> list[tuple[int, int]]:
    """The edges (corners) of the star graph (Whitehead graph / link of the vertex) of the
    presentation complex: vertices are the 2·gens ends of edges, letter x arriving at its
    end `x` and leaving from its start `x ^ 1`; each cyclically consecutive pair (a, b) of a
    relator gives the edge {end(a), start(b)} = {a, b ^ 1}. Corners are listed relator by
    relator."""
    out = []
    for w in rels:
        n = len(w)
        for i in range(n):
            a, b = w[i], w[(i + 1) % n]
            out.append((a, b ^ 1))
    return out


def min_cycle(nv: int, edges: list[tuple[int, int]], weight: list[Fraction]
              ) -> tuple[Fraction, list[int]]:
    """A least-weight cycle (closed path without immediate backtracking along the same edge) of
    a multigraph with nonnegative weights, as (weight, edge indices): the minimum over edges
    e = {u, v} of w(e) plus a shortest u–v path avoiding e. Any closed non-backtracking path
    contains a simple cycle of no larger weight, so this bounds every cycle."""
    import heapq
    best: tuple[Fraction, list[int]] = (Fraction(10 ** 9), [])
    adj: list[list[tuple[int, int]]] = [[] for _ in range(nv)]
    for i, (u, v) in enumerate(edges):
        adj[u].append((v, i))
        adj[v].append((u, i))
    for i, (u, v) in enumerate(edges):
        if u == v:
            if weight[i] < best[0]:
                best = (weight[i], [i])
            continue
        dist = {u: Fraction(0)}
        via: dict[int, int] = {}
        heap = [(Fraction(0), u)]
        done = set()
        while heap:
            d, x = heapq.heappop(heap)
            if x in done:
                continue
            done.add(x)
            if x == v or d + weight[i] >= best[0]:
                break
            for y, j in adj[x]:
                if j == i:
                    continue
                nd = d + weight[j]
                if y not in dist or nd < dist[y]:
                    dist[y] = nd
                    via[y] = j
                    heapq.heappush(heap, (nd, y))
        if v in done and dist[v] + weight[i] < best[0]:
            path = [i]
            x = v
            while x != u:
                j = via[x]
                path.append(j)
                a, b = edges[j]
                x = a if b == x else b
            best = (dist[v] + weight[i], path)
    return best


def min_cycle_weight(nv: int, edges: list[tuple[int, int]], weight: list[Fraction]) -> Fraction:
    return min_cycle(nv, edges, weight)[0]


def lp_feasible(rows: list[list[Fraction]], rhs: list[Fraction], nvars: int) -> list[Fraction] | None:
    """A point x ≥ 0 with rows·x ≤ rhs, or None: exact two-phase simplex (phase one only),
    Bland's rule, over the rationals."""
    m = len(rows)
    # Columns: x (nvars), slacks (m), artificials (one per row with negative rhs).
    neg = [i for i in range(m) if rhs[i] < 0]
    ncols = nvars + m + len(neg)
    T: list[list[Fraction]] = []
    basis = []
    for i in range(m):
        sign = -1 if rhs[i] < 0 else 1
        row = [Fraction(sign * a) for a in rows[i]] + [Fraction(0)] * (m + len(neg)) + [Fraction(sign * rhs[i])]
        row[nvars + i] = Fraction(sign)
        if sign < 0:
            k = nvars + m + neg.index(i)
            row[k] = Fraction(1)
            basis.append(k)
        else:
            basis.append(nvars + i)
        T.append(row)
    # Objective: minimise the sum of artificials, i.e. maximise −Σ t; reduced costs row.
    obj = [Fraction(0)] * (ncols + 1)
    for i in neg:
        for j in range(ncols + 1):
            obj[j] += T[i][j]
    for k in range(nvars + m, ncols):
        obj[k] = Fraction(0)
    for _ in range(5000):
        col = next((j for j in range(ncols) if obj[j] > 0 and j < nvars + m), None)
        if col is None:
            break
        ratios = [(T[i][-1] / T[i][col], basis[i], i) for i in range(m) if T[i][col] > 0]
        if not ratios:
            return None   # unbounded phase one cannot happen; be safe
        _, _, r = min(ratios)
        piv = T[r][col]
        if piv != 1:
            T[r] = [x / piv if x else x for x in T[r]]
        # (the tableau is mostly zeros, and exact arithmetic on them is the cost: only the columns
        # where the pivot row is not zero change)
        support = [(j, y) for j, y in enumerate(T[r]) if y]
        for i in range(m):
            if i != r and T[i][col]:
                f = T[i][col]
                row = list(T[i])
                for j, y in support:
                    row[j] -= f * y
                T[i] = row
        f = obj[col]
        obj = list(obj)
        for j, y in support:
            obj[j] -= f * y
        basis[r] = col
    if obj[-1] != 0:
        return None
    x = [Fraction(0)] * nvars
    for i, b in enumerate(basis):
        if b < nvars:
            x[b] = T[i][-1]
    if any(sum(a * xi for a, xi in zip(rows[i], x)) > rhs[i] for i in range(m)):
        return None
    return x


def weight_test(gens: int, rels: Sequence[Word], max_rounds: int = 200) -> list[Fraction] | None:
    """Gersten's weight test with nonnegative weights: a weight on each corner (edge of the star
    graph) such that each relator r has total corner weight ≤ |r| − 2 and every cycle of the
    star graph has weight ≥ 2. Found by an exact LP over the corners with the cycle constraints
    added lazily (each round adds a least-weight cycle of weight < 2). Returns the weights,
    re-checked, or None. (Curvature: corner angle π·weight; a vertex of a reduced spherical
    diagram has angle sum ≥ 2π, a face with n corners angle sum ≤ (n − 2)π, contradicting total
    curvature 4π.)"""
    edges = star_graph(gens, rels)
    nv = 2 * gens
    m = len(edges)
    rows: list[list[Fraction]] = []
    rhs: list[Fraction] = []
    pos = 0
    for w in rels:
        row = [Fraction(0)] * m
        for i in range(pos, pos + len(w)):
            row[i] = Fraction(1)
        pos += len(w)
        rows.append(row)
        rhs.append(Fraction(len(w) - 2))
    for _ in range(max_rounds):
        x = lp_feasible(rows, rhs, m)
        if x is None:
            return None
        wgt, cyc = min_cycle(nv, edges, x)
        if wgt >= 2:
            return x
        row = [Fraction(0)] * m
        for i in cyc:
            row[i] -= 1
        rows.append(row)
        rhs.append(Fraction(-2))
    return None


def rule_weight_test(gens: int, rels: Sequence[Word], f: Facts, label: str) -> bool:
    """Hypothesis: every relator cyclically reduced, nonempty and not a proper power, no two
    relators equal up to cyclic permutation and inversion, and the weight test passes. Then
    the presentation complex P is aspherical (Gersten 1987; not checked against the source), a
    2-dimensional K(π₁, 1); so π₁ is torsion-free (Hatcher Prop. 2.45)."""
    if not rels:
        return False
    keys = set()
    for r in rels:
        if not r or tuple(r) != R.cyclic_reduce(r) or R.proper_power(tuple(r)) is not None:
            return False
        k = R.cyclic_key(tuple(r))
        if k in keys:
            return False
        keys.add(k)
    if weight_test(gens, rels) is None:
        return False
    f.set(TF, True, f"{label}: Gersten's weight test passes, so the presentation complex is "
                    "aspherical and π₁ torsion-free (Gersten 1987, not checked against the source)")
    return True


# ---------------------------------------------------------------- consequences

def consequences(f: Facts, space_chi: int | None = None, acyclic: bool | None = None) -> None:
    for _ in range(3):
        if f.get(TF) is False:
            f.set(ASPH, False, "π₁ has torsion; an aspherical finite space has torsion-free π₁ "
                               "(finite-dimensional K(G, 1), Hatcher Prop. 2.45)")
            f.set(SC, False, "π₁ has torsion")
        if f.get(FIN) is True and f.get(SC) is False:
            f.set(TF, False, "finite nontrivial π₁")
        if f.get(SC) is True:
            for c in (AB, FIN, TF):
                f.set(c, True, "trivial π₁")
            if acyclic is not None:
                f.set(ASPH, acyclic, "simply connected: aspherical iff acyclic (Hurewicz, Whitehead)")
        if f.get(TF) is True and f.get(SC) is False:
            f.set(FIN, False, "nontrivial torsion-free π₁")
        if f.get(AB) is False:
            f.set(SC, False, "nonabelian π₁")


# ---------------------------------------------------------------- the entry point

def analyse_presentation(gens: int, rels: list[Word], f: Facts, label: str,
                         seconds: float = 20.0, rng_seed: int = 0) -> None:
    rels = [R.cyclic_reduce(w) for w in rels]
    rels = [w for w in rels if w]
    rank, tors = abelianisation(gens, rels)
    if rank > 0:
        f.set(FIN, False, f"{label}: H₁ has rank {rank}")
        f.set(SC, False, f"{label}: H₁ ≠ 0")
    elif tors:
        f.set(SC, False, f"{label}: H₁ = {tors}")
    if not rels:
        if gens == 0:
            f.set(SC, True, f"{label}: no generators")
        else:
            f.set(TF, True, f"{label}: free group")
            f.set(AB, gens <= 1, f"{label}: free group of rank {gens}")
        return
    rule_one_relator(gens, rels, f, label)
    rule_coset_enumeration(gens, rels, f, label, seconds=seconds)
    consequences(f)
    if all(f.get(c) is not None for c in (AB, FIN, TF, SC)):
        return
    reps = list(transitive_reps(gens, rels, rng=random.Random(rng_seed), random_tries=3000))
    rule_cover_homology(gens, rels, f, label, reps)
    consequences(f)
    if f.get(TF) is None or f.get(AB) is None:
        small = gens <= 3
        kb, confluent = kb_system(gens, rels, max_rules=1000 if small else 300,
                                  seconds=seconds if small else seconds / 4)
        rule_torsion_witness(gens, rels, f, label, reps, kb=kb,
                             max_len=5 if confluent and small else (4 if small else 2),
                             max_power=20 if small else 8)
        rule_kb_abelian(gens, rels, f, label, kb=kb)
    if f.get(TF) is None:
        rule_weight_test(gens, rels, f, label)
    consequences(f)


def settle(data: dict, seconds: float = 20.0,
           model_mismatch: Callable[[int], str | None] | None = None) -> Result:
    """Coordinates of the space settled by the rules above, each with its reason.

    π₁ facts come from any presentation of π₁ (recipe or edge path). The model also gives
    asphericity when its presentation complex is homotopy equivalent to the space, or
    disproves asphericity when the space's homology or Euler characteristic disagrees."""
    order = order_of(data)
    f = Facts()
    rec = recipe_presentation(data)
    known = data.get("established") or {}
    acyclic = known["acyclic"][0] if "acyclic" in known else None
    core = weak_core(order)
    if acyclic is None:
        acyclic = len(R.integral_homology(core, (1 << len(core)) - 1)) == 1
    if rec is not None:
        g, rels = rec
        tz = R.tietze_simplify(g, rels)
        label = f"recipe presentation (Tietze: {tz.gens} generators, {len(tz.rels)} relators)"
        analyse_presentation(tz.gens, tz.rels, f, label, seconds)
        aspherical_p = None
        one = rule_one_relator(tz.gens, tz.rels, Facts(), label)
        if one is not None:
            aspherical_p = one
            how = "one-relator factors, no proper power (Lyndon 1950, Cockcroft 1954)"
        elif rule_weight_test(tz.gens, tz.rels, Facts(), label):
            aspherical_p = True
            how = "Gersten's weight test"
        if aspherical_p and tz.dropped == 0:
            f.set(ASPH, True, f"weakly equivalent to the recipe presentation complex, aspherical by "
                              f"{how} (not checked against the sources)")
        if tz.dropped > 0 and (aspherical_p or f.get(SC) is not None):
            f.set(ASPH, False, "Tietze dropped a relator: P ≃ P' ∨ S², and H₂ of the universal "
                               "cover is nonzero")
    if any(f.get(c) is None for c in (AB, FIN, TF, SC)) or rec is None:
        core_height = R.height(core)
        for i, tz in enumerate(edge_presentations(core, roots=2)):
            label = f"edge-path presentation, root {i} ({tz.gens} generators, {len(tz.rels)} relators)"
            if tz.gens > 8:
                break    # too large for the searches here
            if f.get(ASPH) is None and ASPH not in known:
                is_space = core_height <= 2 and tz.dropped == 0
                mismatch = model_mismatch(1 - tz.gens + len(tz.rels)) if model_mismatch else None
                if (is_space or mismatch) and rule_weight_test(tz.gens, tz.rels, f, label):
                    for c, value, why in R.sc_group_facts(tz.gens, tz.rels, f.get(SC)):
                        f.set(c, value, f"{label}: {why}")
                    if is_space:
                        f.set(ASPH, True, f"{label}: Gersten's weight test on the order complex")
                    elif mismatch:
                        f.set(ASPH, False, f"{label}: Gersten's weight test on a 2-dimensional "
                              f"K(π₁,1); {mismatch}")
            analyse_presentation(tz.gens, tz.rels, f, label, seconds / 2)
            if all(f.get(c) is not None for c in (AB, FIN, TF, SC)):
                break
    consequences(f, acyclic=acyclic)
    return dict(f.values)


# ---------------------------------------------------------------- batch run over the pending pool

STUDY = Path("work/finite-poset-study")


def row_verdict(row: str, values: dict[str, bool]) -> str:
    """'realises' when every coordinate is known and agrees with the row, 'contradicts' when a
    known coordinate disagrees, otherwise 'unknown'."""
    from finite_poset_search import PROPERTIES
    unknown = False
    for p, ch in zip(PROPERTIES, row):
        if p not in values:
            unknown = True
        elif values[p] != (ch == "1"):
            return "contradicts"
    return "unknown" if unknown else "realises"


def run(out_path: Path = STUDY / "PEND-finite-results.json", seconds: float = 20.0,
        only: Sequence[str] = ()) -> dict:
    import json
    import time
    from finite_poset_search import PROPERTIES
    pending = json.loads((STUDY / "RAND-pending.json").read_text())["rows"]
    resolved = json.loads((STUDY / "RAND-resolved.json").read_text()).get("still_pending", {})
    best = {}
    for w in json.loads((STUDY / "reduced-witnesses.json").read_text())["witnesses"]:
        best[w["row"]] = min(best.get(w["row"], 10 ** 9), int(w["n"]))
    cands: dict[str, dict] = {}
    for row, entries in pending.items():
        for e in entries:
            if e["digest"] in R.DEFERRED_DIGESTS:
                continue
            c = cands.setdefault(e["digest"], dict(e, rows=[]))
            if row not in c["rows"]:
                c["rows"].append(row)
    for d, e in resolved.items():
        if d in R.DEFERRED_DIGESTS:
            continue
        if d in cands:
            for row in e.get("rows", []):
                if row not in cands[d]["rows"]:
                    cands[d]["rows"].append(row)
        else:
            cands[d] = dict(e, digest=d, no_poset=True)
    results = {}
    for d, e in sorted(cands.items(), key=lambda kv: kv[1]["n"]):
        if only and not any(d.startswith(o) for o in only):
            continue
        rec = {"n": e["n"], "rows": e["rows"], "unknown_before": sorted(e["unknown"])}
        if e.get("no_poset"):
            rec["status"] = "no poset stored (only in RAND-resolved still_pending)"
            results[d] = rec
            continue
        t = time.time()
        try:
            got = settle(e, seconds)
        except Exception as exc:  # noqa: BLE001 — record and continue
            rec["status"] = f"error: {exc!r}"
            results[d] = rec
            continue
        values = {c: v[0] for c, v in e["established"].items()}
        settled = {c: list(got[c]) for c in e["unknown"] if c in got}
        values.update({c: v[0] for c, v in settled.items()})
        rec["settled"] = settled
        rec["still_unknown"] = sorted(c for c in e["unknown"] if c not in got)
        rec["seconds"] = round(time.time() - t, 1)
        rec["origin"] = e.get("origin")
        rec["verdicts"] = {row: {"verdict": row_verdict(row, values), "best": best.get(row),
                                 "size": e["n"]} for row in e["rows"]}
        if len(values) == len(PROPERTIES):
            full = "".join("1" if values[p] else "0" for p in PROPERTIES)
            rec["full_row"] = full
            rec["full_row_best"] = best.get(full)
            rec["beats_full_row_best"] = best.get(full) is not None and e["n"] < best[full]
        results[d] = rec
        print(d[:8], e["n"], {r[:12] + "…": v["verdict"] for r, v in rec["verdicts"].items()},
              rec["still_unknown"], rec["seconds"], flush=True)
        out_path.write_text(json.dumps(results, indent=1, ensure_ascii=False))
    out_path.write_text(json.dumps(results, indent=1, ensure_ascii=False))
    return results


if __name__ == "__main__":
    import argparse
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("command", choices=["run"])
    ap.add_argument("--seconds", type=float, default=20.0)
    ap.add_argument("--only", nargs="*", default=())
    ap.add_argument("--out", default=str(STUDY / "PEND-finite-results.json"))
    args = ap.parse_args()
    run(Path(args.out), args.seconds, args.only)
