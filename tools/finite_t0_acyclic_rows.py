"""A finite T₀ space that is acyclic and not aspherical, with Higman's group as π₁.

The six unsettled rows of the 32-property finite T₀ study are connected,
acyclic, not aspherical, with an infinite, torsion-free, nonabelian fundamental
group. This tool builds a finite poset model of such a space and checks its
integral homology; the research note is
`notes/finite-spaces-study/unsettled-acyclic-rows.md`.

The space (as a CW complex) is X = (K ∨ S²) ∪_φ e³, where K is the presentation
complex of Higman's group G = ⟨a, b, c, d | bab⁻¹ = a², cbc⁻¹ = b², dcd⁻¹ = c²,
ada⁻¹ = d²⟩ and φ represents ±h(2ι − g·ι) in π₂(K ∨ S²) = π₂ of the universal
cover, ι being the inclusion of the sphere, h ∈ G, and g a conjugate of a^{±1}
(the model fixes the class only up to such a unit and the choice of sign of
the exponent). The Hurewicz image of φ in H₂(K ∨ S²) = ℤ is ±(2 − 1) = ±1, so
X is acyclic; π₁(X) = G; and H₂ of the universal cover of X maps onto
ℤG / ℤG·(2 − g), which is nonzero because 2 − g is invertible in ℓ¹(G) with an
inverse whose coefficient at 1 is not an integer (1/2, as g has infinite
order). So π₂(X) ≠ 0. (The argument is in the note; it does not use the asphericity of K.)

The poset model:

* `presentation_complex` of `finite_poset_constructions` for K (97 points);
  v is its base vertex and the loop v < e, p < e' > v (the letter a) is
  generator 0.
* A bubble: a four-point crown C below v, coned off above by a point β. Its
  order complex is a sphere through v (the non-Hausdorff mapping cylinder of
  the constant map from C to v, coned), attached to K at v.
* A sphere model S: Γ × F ∪ {b₁, b₂}, where Γ is the eight-point crown, F the
  fence 0 < 1 > 2 < 3 > 4, b₁ is above Γ × {0} and b₂ above Γ × {4}. Its order
  complex is an annulus capped by two discs, a 2-sphere.
* An order-preserving f: S → K ∪ bubble: Γ × {0} wraps twice around C, b₁ and
  b₂ go to β, Γ × {1}, {2}, {3} go to e, p, e' (the tube runs once around the
  loop a), and Γ × {4} wraps once around C (in the same direction as
  Γ × {0}; the annulus reverses the induced orientation, so this is −ι).
* X = the non-Hausdorff mapping cylinder of f, with one point c above S (the
  cone on S). By McCord and Barmak's mapping-cylinder lemma its order complex
  is homotopy equivalent to the mapping cone of |f|.

Checks (`--check`): integral homology of X (that of a point); the local piece
L (the loop, the bubble, S and c), whose fundamental group is ℤ, and its n-fold
cyclic covers, whose H₂ must be ℤ/(2ⁿ − 1) when the class of f is a unit
multiple of 2 − t (for 2 + t it would be ℤ/(2ⁿ − (−1)ⁿ)).
Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
from collections.abc import Sequence
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).parent))

from finite_poset_constructions import (  # noqa: E402
    HIGMAN_GROUP, PRESENTATIONS, Component, derived_values, is_linear_extension,
    presentation_complex, relabel, sat_fixed_point_free_map,
)
from finite_poset_search import (  # noqa: E402
    PROPERTIES, Order, beat_core, bits, covers, evaluate, order_complex, upper_sets,
)


# ---------------------------------------------------------------- posets with names

class Poset:
    """A finite poset under construction: named points and strict relations, closed on demand."""

    def __init__(self) -> None:
        self.names: list[object] = []
        self.index: dict[object, int] = {}
        self.below: list[set[int]] = []

    def add(self, name: object) -> int:
        if name in self.index:
            raise ValueError(f"duplicate point {name!r}")
        self.index[name] = len(self.names)
        self.names.append(name)
        self.below.append(set())
        return self.index[name]

    def relate(self, low: object, high: object) -> None:
        """Record low < high."""
        self.below[self.index[high]].add(self.index[low])

    def lower_sets(self) -> list[int]:
        """Principal lower sets (with the point itself) as bit masks, transitively closed."""
        n = len(self.names)
        lower = [1 << i | sum(1 << j for j in self.below[i]) for i in range(n)]
        changed = True
        while changed:
            changed = False
            for i in range(n):
                closed = lower[i]
                for j in bits(lower[i] ^ (1 << i)):
                    closed |= lower[j]
                if closed != lower[i]:
                    lower[i], changed = closed, True
        for i in range(n):
            for j in bits(lower[i] ^ (1 << i)):
                if lower[j] >> i & 1:
                    raise ValueError(f"cycle through {self.names[i]!r} and {self.names[j]!r}")
        return lower

    def order(self) -> tuple[Order, list[object]]:
        """The poset relabelled along a linear extension, with the names in the new labelling."""
        lower = self.lower_sets()
        perm = sorted(range(len(lower)), key=lambda i: (lower[i].bit_count(), i))
        new = {old: k for k, old in enumerate(perm)}
        out = tuple(sum(1 << new[j] for j in bits(lower[old])) for old in perm)
        assert is_linear_extension(out)
        return out, [self.names[old] for old in perm]


def crown(k: int) -> tuple[list[tuple[str, int]], list[tuple[tuple[str, int], tuple[str, int]]]]:
    """The 2k-point crown: minima ('a', i), maxima ('A', i) above ('a', i) and ('a', i + 1)."""
    points = [("a", i) for i in range(k)] + [("A", i) for i in range(k)]
    relations = [(("a", i), ("A", i)) for i in range(k)] + [(("a", (i + 1) % k), ("A", i)) for i in range(k)]
    return points, relations


# The fence F: 0 < 1 > 2 < 3 > 4.
FENCE = (0, 1, 2, 3, 4)
FENCE_LESS = {(0, 1), (2, 1), (2, 3), (4, 3)}

HIGMAN_RELATORS = PRESENTATIONS["higman"][1]


def higman_points() -> dict[str, int]:
    """Labels of the base vertex and the loop of generator a in `presentation_complex`."""
    first_graph = sum(4 * len(r) for r in HIGMAN_RELATORS)
    v = first_graph
    return {"v": v, "p": v + 1, "e": v + 2, "e'": v + 3}


def attaching_map(opposite_second: bool = False) -> dict:
    """The images of the sphere model S under f, as names in the target ('Q', label) or bubble names.

    Γ × {0} wraps twice around the bubble crown C (minima m0, m1 and maxima
    M0, M1, each maximum above both minima) and Γ × {4} once, in the same
    direction. The two boundary circles of the annulus Γ × F carry opposite
    induced orientations, so the class of f is ±tᵏ(2 − t) in π₂ = ℤ[t, t⁻¹]
    of the local piece: the cyclic covers confirm it. With `opposite_second`,
    Γ × {4} wraps the other way, giving 2 + t (a control: H₂ = ℤ/3).
    """
    loop = higman_points()
    images: dict[object, object] = {}
    for i in range(4):
        images[(("a", i), 0)] = ("m", i % 2)
        images[(("A", i), 0)] = ("M", i % 2)
    # Once around C backwards (m0 M1 m1 M0 m0), then back and forth over the edge m0 M0.
    backward = {("a", 0): ("m", 0), ("A", 0): ("M", 1), ("a", 1): ("m", 1), ("A", 1): ("M", 0),
                ("a", 2): ("m", 0), ("A", 2): ("M", 0), ("a", 3): ("m", 0), ("A", 3): ("M", 0)}
    forward = {("a", 0): ("m", 0), ("A", 0): ("M", 0), ("a", 1): ("m", 1), ("A", 1): ("M", 1),
               ("a", 2): ("m", 0), ("A", 2): ("M", 0), ("a", 3): ("m", 0), ("A", 3): ("M", 0)}
    for x, y in (backward if opposite_second else forward).items():
        images[(x, 4)] = y
    for x in crown(4)[0]:
        images[(x, 1)] = ("Q", loop["e"])
        images[(x, 2)] = ("Q", loop["p"])
        images[(x, 3)] = ("Q", loop["e'"])
    images["b1"] = "beta"
    images["b2"] = "beta"
    return images


def sphere_model(poset: Poset) -> list[object]:
    """Add S = Γ × F ∪ {b1, b2} to `poset`; return its point names."""
    gamma, gamma_less = crown(4)
    names = []
    for x in gamma:
        for j in FENCE:
            names.append((x, j))
            poset.add((x, j))
    for x, y in gamma_less:
        for j in FENCE:
            poset.relate((x, j), (y, j))
    for x in gamma:
        for j, k in FENCE_LESS:
            poset.relate((x, j), (x, k))
    for cap, level in (("b1", 0), ("b2", 4)):
        poset.add(cap)
        names.append(cap)
        for x in gamma:
            poset.relate((x, level), cap)
    return names


def build_space(*, opposite_second: bool = False, local: bool = False) -> tuple[Order, list[object]]:
    """The finite model of X (or, with `local`, of the local piece L).

    L keeps from K only the base vertex v and the loop v, e, p, e' of the
    generator a.
    """
    poset = Poset()
    higman = presentation_complex(4, HIGMAN_RELATORS)
    loop = higman_points()
    keep = set(loop.values()) if local else set(range(len(higman)))
    for i in sorted(keep):
        poset.add(("Q", i))
    for i in keep:
        for j in bits(higman[i] ^ (1 << i)):
            if j in keep:
                poset.relate(("Q", j), ("Q", i))
    # The bubble: crown C below v, coned off by beta.
    c_points, c_less = crown(2)
    rename = {("a", i): ("m", i) for i in range(2)} | {("A", i): ("M", i) for i in range(2)}
    for x in c_points:
        poset.add(rename[x])
    for x, y in c_less:
        poset.relate(rename[x], rename[y])
    poset.add("beta")
    for x in c_points:
        poset.relate(rename[x], ("Q", loop["v"]))
        poset.relate(rename[x], "beta")
    target = poset.lower_sets()  # the order on Q ∪ bubble, before S is added
    s_names = sphere_model(poset)
    images = attaching_map(opposite_second)
    whole = poset.lower_sets()
    # f must be order-preserving: s < s' in S implies f(s) <= f(s') in the target.
    for s in s_names:
        i = poset.index[s]
        for j in bits(whole[i] ^ (1 << i)):
            t = poset.names[j]
            fi, fj = poset.index[images[s]], poset.index[images[t]]
            if not target[fi] >> fj & 1:
                raise AssertionError(f"f is not order-preserving at {t!r} < {s!r}")
    for s in s_names:
        poset.relate(s, images[s])
    poset.add("cone")
    for s in s_names:
        poset.relate(s, "cone")
    return poset.order()


# ---------------------------------------------------------------- homology

def _boundary(simplex: int) -> list[tuple[int, int]]:
    return [(simplex ^ (1 << p), -1 if k % 2 else 1) for k, p in enumerate(bits(simplex))
            if simplex ^ (1 << p)]


def reduced_homology(simplices: set[int]) -> list[tuple[int, list[int]]]:
    """Reduced integral homology of a simplicial complex: (rank, torsion coefficients) by degree.

    Sparse elimination of unit pivots (each step is a change of basis of the
    chain complex that removes an acyclic summand ℤ → ℤ), then a Smith form of
    what is left.
    """
    if simplices:
        try:
            from topology_by_example import _query
            fn = getattr(_query, "simplices_reduced_homology", None)
        except ImportError:
            fn = None
        if fn is not None and max(simplices).bit_length() <= 128:
            res = fn(list(simplices))
            if res is not None:
                return [(int(r), [int(d) for d in t]) for r, t in res]
    simplices = set(simplices)
    top = max(s.bit_count() for s in simplices) - 1
    # Augmented: the empty simplex in degree -1.
    by_degree = [{0}] + [set() for _ in range(top + 1)]
    for s in simplices:
        by_degree[s.bit_count()].add(s)
    # columns[d][s] = {face: coefficient} for s of dimension d - 1 (index d = size)
    cols: list[dict[int, dict[int, int]]] = [dict() for _ in range(top + 2)]
    rows: list[dict[int, set[int]]] = [dict() for _ in range(top + 2)]
    for size in range(1, top + 2):
        for s in by_degree[size]:
            col = {f: c for f, c in _boundary(s)} if size > 1 else {0: 1}
            cols[size][s] = col
            for f in col:
                rows[size].setdefault(f, set()).add(s)
    # rows[size][f] = simplices of the given size having f as a face
    for size in range(1, top + 2):
        changed = True
        while changed:
            changed = False
            for s in list(cols[size]):
                if s not in cols[size]:
                    continue
                col = cols[size][s]
                pivot = next((f for f, c in col.items() if abs(c) == 1), None)
                if pivot is None:
                    continue
                cp = col[pivot]
                # Eliminate the pair (pivot, s): every other column t with pivot in its boundary
                # becomes t - (t[pivot] / cp) * s.
                for t in list(rows[size].get(pivot, ())):
                    if t == s:
                        continue
                    tcol = cols[size][t]
                    q = tcol[pivot] * cp  # cp = ±1, so tcol[pivot] / cp = tcol[pivot] * cp
                    for f, c in col.items():
                        new = tcol.get(f, 0) - q * c
                        if new:
                            if f not in tcol:
                                rows[size].setdefault(f, set()).add(t)
                            tcol[f] = new
                        else:
                            if f in tcol:
                                del tcol[f]
                                rows[size][f].discard(t)
                # Remove s (a generator in this size) and pivot (a generator in size - 1).
                for f in col:
                    rows[size][f].discard(s)
                del cols[size][s]
                rows[size].pop(pivot, None)
                # pivot as a column of size - 1 disappears; drop it from the lower boundary map.
                if size - 1 >= 1 and pivot in cols[size - 1]:
                    for f in cols[size - 1][pivot]:
                        rows[size - 1][f].discard(pivot)
                    del cols[size - 1][pivot]
                # s as a face of size + 1 simplices: its row disappears (the boundary of size + 1
                # columns lands in cycles, which are now expressed without s).
                if size + 1 < len(rows):
                    for t in rows[size + 1].pop(s, ()):
                        cols[size + 1][t].pop(s, None)
                changed = True
    # What is left: small matrices.
    from finite_poset_constructions import _diagonal
    # Generators of size-1 chains that remain = faces still present in rows[size] plus columns.
    present = [set() for _ in range(top + 2)]
    present[0] = set(rows[1].keys()) if rows[1] else set()
    for size in range(1, top + 2):
        present[size] = set(cols[size])
    out = []
    ranks, tors = {}, {}
    for size in range(1, top + 2):
        low = sorted(present[size - 1])
        high = sorted(present[size])
        idx = {f: i for i, f in enumerate(low)}
        matrix = [[0] * len(high) for _ in low]
        for j, s in enumerate(high):
            for f, c in cols[size][s].items():
                matrix[idx[f]][j] = c
        diag = _diagonal(matrix, len(high)) if low and high else []
        ranks[size] = len(diag)
        tors[size] = [d for d in diag if d > 1]
    for size in range(0, top + 2):  # reduced H_{size - 1}
        dim = len(present[size])
        rank_out = ranks.get(size, 0)  # boundary from size to size - 1
        rank_in = ranks.get(size + 1, 0)
        out.append((dim - rank_out - rank_in, tors.get(size + 1, [])))
    return out  # out[k] = reduced H_{k-1}; out[0] is reduced H_{-1}


def poset_homology(order: Order) -> list[tuple[int, list[int]]]:
    """Reduced integral homology H̃₀, H̃₁, ... of the order complex of the beat core."""
    n = len(order)
    up = upper_sets(order)
    core = beat_core((1 << n) - 1, order, up)
    if core:
        try:
            from topology_by_example import _query
        except ImportError:
            _query = None
        if _query is not None:
            if n <= 128 and hasattr(_query, "poset_reduced_homology"):
                res = _query.poset_reduced_homology(list(order), core)
                if res is not None:
                    return [(int(r), [int(d) for d in t]) for r, t in res[1:]]
            elif hasattr(_query, "poset_reduced_homology_adj"):
                pts = list(bits(core))
                idx = {x: i for i, x in enumerate(pts)}
                adj = [[idx[y] for y in bits(order[x] & core & ~(1 << x))] for x in pts]
                res = _query.poset_reduced_homology_adj(adj)
                if res is not None:
                    return [(int(r), [int(d) for d in t]) for r, t in res[1:]]
    return reduced_homology(order_complex(core, order))[1:]


def is_acyclic(hom: Sequence[tuple[int, list[int]]]) -> bool:
    return all(rank == 0 and not torsion for rank, torsion in hom)


# ---------------------------------------------------------------- cyclic covers of L

def cyclic_cover(order: Order, names: Sequence[object], n: int, *,
                 opposite_second: bool = False) -> Order:
    """The n-fold cyclic cover of the local piece L, unwrapping the loop of a.

    On K ∪ bubble the cocycle is 1 on the pair p < e' and 0 elsewhere. The map f
    lifts with S shifted by σ: σ = 1 on Γ × {3, 4} and b2, 0 elsewhere on S
    (f(s) < f(s') crosses p < e' exactly when σ(s') − σ(s) = 1). The copy (s, k)
    lies over sheet k: (s, k) < (q, k + ω(f(s), q)) through f, and
    (s, k) < (cone, k − σ(s)), the cone copies being labelled by the sheet of b1.
    """
    loop = higman_points()
    images = attaching_map(opposite_second)
    p, e2 = ("Q", loop["p"]), ("Q", loop["e'"])

    def omega_q(lo, hi) -> int:
        return 1 if (lo, hi) == (p, e2) else 0

    def sigma(nm) -> int:
        return 1 if nm == "b2" or (isinstance(nm, tuple) and len(nm) == 2
                                    and isinstance(nm[0], tuple) and nm[1] in (3, 4)) else 0

    def omega(lo, hi) -> int:
        if lo in images:  # lo in S
            if hi in images:
                return sigma(hi) - sigma(lo)
            if hi == "cone":
                return -sigma(lo)
            return omega_q(images[lo], hi)
        return omega_q(lo, hi)

    m = len(order)
    lower = [0] * (m * n)
    for i, nm in enumerate(names):
        for j in bits(order[i]):
            for k in range(n):
                if i == j:
                    lower[i * n + k] |= 1 << (i * n + k)
                else:
                    w = omega(names[j], nm)
                    lower[i * n + (k + w) % n] |= 1 << (j * n + k)
    return relabel(lower)


# ---------------------------------------------------------------- the six rows

# The six target rows differ only in these coordinates; every other coordinate is as in TARGET_COMMON.
TARGET_COMMON = {
    "discrete": False, "indiscrete": False, "empty": False, "size-one": False, "almost-discrete": False,
    "uniquely-homogeneous": False, "normal": False, "completely-normal": False,
    "extremally-disconnected": False, "dim-at-most-one": False, "connected": True,
    "hereditarily-connected": False, "hyperconnected": False, "ultraconnected": False,
    "biconnected": False, "has-dispersion-point": False, "fixed-point-property": True,
    "homeomorphism-fixed-point-property": True, "h-space": False, "simply-connected": False,
    "aspherical": False, "abelian-fundamental-group": False, "finite-fundamental-group": False,
    "torsion-free-fundamental-group": True, "acyclic": True, "rationally-acyclic": True,
    "torsion-free-homology": True, "trivial-first-homology": True, "euler-characteristic-zero": False,
}
TARGET_VARIANTS = [
    {"rigid": r, "abelian-homeomorphism-group": a, "semiregular": s}
    for r, a in ((False, False), (False, True), (True, True)) for s in (False, True)
]

# The declared π₁ and asphericity of X (see the note): Higman's group, not aspherical.
DECLARED = {
    "simply-connected": False, "aspherical": False, "abelian-fundamental-group": False,
    "finite-fundamental-group": False, "torsion-free-fundamental-group": True,
}


def base_term() -> dict:
    """X as a recipe term of `finite_poset_constructions` (a cover list)."""
    order, _ = build_space()
    return {"op": "covers", "n": len(order), "covers": covers(order)}


def witness_terms() -> dict[str, dict]:
    """One decoration of X for each of the six rows, as recipe terms.

    Twins are new maximal points directly above the cone point (down beat
    points), so the core, hence every homotopy coordinate, is unchanged; two
    twins give the automorphism group ℤ/2, three give S₃, and every
    automorphism fixes the other points. `semiregularise` adds a maximal point
    above every non-maximal point (beat points again); above the cone point it
    adds one more twin.
    """
    base = base_term()
    _, names = build_space()
    cone = names.index("cone")

    def twins(of, k: int) -> dict:
        return {"op": "add-beat-points", "of": of, "beats": cone, "below": [], "copies": k}

    def semi(of) -> dict:
        return {"op": "semiregularise", "of": of}

    return {
        "rigid": base,
        "rigid-semiregular": semi(base),
        "z2": twins(base, 2),
        "z2-semiregular": semi(twins(base, 1)),
        "s3": twins(base, 3),
        "s3-semiregular": semi(twins(base, 2)),
    }


def row_of(order: Order) -> dict:
    """All 32 coordinates: the evaluator's, with π₁ and asphericity from DECLARED.

    Raises if the evaluator disagrees with a declared value or with the
    coordinates derived from the declared component (homology computed).
    """
    from finite_poset_constructions import computed_components
    computed = evaluate(order, has_fixed_point_free_map=sat_fixed_point_free_map)
    (component,) = computed_components(order)
    declared = Component(component.homology, HIGMAN_GROUP, False)
    derived = derived_values([declared])
    values = {}
    for p in PROPERTIES:
        c, d = computed[p], derived.get(p)
        if c is not None and d is not None and c != d:
            raise ValueError(f"{p}: evaluator {c}, declared {d}")
        values[p] = c if c is not None else d
    for p, v in DECLARED.items():
        if values[p] != v:
            raise ValueError(f"{p}: {values[p]} but declared {v}")
    return values


def witnesses(verbose: bool = False) -> list[dict]:
    from finite_poset_constructions import build
    out = []
    for name, term in witness_terms().items():
        order = build(term)
        values = row_of(order)
        matches = [i for i, variant in enumerate(TARGET_VARIANTS)
                   if values == TARGET_COMMON | variant]
        out.append({"name": name, "n": len(order), "row": "".join("1" if values[p] else "0"
                                                                  for p in PROPERTIES),
                    "target": matches, "recipe": term, "values": values})
        if verbose:
            print(name, len(order), matches, file=sys.stderr)
    return out


def check(verbose: bool = True) -> dict:
    report: dict = {}
    order, names = build_space()
    report["points"] = len(order)
    hom = poset_homology(order)
    report["homology"] = hom
    report["acyclic"] = is_acyclic(hom)
    local, lnames = build_space(local=True)
    report["local_points"] = len(local)
    report["local_homology"] = poset_homology(local)
    covers_h = {}
    for n in range(1, 8):
        cover = cyclic_cover(local, lnames, n)
        covers_h[n] = poset_homology(cover)
    report["local_cyclic_covers"] = covers_h
    if verbose:
        print(json.dumps(report, indent=1, default=str))
    return report


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--check", action="store_true", help="homology of X and of the local covers")
    parser.add_argument("--witnesses", type=Path, help="write the six witnesses (JSON) here")
    args = parser.parse_args()
    if args.check:
        check()
    if args.witnesses:
        found = witnesses(verbose=True)
        hit = sorted({i for w in found for i in w["target"]})
        args.witnesses.write_text(json.dumps({
            "properties": list(PROPERTIES), "targets_hit": hit, "witnesses": found,
            "declared": {"pi1": HIGMAN_GROUP.name, **DECLARED},
        }, indent=1) + "\n")
        print(f"{len(hit)} of {len(TARGET_VARIANTS)} target rows witnessed", file=sys.stderr)


if __name__ == "__main__":
    main()
