# Symmetric witnesses for the fixed-point-free decoration rows

The [decoration machinery](full-property-extension.md#decoration-machinery) left 233 decoration-class
rows unwitnessed. Leaving out the 60 rows of conjecture C1 (fixed-point property, dimension at most one,
not simply connected), 173 remain: 118 connected rows and 50 disconnected rows that need a homeomorphism
without fixed points, and 5 other disconnected rows. This note records how all 173 were witnessed. Every
witness is computed by the evaluator and cross-checked against the transfer rules; none has a Lean
certificate.

## Why decoration was not enough

A homeomorphism σ of a finite T₀ space is an automorphism of the poset, hence a simplicial automorphism of
the order complex. A simplex is fixed by σ only if each of its vertices is, since σ preserves the order
along the chain. So a σ with no fixed point has Lefschetz number zero. Decorating a witness keeps only the
symmetries it already has, and most witnesses with these keys had a point that every automorphism fixes: a
wedge point, or a presentation complex with no symmetry. The models therefore had to be rebuilt with the
symmetry part of the construction.

## Constructions

`tools/finite_t0_symmetric_witnesses.py` adds three recipe operators. All the operators of
`finite_poset_constructions.py` are reused unchanged.

* **Crown.** A crown with 2n points is a circle, and its rotation has order n.
* **Attach.** Copies of connected pieces are glued to a connected *hub* at the points of a free orbit of a
  fixed-point-free automorphism of the hub. Points are glued minimal to minimal or maximal to maximal. As
  for the wedge, a chain through a glued point lies in one piece, so the result is homotopy equivalent to
  the wedge of the hub and the pieces. The automorphism extends by permuting the copies. If X is attached
  along an orbit of size k, then π₁ becomes π₁(hub) ∗ π₁(X)^{∗k}, the reduced homology gains k copies of
  that of X, and χ changes by k(χ(X) − 1). Gluing at minimal points keeps dimension at most one.
* **Double cover.** Take the finite model of a presentation complex and an F₂ cocycle on its comparable
  pairs, with prescribed values on the generator loops; it is found by Gaussian elimination. The pairs
  (x, s) ordered by (x, s) ≤ (y, t) iff x ≤ y and t = s + φ(x, y) form a poset. Its order complex is the
  corresponding double cover, and the deck map (x, s) ↦ (x, 1 − s) has no fixed point. The fundamental
  group is the kernel of the homomorphism to Z/2. It is declared for each cover, with the reason:
  * Klein bottle with a ↦ 0, b ↦ 1: nonabelian, torsion-free, aspherical, and H₁ = Z ⊕ Z/2 computed;
  * Z/2 × Z/2 with kernel Z/2: 84 points;
  * the dihedral group ⟨x, y | x², y², (xy)⁶⟩ with kernel S₃: 148 points;
  * 2I × Z/2 with kernel the binary icosahedral group: 246 points, H₂ = Z⁵.

The hubs are crowns (π₁ = Z), the minimal models of S² and S³ with their antipodal maps (simply
connected), the four double covers (π₁ = Klein-type, Z/2, S₃, 2I), and three small products with a circle
factor: the torus, (S¹ ∨ S¹) × S¹ and S¹ × ℝP², where the rotation of the circle factor has no fixed point.
Small products are cheap to evaluate: S¹ × ℝP² with two spheres attached takes 0.3 s. Large ones are not:
P(S₃) × S², with 300 points, did not finish in twelve minutes. So π₁ is carried by an additive construction
wherever possible.

The pieces are S¹, S², S³ (suspension models), the Moore space M(Z/2, 2) = S(ℝP²), ℝP², the Klein bottle,
the torus, P(2I), Higman's complex, P(S₃), a nine-point weakly contractible poset that is not contractible
(from the exhaustive search), S(P(2I)), and wedges at minimal points of up to three of these.

Disconnected models are unions of *blocks*, each moved by an automorphism without fixed points:

* connected fixed-point-free models;
* pairs X ⊔ X with the swap;
* a pair of points.

The pair of points is the only way to keep a contractible component (the H-space rows): a single
contractible component has the fixed-point property, so it would be fixed. A dynamic programme over the
componentwise summary of the blocks (asphericity, the three properties of π₁, torsion, H₁ = 0, the H-space
property, χ) finds the smallest unions with each wanted key.

For each target key the tool takes the smallest matching models as bases. It then runs the decoration
search of `finite_poset_decorate.py` (`KeySearch`, imported unchanged), building states with its own
builder. Before the generic macros, each base is semiregularised and rigidified along its fixed-point-free
automorphism. That automorphism is found once on the base and carried through the insertions: on large
decorated states, the generic macro's two-second automorphism search ran out of time. Rigidifying along
σ-orbits leaves ⟨σ⟩ as the whole group, which gives the abelian-homeomorphism-group rows.

## Results

All 173 target rows are witnessed (`work/finite-poset-study/M2-witnesses.json`, in the format of the
decoration report, so `full32_collect.py` picks it up). Each witness was rebuilt from its recipe and
re-evaluated in a separate pass: 173 of 173 agree, with no conflict between computed and derived
coordinates and no verification failure in any run.

| Class | Rows | Witnessed |
|---|---:|---:|
| connected, needing a fixed-point-free homeomorphism | 118 | 118 |
| disconnected, needing a fixed-point-free homeomorphism | 50 | 50 |
| disconnected, other (semiregular with the homeomorphism fixed-point property, and one row of weakly contractible components) | 5 | 5 |

Of the witnesses, 125 come from attachments, 36 from double covers and 2 from products; the other 10 are
unions of swapped pairs. They have between 16 and 616 points. Typical cores:

* connected χ = 0 with torsion: a crown with two copies of ℝP²;
* simply connected with torsion and χ = 0: S³ with two copies of M(Z/2, 2);
* π₁ = 2I ∗ 2I: S² or S³ with two copies of P(2I);
* finite nonabelian π₁: the S₃ and 2I covers, with copies of S³ attached to lower χ, or of M(Z/2, 2) to
  add torsion;
* aspherical: a crown with two Klein bottles, the Klein-type cover, (S¹ ∨ S¹) × S¹;
* the disconnected aspherical row of dimension at most one: a crown with two circles, beside two swapped
  copies of S(P(2I)).

Thirty-two witnesses use Higman's complex. None of them is aspherical, so the unchecked literature claim
that Higman's presentation complex is aspherical is not used for any coordinate here. The facts used are
that Higman's group is infinite and torsion-free.

The rows were found in three passes on six cores:

* the first pass, 180 s per key, found 134;
* the second, 420 s per key with up to 800 points, found 22 more;
* the third, after the equivariant semiregular macro was added, found the last 17, each key in under five minutes.

The 173 rows are still allowed under the recount in `M1-frontier.json` (403 unwitnessed rows). After it,
no row of that frontier's decoration class needs a fixed-point-free homeomorphism; only the 60 rows of
conjecture C1 remain there.

**No exclusion was needed.** No target class turned out to be impossible. The one structural fact used is
standard: an automorphism without fixed points has Lefschetz number zero, and a contractible (or rationally
acyclic) component is fixed.

## Reproduce

```sh
W=work/finite-poset-study
uv run pytest tests/test_finite_t0_symmetric_witnesses.py -n 0
uv run tools/finite_t0_symmetric_witnesses.py --frontier $W/deco-frontier-final.json -o $W/M2-witnesses.json \
  --seconds 180 --jobs 6 --seed 1
uv run tools/finite_t0_symmetric_witnesses.py --frontier $W/deco-frontier-final.json -o $W/M2-witnesses.json \
  --seconds 420 --max-points 800 --jobs 6 --seed 2 --extra $W/M2-extra-bases.json   # then seed 3, 600 s
uv run tools/finite_t0_symmetric_witnesses.py --frontier $W/deco-frontier-final.json -o $W/M2-witnesses.json \
  --reverify --jobs 6
```

Each pass resumes from the output file and skips rows already witnessed. `--list` prints the bases chosen
for each key. `M2-extra-bases.json` pins the base for the aspherical row of dimension at most one.

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
