"""Kernel-checkable presentations of the fundamental groups of finite T0 spaces.

For a finite poset (a `Code`: down masks along a linear extension), this tool computes the
edge-path presentation of its fundamental group exactly as the Lean definition
`Pi1Cert.edgePres` of `lean/TopologyByExample/Wip/FiniteT0FullPi1CertBridge.lean` does (generators
the strictly comparable pairs, relators the chains a < b < c and the edges of a BFS spanning tree
of the comparability graph), simplifies it by Tietze moves to a small target presentation, and
emits:

* the tree datum (`Pi1Cert.TreeData`) and the literal presentation;
* a derivation over the edge-path presentation: every lemma is a product of conjugates of
  relators and earlier lemmas (`GroupCert.Derivation`);
* a Tietze certificate (`GroupCert.Tietze`, both directions with derivations) to the target;
* certificates of the target's properties, from `finite_t0_group_certificates.py` (parcel D);
* the four fundamental-group coordinates of the space (`Pi1Cert.Pi1Values.Agrees`).

The elimination keeps a lemma for each step: eliminating `s` from a current relator `u s v`
records `s = e(s) := u⁻¹ v⁻¹` with the lemma `s e(s)⁻¹` (a conjugate of the relator), and
substituting `e(s)` into another current relator gives a new current relator, a product of
conjugates of the old one and of that lemma (telescoping). At the end every generator has a
normal form `full(s)` in the kept generators, with a lemma `s full(s)⁻¹`.

The target is either given (a presentation of parcel D, matched up to renumbering and
inverting generators and up to cyclic permutation and inversion of relators) or the simplified
presentation itself.

Usage: uv run tools/finite_t0_pi1_certificates.py [--out FILE] [--check] [--summary]
"""

from __future__ import annotations

import argparse
import itertools
import textwrap
import sys
import time
from dataclasses import dataclass, field
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import finite_t0_group_certificates as gc  # noqa: E402

Word = tuple[int, ...]
Factor = tuple[Word, int, bool]
Order = tuple[int, ...]


# ---------------------------------------------------------------------------
# The edge-path presentation (mirrors `Pi1Cert` in Lean exactly)


def ltb(order: Order, a: int, b: int) -> bool:
    return a < b and bool(order[b] >> a & 1)


def edge_list(order: Order) -> list[tuple[int, int]]:
    n = len(order)
    return [(a, b) for b in range(n) for a in range(b) if ltb(order, a, b)]


@dataclass
class TreeData:
    root: int
    parent: list[int]
    depth: list[int]


def bfs_tree(order: Order, root: int = 0) -> TreeData:
    """A BFS spanning tree of the comparability graph; raises if the poset is disconnected."""
    n = len(order)
    parent = [0] * n
    depth = [-1] * n
    depth[root] = 0
    queue = [root]
    for v in queue:
        for w in range(n):
            if depth[w] < 0 and (ltb(order, v, w) or ltb(order, w, v)):
                depth[w] = depth[v] + 1
                parent[w] = v
                queue.append(w)
    if min(depth) < 0:
        raise ValueError("the poset is not connected")
    return TreeData(root, parent, depth)


def check_tree(order: Order, t: TreeData) -> bool:
    n = len(order)
    if not t.root < n:
        return False
    for v in range(n):
        if v == t.root:
            continue
        p = t.parent[v] if v < len(t.parent) else 0
        dp = t.depth[p] if p < len(t.depth) else 0
        dv = t.depth[v] if v < len(t.depth) else 0
        if not ((ltb(order, p, v) or ltb(order, v, p)) and dp < dv):
            return False
    return True


def edge_pres(order: Order, t: TreeData) -> gc.Pres:
    n = len(order)
    edges = edge_list(order)
    idx = {e: i for i, e in enumerate(edges)}
    rels: list[Word] = []
    for a, b in edges:
        for z in range(n):
            if ltb(order, b, z):
                rels.append((2 * idx[a, b], 2 * idx[b, z], 2 * idx[a, z] + 1))
    for v in range(n):
        if v != t.root:
            p = t.parent[v]
            rels.append((2 * idx[p, v],) if ltb(order, p, v) else (2 * idx[v, p],))
    return gc.Pres(len(edges), rels)


# ---------------------------------------------------------------------------
# Word helpers


inv_letter = gc.inv_letter
inv_word = gc.inv_word
free_reduce = gc.free_reduce


def cyclic_reduce(w: Word) -> tuple[Word, Word]:
    """`(cr, x)` with `w = x cr x⁻¹` freely and `cr` cyclically reduced (w freely reduced)."""
    w = free_reduce(w)
    k = 0
    while 2 * k + 1 < len(w) and w[k] == inv_letter(w[len(w) - 1 - k]):
        k += 1
    return w[k:len(w) - k], w[:k]


def conj_factors(c: Word, fs: list[Factor]) -> list[Factor]:
    """Factors of `c F c⁻¹` from factors of `F`."""
    return [(free_reduce(tuple(c) + tuple(conj)), src, neg) for conj, src, neg in fs]


def telescope(w: Word, images: dict[int, tuple[Word, int]]) -> list[Factor]:
    """Factors of `w f(w)⁻¹`, where `f` sends generator `g` to `images[g][0]` (others fixed)
    and `images[g][1]` is a table entry for `g f(g)⁻¹`."""
    fs: list[Factor] = []
    prefix: list[int] = []
    for l in w:
        g = l // 2
        if g in images:
            img, lem = images[g]
            if l % 2 == 0:
                fs.append((tuple(prefix), lem, False))
                for x in img:
                    gc.push(prefix, x)
            else:
                fs.append((free_reduce(tuple(prefix) + (l,)), lem, True))
                for x in inv_word(img):
                    gc.push(prefix, x)
        else:
            gc.push(prefix, l)
    return fs


def substitute(w: Word, images: dict[int, Word]) -> Word:
    out: list[int] = []
    for l in w:
        g = l // 2
        if g in images:
            for x in (images[g] if l % 2 == 0 else inv_word(images[g])):
                gc.push(out, x)
        else:
            gc.push(out, l)
    return tuple(out)


# ---------------------------------------------------------------------------
# Tietze elimination with lemmas


@dataclass
class Simplified:
    pres: gc.Pres
    deriv: gc.Derivation
    kept: list[int]                       # kept generators of `pres`
    full: dict[int, Word]                 # normal form of every generator (P letters)
    full_lemma: dict[int, int]            # table entry for `s full(s)⁻¹` (eliminated s)
    final: list[Word]                     # free reduction of full(r) for each relator r
    stats: dict = field(default_factory=dict)


def simplify(p: gc.Pres) -> Simplified:
    d = gc.Derivation(p)
    table = d.table()
    cur: dict[int, tuple[Word, int]] = {}
    for i, r in enumerate(p.rels):
        w = free_reduce(r)
        if w != tuple(r):
            k = d.add_lemma(w, [((), i, False)])
        else:
            k = i
        if w:
            cur[i] = (w, k)
    elim: dict[int, tuple[Word, int]] = {}    # s -> (e(s), lemma s e(s)^-1)
    order: list[int] = []

    def lemma(target: Word, fs: list[Factor]) -> int:
        return d.add_lemma(target, fs)

    def word_of(k: int) -> Word:
        return d.table()[k] if k >= len(p.rels) else tuple(p.rels[k])

    while True:
        best = None
        for key, (w, k) in cur.items():
            counts: dict[int, int] = {}
            for l in w:
                counts[l // 2] = counts.get(l // 2, 0) + 1
            once = [g for g, c in counts.items() if c == 1]
            if once and (best is None or len(w) < best[0]):
                best = (len(w), key, max(once))
                if len(w) == 1:
                    break
        if best is None:
            break
        _, key, s = best
        w, k = cur.pop(key)
        pos = next(i for i, l in enumerate(w) if l // 2 == s)
        u, v = w[:pos], w[pos + 1:]
        if w[pos] % 2 == 0:
            e = free_reduce(inv_word(u) + inv_word(v))
            fs = [(inv_word(u), k, False)]
        else:
            e = free_reduce(v + u)
            fs = [(v, k, True)]
        target = (2 * s,) + inv_word(e)
        lem = k if (target == word_of(k)) else lemma(target, fs)
        elim[s] = (e, lem)
        order.append(s)
        for key2 in list(cur):
            w2, k2 = cur[key2]
            if not any(l // 2 == s for l in w2):
                continue
            new = substitute(w2, {s: e})
            fs2 = gc.inverse_factors(telescope(w2, {s: (e, lem)})) + [((), k2, False)]
            cr, x = cyclic_reduce(new)
            if not cr:
                del cur[key2]
                continue
            # cr = x⁻¹ new x
            fs2 = conj_factors(inv_word(x), fs2)
            cur[key2] = (cr, lemma(cr, fs2))
    kept = [g for g in range(p.gens) if g not in elim]
    full: dict[int, Word] = {g: (2 * g,) for g in kept}
    full_lemma: dict[int, int] = {}
    for s in reversed(order):
        e, lem = elim[s]
        f = substitute(e, {g: full[g] for g in full_lemma})
        full[s] = f
        tele = telescope(e, {g: (full[g], full_lemma[g]) for g in full_lemma})
        if not tele:
            full_lemma[s] = lem
        else:
            full_lemma[s] = lemma((2 * s,) + inv_word(f), [((), lem, False)] + tele)
    images = {g: full[g] for g in full_lemma}
    final = [substitute(r, images) for r in p.rels]
    return Simplified(p, d, kept, full, full_lemma, final,
                      {"eliminated": len(order), "lemmas": len(d.lemma_targets),
                       "max_full": max((len(w) for w in full.values()), default=0)})


def full_factors(sim: Simplified, i: int) -> list[Factor]:
    """Factors of (the free reduction of) full(r_i) over the derivation of P."""
    r = tuple(sim.pres.rels[i])
    tele = telescope(r, {g: (sim.full[g], sim.full_lemma[g]) for g in sim.full_lemma})
    return gc.inverse_factors(tele) + [((), i, False)]


def raw_relators(sim: Simplified) -> list[Word]:
    """The distinct (up to cyclic permutation and inversion) nontrivial cyclic reductions."""
    out: list[Word] = []
    for w in sim.final:
        cr, _ = cyclic_reduce(w)
        if cr and match_word(cr, out) is None:
            out.append(cr)
    return out


def match_word(w: Word, rels: list[Word]) -> Factor | None:
    """A factor `(c, j, neg)` with `w = c rels[j]^(±1) c⁻¹` freely, by cyclic permutation (the
    relators need not be reduced)."""
    cr, x = cyclic_reduce(w)
    if not cr:
        return None
    for j, q0 in enumerate(rels):
        q, y = cyclic_reduce(q0)       # q0 = y q y⁻¹
        if len(q) != len(cr):
            continue
        for neg in (False, True):
            qq = inv_word(q) if neg else tuple(q)
            for k in range(len(qq)):
                if qq[k:] + qq[:k] == cr:
                    # cr = qq[:k]⁻¹ qq qq[:k] and qq = y⁻¹ q0^(±1) y
                    return (free_reduce(x + inv_word(qq[:k]) + inv_word(y)), j, neg)
    return None


# ---------------------------------------------------------------------------
# Target matching and the Tietze certificate


@dataclass
class Tietze:
    fwd: list[Word]
    bwd: list[Word]
    fwd_rels: list[list[Factor]]     # over the target's relators (trivial derivation)
    bwd_rels: list[list[Factor]]     # over the derivation of P
    fwd_back: list[list[Factor]]     # over the derivation of P
    bwd_back: list[list[Factor]]     # over the target's relators


def letter_map(sim: Simplified, perm: tuple[int, ...], signs: tuple[int, ...]) -> dict[int, int]:
    """P letter of a kept generator -> target letter."""
    m = {}
    for i, g in enumerate(sim.kept):
        t = 2 * perm[i] + signs[i]
        m[2 * g] = t
        m[2 * g + 1] = inv_letter(t)
    return m


def map_word(w: Word, m: dict[int, int]) -> Word:
    return tuple(m[l] for l in w)


def find_matching(sim: Simplified, target: gc.Pres) -> dict[int, int] | None:
    raw = raw_relators(sim)
    k = len(sim.kept)
    if k != target.gens:
        return None
    tr = [cyclic_reduce(free_reduce(q))[0] for q in target.rels]
    for perm in itertools.permutations(range(k)):
        for signs in itertools.product((0, 1), repeat=k):
            m = letter_map(sim, perm, signs)
            mapped = [map_word(w, m) for w in raw]
            if all(match_word(w, tr) is not None for w in mapped) and \
                    all(match_word(q, mapped) is not None for q in tr):
                return m
    return None


def tietze(sim: Simplified, target: gc.Pres, m: dict[int, int]) -> tuple[Tietze, list[list[Factor]]]:
    """The Tietze certificate; also returns the claims made over the derivation of P."""
    p = sim.pres
    minv = {v: k for k, v in m.items()}
    fwd = [map_word(sim.full[s], m) for s in range(p.gens)]
    bwd = [(minv[2 * j],) for j in range(target.gens)]
    fwd_rels = []
    for r in p.rels:
        w = free_reduce(gc.subst(fwd, r))
        if not w:
            fwd_rels.append([])
            continue
        f = match_word(w, [tuple(q) for q in target.rels])
        assert f is not None, w
        fwd_rels.append([f])
    finals = [(i, cyclic_reduce(w)) for i, w in enumerate(sim.final)]
    bwd_rels = []
    for q in target.rels:
        w = free_reduce(gc.subst(bwd, q))
        found = None
        for i, (cr, x) in finals:
            if cr:
                f = match_word(w, [cr])
                if f is not None:
                    found = (i, x, f)
                    break
        assert found is not None, q
        i, x, (c, _, neg) = found
        fs = conj_factors(inv_word(x), full_factors(sim, i))     # factors of cr
        if neg:
            fs = gc.inverse_factors(fs)
        bwd_rels.append(conj_factors(c, fs))
    fwd_back = [[((), sim.full_lemma[s], True)] if s in sim.full_lemma else []
                for s in range(p.gens)]
    bwd_back = [[] for _ in range(target.gens)]
    return Tietze(fwd, bwd, fwd_rels, bwd_rels, fwd_back, bwd_back), bwd_rels + fwd_back


def check_tietze(dp: gc.Derivation, target: gc.Pres, t: Tietze) -> bool:
    """Mirror of `Tietze.check` with the trivial derivation of the target."""
    p = dp.pres
    tp, tq = dp.table(), [tuple(r) for r in target.rels]

    def rels_ok(src: gc.Pres, table, imgs, cl) -> bool:
        return len(imgs) == src.gens and len(cl) == len(src.rels) and all(
            gc.derives(table, len(table), fs, gc.subst(imgs, r)) for r, fs in zip(src.rels, cl))

    def back_ok(src: gc.Pres, table, f, b, cl) -> bool:
        return len(cl) == src.gens and all(
            gc.derives(table, len(table), cl[s], gc.subst(b, f[s]) + (2 * s + 1,))
            for s in range(src.gens))

    return (rels_ok(p, tq, t.fwd, t.fwd_rels) and rels_ok(target, tp, t.bwd, t.bwd_rels) and
            back_ok(p, tp, t.fwd, t.bwd, t.fwd_back) and back_ok(target, tq, t.bwd, t.fwd, t.bwd_back))


# ---------------------------------------------------------------------------
# Models and targets


def build_model(term) -> Order:
    """A construction term of `finite_poset_constructions.py`, or a tuple of down masks."""
    if isinstance(term, tuple):
        return term
    import finite_poset_constructions as fc
    return fc.build(term)


def core(order: Order) -> Order:
    """The beat-point core (Stong); π₁ is a homotopy invariant."""
    from finite_t0_certificates import core as core_
    return core_(order)


def letters(rels: list[list[int]]) -> list[Word]:
    """Convert the construction tool's letters ±(i + 1) to certificate letters."""
    return [tuple(2 * (abs(x) - 1) + (x < 0) for x in r) for r in rels]


def construction_presentation(name: str) -> gc.Pres:
    import finite_poset_constructions as fc
    gens, rels = fc.PRESENTATIONS[name][:2]
    return gc.Pres(gens, letters(rels))


@dataclass
class Target:
    """A target presentation: a Lean name (existing, or emitted here when `own` is set), and
    proofs of the four group facts (`{dc}`: the check of the target's relator-only
    derivation)."""
    lean: str
    pres: gc.Pres
    values: tuple[bool, bool, bool, bool] | tuple[()]   # trivial, abelian, finite, torsion-free
    facts: tuple[str, str, str, str] | tuple[()]
    own: bool = False
    torsion: tuple[Word, int] | None = None


def _no(t: str) -> str:
    return f"iff_of_false ({t}) Bool.false_ne_true"


def _yes(t: str) -> str:
    return f"iff_of_true ({t}) rfl"


def _infinite(name: str) -> tuple[str, str]:
    return (_no(f"not_subsingleton_of_infinite {name}"), _no(f"not_finite_of_infinite {name}"))


def targets() -> dict[str, Target]:
    P = gc.Pres
    t: dict[str, Target] = {}
    sc, fin = _infinite("free1_infinite")
    t["free1"] = Target("free1", P(1, []), (False, True, False, True),
                        (sc, _yes("mul_comm_of_abelianCheck {dc} (cl := []) (by decide +kernel)"),
                         fin, _yes("free1_torsionFree")))
    t["cyclic2"] = Target("cyclic2", P(1, [(0, 0)]), (False, True, True, False),
                          (_no("not_subsingleton_of_card cyclic2_card.2 (by decide)"),
                           _yes("cyclic2_mul_comm"), _yes("cyclic2_card.1"),
                           _no("cyclic2_not_torsionFree")))
    sc, fin = _infinite("freeAbelian2_infinite")
    t["freeAbelian2"] = Target("freeAbelian2", P(2, [(0, 2, 1, 3)]), (False, True, False, True),
                               (sc, _yes("freeAbelian2_mul_comm"), fin,
                                _yes("freeAbelian2_torsionFree")))
    sc, fin = _infinite("klein_infinite")
    t["klein"] = Target("klein", P(2, [(2, 0, 3, 0)]), (False, False, False, True),
                        (sc, _no("not_comm_of_ne klein_not_commute"), fin,
                         _yes("klein_torsionFree")))
    sc, fin = _infinite("inferInstance")
    t["higmanPres"] = Target("higmanPres", P(4, [(2, 0, 3, 1, 1), (4, 2, 5, 3, 3),
                                                 (6, 4, 7, 5, 5), (0, 6, 1, 7, 7)]),
                             (False, False, False, True),
                             (sc, _no("not_comm_of_exists higmanPres_exists_mul_ne_mul"), fin,
                              _yes("(higmanPres_torsionFree : TorsionFree higmanPres.Group)")))
    for k in (2, 3):
        sc, fin = _infinite(f"free{k}_infinite")
        t[f"free{k}"] = Target(f"free{k}", P(k, []), (False, False, False, True),
                               (sc, _no(f"not_comm_of_ne free{k}_not_commute"), fin,
                                _yes(f"free{k}_torsionFree")))
    t["cyclic3"] = Target("cyclic3", P(1, [(0, 0, 0)]), (False, True, True, False),
                          (_no("not_subsingleton_of_card cyclic3_card.2 (by decide)"),
                           _yes("cyclic3_mul_comm"), _yes("cyclic3_card.1"),
                           _no("cyclic3_not_torsionFree")))
    t["sym3"] = Target("sym3", P(2, [(0, 0), (2, 2, 2), (0, 2, 0, 2)]), (False, False, True, False),
                       (_no("not_subsingleton_of_card sym3_card.2 (by decide)"),
                        _no("not_comm_of_ne sym3_not_commute"), _yes("sym3_card.1"),
                        _no("sym3_not_torsionFree")))
    sc, fin = _infinite("zTimesZ2_infinite")
    t["zTimesZ2"] = Target("zTimesZ2", P(2, [(0, 2, 1, 3), (2, 2)]), (False, True, False, False),
                           (sc, _yes("zTimesZ2_mul_comm"), fin, _no("zTimesZ2_not_torsionFree")))
    sc, fin = _infinite("z2FreeZ3_infinite")
    t["z2FreeZ3"] = Target("z2FreeZ3", P(2, [(0, 0), (2, 2, 2)]), (False, False, False, False),
                           (sc, _no("not_comm_of_ne z2FreeZ3_not_commute"), fin,
                            _no("z2FreeZ3_not_torsionFree")))
    t["binaryIcosahedral"] = Target(
        "binaryIcosahedral", P(2, [(0, 2, 0, 2, 1, 1, 1), (0, 0, 0, 3, 3, 3, 3, 3)]),
        (False, False, True, False),
        (_no("not_subsingleton_of_card binaryIcosahedral_card.2 (by decide)"),
         _no("not_comm_of_ne binaryIcosahedral_not_commute"), _yes("binaryIcosahedral_card.1"),
         _no("binaryIcosahedral_not_torsionFree")))
    hs = "subsingleton_of_trivialCheck {dc} (cl := []) (by decide +kernel)"
    t["trivialPres"] = Target("trivialPres", P(0, []), (True, True, True, True),
                              (_yes(hs), _yes(f"comm_of_subsingleton ({hs})"),
                               _yes(f"finite_of_subsingleton ({hs})"),
                               _yes(f"torsionFree_of_subsingleton ({hs})")), own=True)
    n = "icosahedralPres"
    t[n] = Target(n, construction_presentation("binary-icosahedral"), (False, False, True, False),
                  (_no(f"not_subsingleton_of_card {n}_card.2 (by decide)"),
                   _no(f"not_comm_of_ne {n}_not_commute"), _yes(f"{n}_card.1"),
                   _no(f"{n}_not_torsionFree")), own=True, torsion=((0,), 4))
    return t


def auto_target(order: Order) -> str:
    """The first target of the library that the simplified presentation matches."""
    order = core(order)
    sim = simplify(edge_pres(order, bfs_tree(order)))
    for name, tg in targets().items():
        if find_matching(sim, tg.pres) is not None:
            return name
    raise ValueError(f"no target in the library matches: {len(sim.kept)} generators, "
                     f"relators {raw_relators(sim)}")


@dataclass
class Model:
    name: str          # Lean prefix
    module: str        # Lean module suffix
    title: str
    term: object
    target: str
    imports: tuple[str, ...] = ()


MODELS = [
    Model("circle4", "Circle", "the four-point circle (pseudocircle)", "circle-4", "free1"),
    Model("projectivePlane", "ProjectivePlane",
          "the finite model of the presentation complex of `⟨a | a²⟩` (a projective plane)",
          {"op": "presentation", "name": "z2"}, "cyclic2"),
    Model("torus", "Torus", "the product of two four-point circles (a torus)",
          {"op": "product", "of": ["circle-4", "circle-4"]}, "freeAbelian2"),
    Model("kleinBottle", "Klein",
          "the finite model of the presentation complex of `⟨a, b | a b a⁻¹ b⟩` (a Klein bottle)",
          {"op": "presentation", "name": "klein-bottle"}, "klein"),
    Model("kleinQuotient", "KleinQuotient",
          "the sixteen-point quotient of `circle8 × circle4` by a free involution (a Klein "
          "bottle; the code `AsphericalCertExamples.kleinCode`)",
          (1, 2, 4, 8, 19, 35, 76, 140, 261, 522, 1029, 2058, 4959, 9135, 19567, 35999), "klein"),
    Model("icosahedral", "Icosahedral",
          "the finite model of the presentation complex of `⟨r, s | r² = s³ = (s⁻¹ r)⁵⟩` "
          "(binary icosahedral group)",
          {"op": "presentation", "name": "binary-icosahedral"}, "icosahedralPres"),
    Model("higman", "Higman",
          "the 97-point finite model of the presentation complex of Higman's group",
          {"op": "presentation", "name": "higman"}, "higmanPres",
          ("TopologyByExample.Wip.FiniteT0FullHigmanPres",)),
    Model("sphere", "Sphere", "the non-Hausdorff suspension of the four-point circle (a sphere)",
          {"op": "suspension", "of": "circle-4"}, "trivialPres"),
]


# ---------------------------------------------------------------------------
# Lean emission


HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# The fundamental group of {title}

Generated by `tools/finite_t0_pi1_certificates.py`; do not edit by hand.

{summary}

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
"""

FOOTER = """end TopologyByExample.FinitePoset.Pi1Cert.Examples
"""

VALUE_NAMES = ("simply connected", "abelian π₁", "finite π₁", "torsion-free π₁")


def big_decl(text: str) -> str:
    """Prefix a declaration with options for long and deeply nested literals."""
    text = gc.no_long_decl(text)
    if len(text) > 20000:
        text = "set_option maxRecDepth 20000 in\n" + text
    return text


def index_table(order: Order) -> tuple[int, int]:
    """`IdxTable`: the index of the pair (a, b) at bit position width * (a * n + b)."""
    n = len(order)
    edges = edge_list(order)
    width = max(1, len(edges).bit_length())
    bits = 0
    for i, (a, b) in enumerate(edges):
        bits |= i << (width * (a * n + b))
    return width, bits


def lean_bool(b: bool) -> str:
    return "true" if b else "false"


def lean_words(ws) -> str:
    return gc.lean_list([gc.lean_word(w) for w in ws], "    ")


def lean_factor_lists(fss) -> str:
    return gc.lean_list([gc.lean_factors(fs) for fs in fss], "    ")


@dataclass
class Certificate:
    model: Model
    order: Order
    tree: TreeData
    pres: gc.Pres
    deriv: gc.Derivation
    target: Target
    tietze: Tietze


def certify(model: Model, tg: Target) -> Certificate:
    order = core(build_model(model.term))
    return certify_order(model, tg, order)


def certify_order(model: Model, tg: Target, order: Order, root: int = 0) -> Certificate:
    """Use an existing labelled order and a chosen root for the spanning tree."""
    tree = bfs_tree(order, root)
    assert check_tree(order, tree)
    pres = edge_pres(order, tree)
    sim = simplify(pres)
    m = find_matching(sim, tg.pres)
    if m is None:
        raise ValueError(f"{model.name}: no match with {tg.lean}: {raw_relators(sim)}")
    t, claims = tietze(sim, tg.pres, m)
    d, flat = sim.deriv.pruned(claims)
    nb = len(t.bwd_rels)
    t = Tietze(t.fwd, t.bwd, t.fwd_rels, flat[:nb], flat[nb:], t.bwd_back)
    assert gc.check_derivation(d)
    assert check_tietze(d, tg.pres, t)
    return Certificate(model, order, tree, pres, d, tg, t)


def emit_target(em: gc.Emitter, tg: Target) -> None:
    if not tg.own:
        return
    if tg.pres.gens == 0:
        em.add(f"/-- The trivial group, with no generators. -/\ndef {tg.lean} : Pres := ⟨0, []⟩\n")
        return
    b = gc.Bundle(tg.lean, tg.pres)
    gc.emit_bundle(em, b, f"The target presentation `{tg.lean}`.")
    gc.emit_order(em, b)
    r = gc.relabel_bfs(gc.regular_rep(gc.coset_table(b.kb), tg.pres.gens))
    gc.emit_nonabelian(em, tg.lean, f"{tg.lean}Regular", r, (0,), (2,))
    w, e = tg.torsion
    gc.emit_torsion(em, b, f"{tg.lean}Regular", r, w, e)
    ba = gc.Bundle(f"{tg.lean}Ab", tg.pres.with_commutators())
    em.add(f"/-- The abelianisation of `{tg.lean}`. -/\n"
           f"abbrev {tg.lean}Ab : Pres := {tg.lean}.withComm\n")

    def ab_deriv() -> str:
        ba.finalize()
        return gc.no_long_decl(f"/-- A derivation for `{tg.lean}Ab`. -/\n"
                               f"def {tg.lean}AbDeriv : Derivation :=\n  "
                               f"{gc.lean_derivation(ba.deriv)}\n")
    em.later(ab_deriv)
    gc.emit_perfect(em, b, ba)


def emit(cert: Certificate) -> str:
    md, tg, p = cert.model, cert.target, cert.model.name
    em = gc.Emitter()
    imports = ["TopologyByExample.Wip.FiniteT0FullPi1CertBridge", *md.imports]
    values = ", ".join(f"{v}: {lean_bool(b)}" for v, b in zip(VALUE_NAMES, tg.values))
    tdesc = "defined below" if tg.own else "an existing certificate presentation"
    summary = textwrap.fill(
        f"The space is the code `{p}Code` ({len(cert.order)} points), the core of the model. "
        f"Its fundamental group is computed from the edge-path presentation `{p}Edge` "
        f"(`Pi1Cert.edgePres`, {cert.pres.gens} generators and {len(cert.pres.rels)} relators) "
        f"with the BFS spanning tree `{p}Tree`; a derivation `{p}Deriv` "
        f"({len(cert.deriv.lemma_targets)} lemmas) and a Tietze certificate `{p}Tietze` identify "
        f"it with `{tg.lean}` ({tdesc}), all checked by `decide +kernel`. The four "
        f"fundamental-group coordinates are recorded in `{p}_pi1Values`: {values}.", 100,
        break_on_hyphens=False)
    em.add(HEADER.format(imports="\n".join(f"public import {i}" for i in imports),
                         title=md.title, summary=summary))
    emit_body(em, cert)
    em.add(FOOTER)
    return em.render()


def emit_body(em: gc.Emitter, cert: Certificate, *, existing_code: str | None = None) -> None:
    """Emit declarations for one model inside an existing certificate namespace."""
    md, tg, p = cert.model, cert.target, cert.model.name
    emit_target(em, tg)
    rows = gc.lean_list([str(x) for x in cert.order], "    ")
    tr = cert.tree
    if existing_code:
        em.add(f"/-- The original labelled order. -/\nabbrev {p}Code := {existing_code}\n")
    else:
        em.add(f"/-- The space: {md.title}. -/\ndef {p}Code : Code :=\n  ⟨{rows}, by decide +kernel⟩\n")
    em.add(f"/-- A BFS spanning tree of the comparability graph of `{p}Code`. -/\n"
           f"def {p}Tree : TreeData :=\n  ⟨{tr.root},\n  {gc.lean_list([str(x) for x in tr.parent])},\n"
           f"  {gc.lean_list([str(x) for x in tr.depth])}⟩\n\n"
           f"theorem {p}Tree_check : {p}Tree.check {p}Code = true := by decide +kernel\n")
    pairs = gc.lean_list([f"({a}, {b})" for a, b in edge_list(cert.order)], "    ")
    em.add(big_decl(f"/-- The strictly comparable pairs of `{p}Code`. -/\n"
                    f"def {p}Pairs : List (ℕ × ℕ) :=\n  {pairs}\n") + "\n"
           f"theorem {p}Pairs_eq : edgeList {p}Code = {p}Pairs := by decide +kernel\n")
    width, bits = index_table(cert.order)
    em.add(big_decl(f"/-- The generator indices of `{p}Pairs`, packed. -/\n"
                    f"def {p}Index : IdxTable :=\n  ⟨{width}, {gc.lean_nat(bits)}⟩\n") + "\n"
           f"theorem {p}Index_check : {p}Index.checkFrom {p}Code.n 0 {p}Pairs = true := by\n"
           f"  decide +kernel\n")
    em.add(big_decl(
        f"/-- The edge-path presentation of `{p}Code`. -/\n"
        f"def {p}Edge : Pres :=\n  ⟨{cert.pres.gens}, {lean_words(cert.pres.rels)}⟩\n") + "\n"
        f"theorem {p}Edge_eq : edgePres {p}Code {p}Tree = {p}Edge := by\n"
        f"  rw [edgePres_eq_edgePresT {p}Pairs_eq {p}Index_check {p}Tree_check]\n"
        f"  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)\n")
    em.add(big_decl(f"/-- A derivation over `{p}Edge`. -/\ndef {p}Deriv : Derivation :=\n  "
                           f"{gc.lean_derivation(cert.deriv)}\n") + "\n"
           f"theorem {p}Deriv_check : {p}Deriv.check {p}Edge = true := by decide +kernel\n")
    dc = f"{p}TargetDeriv_check"
    em.add(f"theorem {dc} : (Derivation.ofRels {tg.lean}).check {tg.lean} = true := by\n"
           f"  decide +kernel\n")
    t = cert.tietze
    em.add(big_decl(
        f"/-- A Tietze isomorphism from `{p}Edge` to `{tg.lean}`. -/\ndef {p}Tietze : Tietze :=\n"
        f"  ⟨{lean_words(t.fwd)},\n  {lean_words(t.bwd)},\n  {lean_factor_lists(t.fwd_rels)},\n"
        f"  {lean_factor_lists(t.bwd_rels)},\n  {lean_factor_lists(t.fwd_back)},\n"
        f"  {lean_factor_lists(t.bwd_back)}⟩\n") + "\n"
        f"theorem {p}Tietze_check :\n"
        f"    {p}Tietze.check {p}Edge {tg.lean} {p}Deriv (Derivation.ofRels {tg.lean}) = true := by\n"
        f"  decide +kernel\n")
    em.add(f"/-- The space of `{p}Code` is path-connected. -/\n"
           f"theorem {p}_pathConnectedSpace : PathConnectedSpace {p}Code.Space :=\n"
           f"  pathConnectedSpace {p}Tree {p}Tree_check\n\n"
           f"/-- The fundamental group of `{p}Code` is presented by `{tg.lean}`. -/\n"
           f"noncomputable def {p}Pi1 :\n"
           f"    FundamentalGroup {p}Code.Space ({p}Tree.rootPoint {p}Tree_check) ≃* {tg.lean}.Group :=\n"
           f"  (fundamentalGroupMulEquiv {p}Tree {p}Tree_check).trans <|\n"
           f"    (Pres.congrMulEquiv {p}Edge_eq).trans <|\n"
           f"      Tietze.mulEquiv {p}Deriv_check {dc} {p}Tietze_check\n")
    if not tg.values:
        return
    v = "⟨" + ", ".join(lean_bool(b) for b in tg.values) + "⟩"
    facts = [f.format(dc=dc) for f in tg.facts]
    em.add(f"/-- The four fundamental-group coordinates of `{p}Code`. -/\n"
           f"theorem {p}_pi1Values : ({v} : Pi1Values).Agrees {p}Code.Space :=\n"
           f"  haveI := {p}_pathConnectedSpace\n"
           f"  Pi1Values.agrees_of_mulEquiv {p}Pi1 _\n"
           + "".join(f"    ({f})\n" for f in facts))


LEAN_DIR = Path(__file__).resolve().parents[1] / "lean" / "TopologyByExample" / "Wip"


def out_path(model: Model, out_dir: Path = LEAN_DIR) -> Path:
    return out_dir / f"FiniteT0FullPi1Cert{model.module}.lean"


def generate(models=None) -> dict[Path, str]:
    tgs = targets()
    out = {}
    for md in models or MODELS:
        out[out_path(md)] = emit(certify(md, tgs[md.target]))
    return out


def summary() -> None:
    tgs = targets()
    for md in MODELS:
        t0 = time.time()
        c = certify(md, tgs[md.target])
        print(f"{md.name}: {len(c.order)} points, {c.pres.gens} generators, {len(c.pres.rels)} "
              f"relators, {len(c.deriv.lemma_targets)} lemmas, target {md.target}, "
              f"{time.time() - t0:.2f}s")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--summary", action="store_true", help="print the certificate sizes")
    parser.add_argument("--check", action="store_true", help="verify the Lean files are up to date")
    parser.add_argument("--only", help="comma-separated model names")
    parser.add_argument("--order", help="certify one poset: comma-separated down masks")
    parser.add_argument("--name", default="space", help="with --order: the Lean prefix")
    parser.add_argument("--title", default="a finite space", help="with --order: the title")
    parser.add_argument("--out", type=Path, help="with --order: the Lean file to write")
    args = parser.parse_args(argv)
    if args.order:
        order = tuple(int(x) for x in args.order.split(","))
        md = Model(args.name, args.name[:1].upper() + args.name[1:], args.title, order,
                   auto_target(order))
        if md.target == "higmanPres":
            md.imports = ("TopologyByExample.Wip.FiniteT0FullHigmanPres",)
        text = emit(certify(md, targets()[md.target]))
        if args.out:
            args.out.write_text(text)
        else:
            print(text)
        return 0
    if args.summary:
        summary()
        return 0
    models = [m for m in MODELS if not args.only or m.name in args.only.split(",")]
    files = generate(models)
    if args.check:
        stale = [p for p, text in files.items() if not p.exists() or p.read_text() != text]
        for p in stale:
            print(f"{p} is out of date", file=sys.stderr)
        return 1 if stale else 0
    for p, text in files.items():
        p.write_text(text)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
