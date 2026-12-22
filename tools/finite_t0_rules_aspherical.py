"""Asphericity and torsion-free π₁ rules for finite T₀ spaces, from structure and recipes.

The reducer (`finite_t0_reduce.py`) decides π₁ and asphericity from the edge-path presentation
of a weak core. That presentation is long and loses the structure the space was built from, so
the one-relator (Lyndon) and small-cancellation rules often miss spaces that are, up to weak
equivalence, presentation complexes of one-relator or small-cancellation presentations, or
products and wedges of aspherical pieces. The rules here recover that structure.

Interface: `rules(down, origin=None, digest=None)` returns `{coordinate: (value, reason)}` for a
connected finite T₀ space (`down`: principal lower sets, as in the reducer), set only when
proved. Coordinates are the reducer's names; the main ones are `aspherical` and
`torsion-free-fundamental-group`, but the other π₁ coordinates are returned when an aspherical
presentation complex gives them (`finite_t0_reduce.sc_group_facts`).

**Presentation complexes** (`presentation_facts`). P(X | R) is the presentation complex.

1. Tietze eliminations (`finite_t0_reduce.tietze_simplify`: a generator occurring once in a
   relator is eliminated with that relator) are homotopy equivalences of presentation complexes;
   a relator that becomes freely trivial, or repeats another up to cyclic permutation and
   inversion, splits off an S² wedge summand. So P ≃ P(X′ | R′) ∨ ⋁ᵈ S², d = `dropped`.
2. If R′ splits into blocks with disjoint generator sets, P(X′ | R′) is the wedge of the block
   complexes and one circle per unused generator; π₁ is the free product of the block groups and
   a free group.
3. Per block:
   * one relator r = uᵏ, k ≥ 2 maximal, u ≠ 1: u has order exactly k (Karrass–Magnus–Solitar;
     Lyndon–Schupp IV.5.2, not checked against the source): not torsion-free, not aspherical;
   * one relator, not a proper power: P aspherical (Lyndon's identity theorem; Lyndon–Schupp
     III.11, not checked against the source), hence π₁ torsion-free;
   * C(6), C(4)–T(4) or C(3)–T(6) (`finite_t0_reduce.small_cancellation`, whose hypotheses
     include no proper powers and no repeated relators): P aspherical (Huebschmann 1979, Thm 4,
     as cited in arXiv:2112.01912; not checked against the source), hence torsion-free;
   * HNN extensions and cyclic amalgams with a circle, when both attaching loops inject on
     fundamental groups, are aspherical by the graph-of-spaces theorem (Hatcher, Theorem 1B.11);
   * otherwise the reducer's `analyse_factor` (Todd–Coxeter, permutation representations,
     torsion powers, Knuth–Bendix) may find torsion: not torsion-free, not aspherical.
4. Assembly: a free product is torsion-free iff every factor is (Lyndon–Schupp IV.1.6, not
   checked against the source). A wedge of aspherical CW complexes is aspherical (its universal
   cover is a tree of contractible spaces; Hatcher §1.B, not checked against the source), and
   each wedge summand is a retract, so the wedge is aspherical iff every summand is. An S²
   summand (d > 0) is a retract with π₂ ≠ 0: not aspherical. Torsion in π₁ rules out
   asphericity (a finite-dimensional K(G, 1) has G torsion-free; Hatcher Prop. 2.45).
5. The small-cancellation test is also applied to the whole cyclically reduced presentation
   before any Tietze move.

**Spaces without a recipe** (`poset_rules`). The weak core W of a connected space is weakly
equivalent to it. For several spanning-tree roots, the edge-path presentation of W presents π₁,
so the group rules (torsion-freeness) apply. When W has height at most 2 its order complex is a
2-complex, homotopy equivalent to the edge-path presentation complex (collapse the tree), so
asphericity is decided by the presentation rules too.

**Spaces with a recipe** (`recipe_rules`). The sampler (`finite_t0_random.py`) records the
generator, seed, index and parameters of each sample. The rules rebuild the presentation model
from its relators or replay the combination draw, checking the recorded parameters. The chosen
candidate (the beat core, weak core or raw sample) must have the given canonical digest. Then:

* `presentation`: the poset is `finite_poset_constructions.presentation_complex`, a finite model
  of P (its order complex is homotopy equivalent to P: McCord, Barmak's non-Hausdorff mapping
  cylinder; the construction's docstring); the presentation rules apply to the sampled
  presentation itself, where one-relator and small-cancellation structure survives.
* `combo` with op `product` or `wedge` of two connected pieces: each piece is rebuilt (a
  presentation piece is checked by digest to be a core of its presentation complex) and its
  coordinates found recursively (pieces without structure through the reducer's own
  `Evaluator` component profile). The decorations add beat points or take the opposite order;
  rather than rely on that, the rule checks that the beat core of the decorated poset is
  isomorphic (canonical digest) to that of the undecorated poset or of its opposite. Then
  π₁(A × B) = π₁A × π₁B and πₙ(A × B) = πₙA ⊕ πₙB: A × B is aspherical iff both are, and π₁ is
  torsion-free iff both are. For the wedge, π₁ = π₁A ∗ π₁B and the wedge rule above applies
  (`wedge_posets` glues two maximal points; its order complex is the one-point union).
  Products of finite spaces model products of order complexes up to weak equivalence (McCord).

Nothing here is certified in Lean. Written for the pending pool of the random sampler.
"""

from __future__ import annotations

import json
import random
import signal
import sys
import time
from collections import defaultdict
from collections.abc import Sequence
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import Order, upper_sets  # noqa: E402

ASPH = R.ASPH
TF = "torsion-free-fundamental-group"
Fact = tuple  # (value, reason)
Word = tuple[int, ...]

LYNDON = "Lyndon's identity theorem (Lyndon–Schupp III.11; not checked against the source)"
KMS = "Karrass–Magnus–Solitar (Lyndon–Schupp IV.5.2; not checked against the source)"
HUEB = "Huebschmann 1979 Thm 4 (as cited in arXiv:2112.01912; not checked against the source)"
HATCHER = "Hatcher Prop. 2.45"


def letters(word: Sequence[int]) -> Word:
    """Sampler letters ±(i + 1) to reducer letters 2i, 2i + 1."""
    return tuple(2 * (abs(x) - 1) + (x < 0) for x in word)


# ---------------------------------------------------------------- presentation complexes

def _blocks(gens: int, rels: list[Word]) -> tuple[list[tuple[int, list[Word]]], int]:
    """Free-product blocks: (generator count, relators renamed) per linked block, and the number
    of generators in no relator."""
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
    groups: dict[int, list[int]] = defaultdict(list)
    for g in sorted(used):
        groups[find(g)].append(g)
    out = []
    for members in groups.values():
        rename = {g: i for i, g in enumerate(members)}
        out.append((len(members), [tuple(2 * rename[x >> 1] + (x & 1) for x in w)
                                   for w in rels if (w[0] >> 1) in rename]))
    return out, gens - len(used)


def nontrivial(word: Word, gens: int, rels: list[Word]) -> str | None:
    """A reason why `word` is not 1 in ⟨gens | rels⟩, or None: its image in the abelianisation
    (exponent vector outside the relator lattice) or in a permutation representation."""
    word = R.free_reduce(word)
    if not word:
        return None
    if not R.in_lattice(R.exponent_vector(word, gens), [R.exponent_vector(r, gens) for r in rels]):
        return "nonzero in the abelianisation"
    rep = R.permutation_reps(gens, rels, max_nodes=5000,
                             want=lambda im: R.perm_word(im, word, len(im[0])) != tuple(range(len(im[0]))))
    if rep is not None:
        return f"nontrivial in a permutation representation of degree {len(rep[0])}"
    return None


def torsion_search(gens: int, rels: list[Word], max_len: int = 5, max_k: int = 12,
                   max_rules: int = 2000, seconds: float = 6.0) -> str | None:
    """An element of finite order: a word u with u^k = 1 for some 2 ≤ k ≤ max_k and u ≠ 1.

    u^k = 1 is shown by bounded Knuth–Bendix completion (`finite_t0_group_certificates`): every
    rule is a consequence of the relators, so u^k reducing to the empty word proves u^k = 1
    whether or not completion finished. u ≠ 1 is shown by `nontrivial` (abelianisation or a
    permutation representation), or, when completion finished (a confluent system, so normal
    forms are unique), by u having a nonempty normal form."""
    import itertools

    import finite_t0_group_certificates as gc

    try:
        with R.time_limit(seconds):
            # (only normal forms are read: the system `analyse_factor` completed, if it finished)
            kb, confluent = gc.normal_form_system(gens, rels, max_rules)
            trie = getattr(kb, "_trie", None)
            if trie is not None and hasattr(trie, "find_torsion_candidates"):
                for word, k in trie.find_torsion_candidates(gens, max_len, max_k):
                    why = nontrivial(word, gens, rels)
                    if why is None and confluent:
                        why = "nonempty normal form of a confluent rewriting system"
                    if why is not None:
                        return (f"u^{k} = 1 by Knuth–Bendix rules (consequences of the "
                                f"relators), u = {list(word)} ≠ 1: {why}")
                return None
            for length in range(1, max_len + 1):
                for word in itertools.product(range(2 * gens), repeat=length):
                    if any(word[i] == word[i + 1] ^ 1 for i in range(length - 1)):
                        continue
                    if length > 1 and word[0] == word[-1] ^ 1:
                        continue
                    power = kb.normal_form(word)
                    if power == ():
                        continue
                    for k in range(2, max_k + 1):
                        power = kb.normal_form(word, power)  # (of word ** k, from word ** (k - 1))
                        if power != ():
                            continue
                        why = nontrivial(word, gens, rels)
                        if why is None and confluent:
                            why = "nonempty normal form of a confluent rewriting system"
                        if why is not None:
                            return (f"u^{k} = 1 by Knuth–Bendix rules (consequences of the "
                                    f"relators), u = {list(word)} ≠ 1: {why}")
                        break
    except R.Timeout:
        return None
    return None


def hnn_facts(gens: int, rels: list[Word], seconds: float = 3.0, depth: int = 0) -> dict[str, Fact]:
    """The HNN rule. Suppose a generator t occurs in exactly one relator r, exactly twice there,
    once as t and once as t⁻¹, so that r is (up to cyclic permutation and inversion) t u t⁻¹ v
    with u, v words in the other generators. Let Q be the presentation without t and r. Then
    P = P(Q) ∪ (a cylinder S¹ × [0, 1] whose ends are attached along u and v⁻¹), a graph of
    spaces with one vertex space P(Q) and one edge space S¹. If P(Q) is aspherical (so π₁(Q) is
    torsion-free) and u, v are nontrivial in π₁(Q) (so of infinite order: the edge maps are
    π₁-injective), then P is aspherical (Whitehead's theorem on graphs of aspherical spaces with
    π₁-injective edge maps: Hatcher Thm 1B.11, Scott–Wall 1979; not checked against the source)
    and π₁(P) is torsion-free."""
    if depth > 3:
        return {}
    for t in range(gens):
        with_t = [i for i, r in enumerate(rels) if any(x >> 1 == t for x in r)]
        if len(with_t) != 1:
            continue
        r = rels[with_t[0]]
        pos = [k for k, x in enumerate(r) if x >> 1 == t]
        if len(pos) != 2 or r[pos[0]] == r[pos[1]]:
            continue
        k = pos[0]
        rot = r[k:] + r[:k]
        if rot[0] & 1:                       # start with t, not t⁻¹
            rot = R.inverse(rot)
            k2 = next(i for i, x in enumerate(rot) if x == 2 * t)
            rot = rot[k2:] + rot[:k2]
        j = next(i for i, x in enumerate(rot) if x == 2 * t + 1)
        u, v = rot[1:j], rot[j + 1:]
        rename = {g: g - (g > t) for g in range(gens) if g != t}

        def ren(word: Word) -> Word:
            return tuple(2 * rename[x >> 1] + (x & 1) for x in word)

        q_rels = [ren(s) for i, s in enumerate(rels) if i != with_t[0]]
        u, v = ren(u), ren(v)
        q = presentation_facts(gens - 1, q_rels, seconds, extra=False, depth=depth + 1)
        if q.get(ASPH, (None,))[0] is not True:
            continue
        nu, nv = nontrivial(u, gens - 1, q_rels), nontrivial(v, gens - 1, q_rels)
        if nu is None or nv is None:
            continue
        why = (f"HNN rule on generator {t}: vertex complex aspherical ({q[ASPH][1]}); edge words "
               f"{nu} / {nv}, so of infinite order; graph of aspherical spaces with π₁-injective "
               "edges (Hatcher Thm 1B.11, Scott–Wall 1979; not checked against the source)")
        return {ASPH: (True, why), TF: (True, f"aspherical 2-complex ({HATCHER}): {why}")}
    return {}


def cyclic_amalgam_facts(gens: int, rels: list[Word], seconds: float, depth: int) -> dict[str, Fact]:
    """Recognize attachment of an aspherical one-generator space along an injective circle.

    If a generator occurs exclusively in a relator of the form `t^k w`, the presentation
    complex glues the complex of the remaining presentation to a circle by a cylinder,
    with the ends going around `w` and the degree-`k` loop on the circle. When the base
    complex is aspherical and `w` represents a nontrivial element, both edge maps
    are π₁-injective, by torsion-freeness of the base group and k ≠ 0.
    """
    if depth > 2:
        return {}
    for t in range(gens):
        containing = [i for i, r in enumerate(rels) if any(x >> 1 == t for x in r)]
        if len(containing) != 1:
            continue
        i = containing[0]
        relator = rels[i]
        positions = [j for j, x in enumerate(relator) if x >> 1 == t]
        if len(positions) < 2 or len({relator[j] for j in positions}) != 1:
            continue
        # Rotate to start at the generator block, which may straddle the word boundary.
        starts = [j for j in positions if relator[j - 1] >> 1 != t]
        if len(starts) != 1:
            continue
        j = starts[0]
        rotated = relator[j:] + relator[:j]
        word = rotated[len(positions):]

        def rename(w: Word) -> Word:
            return tuple(x - 2 * ((x >> 1) > t) for x in w)

        base = [rename(r) for j, r in enumerate(rels) if j != i]
        facts = presentation_facts(gens - 1, base, seconds, extra=False, depth=depth + 1,
                                   mechanical=False, nielsen=0)
        if facts.get(ASPH, (None,))[0] is not True:
            continue
        why_nontrivial = nontrivial(rename(word), gens - 1, base)
        if why_nontrivial is None:
            continue
        why = f"cyclic amalgam on generator {t}: {why_nontrivial}; Hatcher, Theorem 1B.11"
        return {ASPH: (True, why), TF: (True, f"aspherical 2-complex ({HATCHER}): {why}")}
    return {}


def block_facts(gens: int, rels: list[Word], seconds: float = 3.0, depth: int = 0,
                mechanical: bool = True) -> dict[str, Fact]:
    """Asphericity of P(block) and torsion-freeness of its group; every generator occurs."""
    out: dict[str, Fact] = {}
    if len(rels) == 1:
        power = R.proper_power(rels[0])
        if power is not None:
            u, k = power
            why = f"one relator u^{k} with u ≠ 1: u has order {k} ({KMS})"
            out[TF] = (False, why)
            out[ASPH] = (False, f"torsion in π₁ ({why}; {HATCHER})")
        else:
            out[ASPH] = (True, f"one relator, not a proper power: {LYNDON}")
            out[TF] = (True, f"aspherical 2-complex ({LYNDON}; {HATCHER})")
        return out
    sc = R.small_cancellation(gens, rels)
    if sc is not None:
        out[ASPH] = (True, f"small cancellation {sc}: {HUEB}")
        out[TF] = (True, f"aspherical 2-complex ({sc}; {HATCHER})")
        return out
    hnn = hnn_facts(gens, rels, seconds, depth)
    if hnn:
        return hnn
    amalgam = cyclic_amalgam_facts(gens, rels, seconds, depth)
    if amalgam:
        return amalgam
    if not mechanical:
        return out
    facts = R.analyse_factor(gens, rels, None, seconds)
    if facts.torsion_free is None and facts.trivial is not True:
        found = torsion_search(gens, rels, seconds=2 * seconds)
        if found is not None:
            facts.set("torsion_free", False, found)
    if facts.torsion_free is False:
        why = f"torsion in π₁ ({facts.evidence['torsion_free']})"
        out[TF] = (False, why)
        out[ASPH] = (False, f"{why}; {HATCHER}")
    elif facts.torsion_free is True and facts.trivial:
        out[TF] = (True, f"trivial group ({facts.evidence['trivial']})")
    return out


def presentation_facts(gens: int, rels: Sequence[Sequence[int]], seconds: float = 3.0,
                       extra: bool = True, depth: int = 0, mechanical: bool = True,
                       nielsen: int = 2000) -> dict[str, Fact]:
    """Facts about the presentation complex P of ⟨gens | rels⟩ (reducer letters): asphericity
    and torsion-freeness of π₁(P), and with `extra` the other π₁ coordinates that an aspherical
    P gives (`finite_t0_reduce.sc_group_facts`)."""
    rels = [R.cyclic_reduce(tuple(r)) for r in rels]
    out: dict[str, Fact] = {}
    # Small cancellation on the whole presentation, before any Tietze move.
    if rels and all(rels):
        sc = R.small_cancellation(gens, rels)
        if sc is not None:
            out[ASPH] = (True, f"small cancellation {sc} of the presentation: {HUEB}")
            out[TF] = (True, f"aspherical 2-complex ({sc}; {HATCHER})")
            if extra:
                for c, v, why in R.sc_group_facts(gens, rels):
                    out.setdefault(c, (v, f"aspherical presentation complex: {why}"))
            return out
    tz = R.tietze_simplify(gens, rels)
    blocks, free_rank = _blocks(tz.gens, tz.rels)
    per = [block_facts(g, rs, seconds, depth, mechanical) for g, rs in blocks]
    tfs = [f.get(TF, (None,))[0] for f in per]
    asphs = [f.get(ASPH, (None,))[0] for f in per]
    note = (f"Tietze: {tz.gens} generators, {len(tz.rels)} relators, {tz.dropped} dropped; "
            f"{len(blocks)} free factor(s) and free rank {free_rank}")
    if any(t is False for t in tfs):
        i = tfs.index(False)
        out[TF] = (False, f"{per[i][TF][1]} in a free factor ({note})")
    elif all(t is True for t in tfs):
        factors = "; ".join(f[TF][1] for f in per)
        out[TF] = (True, f"free product of torsion-free groups ({note}; {factors})"
                         if per else f"free group ({note})")
    if tz.dropped > 0:
        out[ASPH] = (False, f"P ≃ P′ ∨ S² ({note}): S² is a retract, π₂ ≠ 0")
    elif out.get(TF, (None,))[0] is False:
        out[ASPH] = (False, f"torsion in π₁; {HATCHER}")
    elif any(a is False for a in asphs):
        out[ASPH] = (False, f"a wedge summand is not aspherical and is a retract ({note})")
    elif all(a is True for a in asphs):
        factors = "; ".join(f[ASPH][1] for f in per)
        out[ASPH] = (True, f"a wedge of aspherical complexes and circles is aspherical "
                           f"(Hatcher §1.B; {note}; {factors})")
    if nielsen and depth == 0 and gens <= 4 and sum(map(len, rels)) <= 60 and \
            (ASPH not in out or TF not in out):
        found = nielsen_search(gens, rels, nielsen)
        if found is not None:
            moves, image, got = found
            for c, (v, why) in got.items():
                if c in (ASPH, TF):
                    out.setdefault(c, (v, f"after the free-group automorphism {moves} (P ≃ the "
                                          f"presentation complex of the image {image}): {why}"))
    if extra and out.get(ASPH, (None,))[0] is True:
        for c, v, why in R.sc_group_facts(tz.gens, tz.rels):
            out.setdefault(c, (v, f"aspherical presentation complex ({note}): {why}"))
    return out


def _nielsen_moves(gens: int):
    """Elementary Nielsen automorphisms: x_i ↦ x_i x_j^e or x_j^e x_i (i ≠ j, e = ±1)."""
    for i in range(gens):
        for j in range(gens):
            if i == j:
                continue
            for e in (0, 1):
                for side in ("R", "L"):
                    yield i, j, e, side


def _apply(word: Word, move) -> Word:
    i, j, e, side = move
    yj = 2 * j + e
    out: list[int] = []
    for x in word:
        if x >> 1 != i:
            out.append(x)
            continue
        img = [2 * i, yj] if side == "R" else [yj, 2 * i]
        if x & 1:
            img = [y ^ 1 for y in reversed(img)]
        out.extend(img)
    return R.cyclic_reduce(R.free_reduce(out))


def nielsen_search(gens: int, rels: Sequence[Word], budget: int = 2000):
    """Breadth-first search over images of the presentation under products of elementary Nielsen
    automorphisms φ of the free group (total length at most the original + 4), returning
    (moves, image, facts) for the first image whose cheap rules (Tietze, one relator, small
    cancellation, HNN; no group enumeration) settle asphericity or torsion-freeness.

    Justification: realise φ by a homotopy equivalence f of the wedge of circles W; attaching
    2-cells along f∘r and along a loop homotopic to it give homotopy equivalent complexes, and
    attaching along f∘r gives a complex homotopy equivalent to attaching along r (f is a
    homotopy equivalence; Hatcher Prop. 0.18 and the gluing lemma; not checked against the
    source). So P(X | R) ≃ P(X | φ(R)) and the rules transfer."""
    start = tuple(R.cyclic_reduce(tuple(r)) for r in rels)
    limit = sum(map(len, start)) + 4
    seen = {tuple(sorted(R.cyclic_key(r) for r in start))}
    frontier = [(start, [])]
    count = 0
    while frontier and count < budget:
        nxt = []
        for state, moves in frontier:
            for mv in _nielsen_moves(gens):
                image = tuple(_apply(r, mv) for r in state)
                if sum(map(len, image)) > limit:
                    continue
                key = tuple(sorted(R.cyclic_key(r) for r in image))
                if key in seen:
                    continue
                seen.add(key)
                count += 1
                path = moves + [mv]
                got = presentation_facts(gens, image, extra=False, depth=1, mechanical=False,
                                         nielsen=0)
                if ASPH not in got or TF not in got:
                    tz = R.tietze_simplify(gens, image)
                    shorter = R.shorten_by_relator_products(tz)
                    if shorter != tz:
                        reduced = presentation_facts(shorter.gens, shorter.rels, extra=False,
                                                     depth=1, mechanical=False, nielsen=0)
                        if shorter.dropped:
                            reduced[ASPH] = (False, "a sphere summand after removing a redundant relator")
                        for c, (v, why) in reduced.items():
                            got.setdefault(c, (v, f"after shortening by relator products: {why}"))
                if ASPH in got or TF in got:
                    return path, [list(r) for r in image], got
                nxt.append((image, path))
                if count >= budget:
                    break
            if count >= budget:
                break
        nxt.sort(key=lambda t: sum(map(len, t[0])))
        frontier = nxt
    return None


# ---------------------------------------------------------------- posets without a recipe

def weak_core(down: Order) -> Order:
    up = upper_sets(down)
    beat = R.beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
    weak = R.weak_core_mask(beat, down, up, linear=True)
    return R.canonical(R.restrict(down, weak)).down


def poset_rules(down: Order, max_roots: int = 5, seconds: float = 3.0) -> dict[str, Fact]:
    """Rules on a connected poset alone (no recipe), via the edge-path presentation of its weak
    core for several spanning-tree roots."""
    import finite_t0_pi1_certificates as pc

    if not down or len(R.components(down)) != 1:
        return {}
    core = weak_core(down)
    h = R.height(core)
    n = len(core)
    if n == 1:
        return {ASPH: (True, "contractible"), TF: (True, "contractible")}
    if h <= 1:
        return {ASPH: (True, "the weak core's order complex is a graph"),
                TF: (True, "free π₁ (the weak core's order complex is a graph)")}
    roots = [0] + sorted({n - 1, n // 2, n // 3, (2 * n) // 3} - {0})
    out: dict[str, Fact] = {}
    for root in roots[:max_roots]:
        pres = pc.edge_pres(core, pc.bfs_tree(core, root))
        got = presentation_facts(pres.gens, pres.rels, seconds, extra=h <= 2)
        if h > 2:
            got.pop(ASPH, None)
            if got.get(TF, (None,))[0] is False:
                got[ASPH] = (False, f"torsion in π₁; {HATCHER}")
        for c, (v, why) in got.items():
            out.setdefault(c, (v, f"weak core ({n} points, height {h}), edge-path presentation "
                                  f"from root {root}: {why}"))
        if ASPH in out and TF in out:
            break
    return out


# ---------------------------------------------------------------- recipes

def _mix_at(index: int, stats_path: Path | None = None) -> dict[str, float]:
    stats = json.loads((stats_path or R.STUDY / "RAND-stats.json").read_text())
    mix = None
    for h in stats["mix_history"]:
        if h["from_index"] <= index:
            mix = h["mix"]
    return mix


def replay(origin: dict, mix: dict | None = None):
    """Replay a sampler draw, recording the pieces: returns (name, poset, params, pieces) with
    pieces a list of (piece name, piece poset, generator params or None)."""
    import finite_t0_random as T

    mix = mix or origin.get("mix") or _mix_at(origin["index"])
    gens_orig = dict(T.GENERATORS)
    piece_orig = T.small_piece
    calls: list = []
    pieces: list = []

    def wrap(name):
        def g(rng, max_points=200):
            if name == "combo":
                pieces.clear()
            down, params = gens_orig[name](rng, max_points)
            calls.append((name, params))
            return down, params
        return g

    def small_piece(rng: random.Random, limit: int = 40):
        start = len(calls)
        down, name = piece_orig(rng, limit)
        made = calls[start:]
        params = made[-1][1] if made and made[-1][0] == name else None
        pieces.append((name, down, params))
        return down, name

    T.GENERATORS.update({k: wrap(k) for k in gens_orig})
    T.small_piece = small_piece
    try:
        name, down, params, _ = T.draw(origin["index"], origin["seed"], mix,
                                       origin.get("min_points", 10), origin.get("max_points", 200))
    finally:
        T.GENERATORS.update(gens_orig)
        T.small_piece = piece_orig
    return name, down, params, pieces


def _cores(down: Order) -> dict[str, Order]:
    import finite_t0_random as T
    return {"beat-core": T.beat_core(down), "weak-core": T.weak_core(down), "raw": down}


def _digest(down: Order) -> str:
    return R.canonical(down).digest


def _is_core_of(piece: Order, down: Order) -> bool:
    d = _digest(piece)
    return any(_digest(c) == d for c in _cores(down).values())


def piece_facts(name: str, piece: Order, params: dict | None, ev=None) -> dict[str, Fact]:
    """Facts about a connected piece of a combo: presentation pieces by their presentation
    (after checking the piece is a core of the complex), every piece by `poset_rules` and the
    reducer's component profile."""
    import finite_poset_constructions as fc

    out: dict[str, Fact] = {}
    if name == "presentation" and params is not None:
        built = fc.presentation_complex(params["gens"], params["relators"])
        if _is_core_of(piece, built):
            rels = [letters(r) for r in params["relators"]]
            for c, v in presentation_facts(params["gens"], rels).items():
                out.setdefault(c, (v[0], f"presentation piece {params}: {v[1]}"))
    for c, v in poset_rules(piece).items():
        out.setdefault(c, v)
    if ev is not None and (ASPH not in out or TF not in out):
        pr = ev.profile(piece)
        ev.profile_homology(pr)
        try:
            ev.profile_pi1(pr)
            ev.profile_small_cancellation(pr)
        except R.Timeout:
            pass
        for c in R.PI1_COORDS + (ASPH,):
            if c in pr.facts:
                out.setdefault(c, (pr.facts[c][0], f"reducer profile: {pr.facts[c][1]}"))
    return out


def _evaluator():
    return R.Evaluator(R.load_allowed(), {}, R.CoreIndex(), R.Settings(group_seconds=3.0))


def recipe_rules(down: Order, origin: dict, digest: str | None = None,
                 mix: dict | None = None) -> dict[str, Fact]:
    """Rules from the sample's recorded construction; {} unless the replay matches."""
    import finite_poset_constructions as fc
    import finite_t0_random as T

    if origin.get("generator") == "presentation":
        name, params, pieces = "presentation", origin["params"], []
        built = fc.presentation_complex(params["gens"], params["relators"])
    elif origin.get("generator") == "combo":
        name, built, params, pieces = replay(origin, mix)
    else:
        return {}
    if params != origin.get("params"):
        return {}
    cand = _cores(built).get(origin.get("candidate", "beat-core"))
    if cand is None:
        return {}
    digest = digest or _digest(down)
    if _digest(cand) != digest or _digest(down) != digest:
        return {}
    where = f"{name} sample {origin['seed']}:{origin['index']} ({origin.get('candidate')}, digest checked)"
    if name == "presentation":
        rels = [letters(r) for r in params["relators"]]
        got = presentation_facts(params["gens"], rels)
        return {c: (v, f"{where}; presentation complex of {params}: {why}")
                for c, (v, why) in got.items()}
    if name != "combo" or params["op"] not in ("product", "wedge") or len(pieces) != 2:
        return {}
    (na, a, pa), (nb, b, pb) = pieces
    if nb != params["pieces"][1] and params["pieces"][1] == "circle-4":
        nb, b, pb = "circle-4", fc.CIRCLE_4, None     # gen_combo's fallback for large products
    if (na, nb) != tuple(params["pieces"]):
        return {}
    if not (T.is_connected(a) and T.is_connected(b)):
        return {}
    base = fc.product_posets(a, b) if params["op"] == "product" else \
        fc.wedge_posets(fc.relabel(a), fc.relabel(b))
    bc = _digest(T.beat_core(built))
    if bc not in (_digest(T.beat_core(base)), _digest(T.beat_core(T.dual(base)))):
        return {}
    ev = _evaluator()
    fa, fb = piece_facts(na, a, pa, ev), piece_facts(nb, b, pb, ev)
    out: dict[str, Fact] = {}
    op = params["op"]
    for c in (ASPH, TF):
        va, vb = fa.get(c, (None,))[0], fb.get(c, (None,))[0]
        if va is False or vb is False:
            bad = fa if va is False else fb
            out[c] = (False, f"{where}; {op} with a factor where it fails ({bad[c][1]})")
        elif va is True and vb is True:
            why = ("πₙ(A × B) = πₙA ⊕ πₙB" if op == "product" and c == ASPH else
                   "π₁(A × B) = π₁A × π₁B" if op == "product" else
                   "a wedge of aspherical spaces is aspherical (Hatcher §1.B, not checked "
                   "against the source)" if c == ASPH else
                   "π₁ = π₁A ∗ π₁B (Lyndon–Schupp IV.1.6, not checked against the source)")
            out[c] = (True, f"{where}; {op} of {na} and {nb}, both {c}: {why} "
                            f"[{fa[c][1]} | {fb[c][1]}]")
    if out.get(TF, (None,))[0] is False and ASPH not in out:
        out[ASPH] = (False, f"torsion in π₁; {HATCHER}")
    return out


def rules(down: Order, origin: dict | None = None, digest: str | None = None,
          max_roots: int = 3, seconds: float = 1.0) -> dict[str, Fact]:
    """All rules: the recipe first when there is one, then the poset alone."""
    out: dict[str, Fact] = {}
    if origin is not None:
        try:
            out.update(recipe_rules(down, origin, digest))
        except Exception as e:  # a recipe that cannot be replayed gives nothing
            out = {}
    if ASPH in out and TF in out:
        return out
    for c, v in poset_rules(down, max_roots, seconds).items():
        if c in out and out[c][0] is not None and out[c][0] != v[0]:
            raise AssertionError(f"contradiction on {c}: {out[c]} vs {v}")
        out.setdefault(c, v)
    return out


# ---------------------------------------------------------------- the pending pools

def _entries(found_origins: dict | None = None) -> list[dict]:
    """Every distinct pending candidate of RAND-pending.json and RAND-resolved.json
    (`still_pending`), with its poset when it can be recovered."""
    import finite_t0_random as T
    from finite_poset_search import PROPERTIES

    W = R.STUDY
    pend = json.loads((W / "RAND-pending.json").read_text())["rows"]
    res = json.loads((W / "RAND-resolved.json").read_text()).get("still_pending", {})
    out: dict[str, dict] = {}
    for row, es in pend.items():
        for e in es:
            if e["digest"] in R.DEFERRED_DIGESTS:
                continue
            ent = out.setdefault(e["digest"], {
                "digest": e["digest"], "n": e["n"], "rows": set(), "unknown": e["unknown"],
                "established": {c: v[0] for c, v in e["established"].items()},
                "origin": e["origin"], "covers": e["covers"], "files": set()})
            ent["rows"].add(row)
            ent["files"].add("RAND-pending")
    for dg, e in res.items():
        if dg in R.DEFERRED_DIGESTS:
            continue
        ent = out.get(dg)
        if ent is None:
            rows = e["rows"]
            est = {p: rows[0][i] == "1" for i, p in enumerate(PROPERTIES) if p not in e["unknown"]}
            assert all(all((r[i] == "1") == est[p] for i, p in enumerate(PROPERTIES) if p in est)
                       for r in rows)
            ent = out[dg] = {"digest": dg, "n": e["n"], "rows": set(), "unknown": e["unknown"],
                             "established": est, "origin": (found_origins or {}).get(dg),
                             "covers": None, "files": set()}
        ent["rows"].update(e["rows"])
        ent["files"].add("RAND-resolved")
    for ent in out.values():
        if ent["covers"] is not None:
            ent["down"] = R.from_covers(ent["n"], ent["covers"])
        elif ent["origin"] is not None:
            _, built, _, _ = replay(ent["origin"])
            ent["down"] = _cores(built)[ent["origin"]["candidate"]]
        else:
            ent["down"] = None
    return sorted(out.values(), key=lambda e: (e["n"], e["digest"]))


def find_origins(digests: dict[str, int], stats_path: Path | None = None) -> dict[str, dict]:
    """Recover the sampler origin of candidates known only by digest and size, by replaying
    the presentation and combo draws of the run (seed 1)."""
    import finite_t0_random as T

    stats = json.loads((stats_path or R.STUDY / "RAND-stats.json").read_text())
    hist = stats["mix_history"]
    sizes = set(digests.values())
    found: dict[str, dict] = {}
    for index in range(int(stats["next_index"])):
        mix = [h["mix"] for h in hist if h["from_index"] <= index][-1]
        rng = random.Random(f"1:{index}")
        names = sorted(k for k, v in mix.items() if v > 0)
        if rng.choices(names, weights=[mix[k] for k in names])[0] not in ("presentation", "combo"):
            continue
        name, down, params, _ = T.draw(index, 1, mix)
        if not 10 <= len(down) <= 200:
            continue
        for kind, c in _cores(down).items():
            if len(c) in sizes:
                dg = _digest(c)
                if dg in digests and dg not in found:
                    found[dg] = {"generator": name, "index": index, "seed": 1, "candidate": kind,
                                 "params": params}
        if len(found) == len(digests):
            break
    return found


class CpuBudget(BaseException):
    pass


def _cpu_out(signum, frame):
    raise CpuBudget()


def run_pending(out_path: Path, origins_path: Path | None = None, cpu_budget: float = 60.0) -> dict:
    import finite_t0_random as T
    from finite_poset_search import PROPERTIES

    W = R.STUDY
    found = json.loads(origins_path.read_text()) if origins_path and origins_path.exists() else None
    if found is None:
        res = json.loads((W / "RAND-resolved.json").read_text()).get("still_pending", {})
        pend = json.loads((W / "RAND-pending.json").read_text())["rows"]
        have = {e["digest"] for es in pend.values() for e in es}
        found = find_origins({
            d: e["n"] for d, e in res.items() if d not in have and d not in R.DEFERRED_DIGESTS
        })
    allowed = R.load_allowed()
    best_key, best_n = T.load_best()
    results = []
    for ent in _entries(found):
        rec = {"digest": ent["digest"], "n": ent["n"], "pending_rows": sorted(ent["rows"]),
               "files": sorted(ent["files"]), "unknown": ent["unknown"], "origin": ent["origin"],
               "settled": {}, "still_unknown": None}
        if ent["down"] is None:
            rec["note"] = "no poset or origin recovered"
            results.append(rec)
            continue
        t0 = time.time()
        signal.signal(signal.SIGVTALRM, _cpu_out)
        signal.setitimer(signal.ITIMER_VIRTUAL, cpu_budget)
        try:
            got = rules(ent["down"], ent["origin"], ent["digest"])
        except CpuBudget:
            got = {}
            rec["note"] = f"CPU budget of {cpu_budget:g}s exhausted"
        finally:
            signal.setitimer(signal.ITIMER_VIRTUAL, 0)
        print(ent["n"], ent["digest"][:10], {c: v for c, (v, _) in got.items()},
              f"{time.time() - t0:.1f}s", flush=True)
        est = dict(ent["established"])
        for c in ent["unknown"]:
            if c in got:
                rec["settled"][c] = list(got[c])
                est[c] = got[c][0]
        for c, (v, why) in got.items():
            if c in ent["established"] and ent["established"][c] != v:
                rec.setdefault("contradictions", []).append([c, ent["established"][c], v, why])
        known = vals = 0
        for c, v in est.items():
            known |= 1 << R.INDEX[c]
            vals |= int(v) << R.INDEX[c]
        consistent = [r for r in allowed if not (r ^ vals) & known]
        rec["still_unknown"] = [c for c in PROPERTIES if c not in est]
        rec["consistent_rows"] = [R.row_string(r) for r in consistent]
        if len(consistent) == 1:
            r = consistent[0]
            row = R.row_string(r)
            canon = R.canonical(ent["down"])
            rec["realises"] = row
            rec["best_n"] = best_n.get(r)
            rec["beats_best"] = canon.key < best_key.get(r, R.NO_WITNESS)
            rec["realises_pending_row"] = row in ent["rows"]
        results.append(rec)
    summary = {
        "candidates": len(results),
        "with_settled_coordinate": sum(1 for r in results if r["settled"]),
        "fully_decided": sum(1 for r in results if "realises" in r),
        "realise_pending_row": sum(1 for r in results if r.get("realises_pending_row")),
        "beat_best": sum(1 for r in results if r.get("beats_best")),
    }
    data = {"summary": summary, "candidates": results}
    tmp = out_path.with_suffix(".tmp")
    tmp.write_text(json.dumps(data, indent=1, ensure_ascii=False))
    tmp.replace(out_path)
    return data


def main() -> None:
    import argparse
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("pending", help="run the rules over the sampler's pending candidates")
    s.add_argument("-o", "--out", default=str(R.STUDY / "PEND-aspherical-results.json"))
    s.add_argument("--origins", default=None, help="JSON digest -> origin (else recovered by replay)")
    args = p.parse_args()
    if args.cmd == "pending":
        data = run_pending(Path(args.out), Path(args.origins) if args.origins else None)
        print(json.dumps(data["summary"]))


if __name__ == "__main__":
    main()
