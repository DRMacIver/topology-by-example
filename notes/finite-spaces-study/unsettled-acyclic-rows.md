# The unsettled acyclic rows: an acyclic, non-aspherical finite space with Higman's group

The 32-property finite T₀ study ([extension note](full-property-extension.md), [ledger](full32-ledger.md))
left one homotopy projection unsettled. It covers six rows: a connected space that is acyclic (the
integral homology of a point) and not aspherical, whose fundamental group is infinite, torsion-free and
nonabelian. The six rows agree on every other coordinate except rigid, abelian homeomorphism group and
semiregular. The rigid and abelian-group pair is (no, no), (no, yes) or (yes, yes), and each comes with
and without semiregularity. The fixed-point property and the homeomorphism fixed-point property are true
in all six.

**Verdict: such spaces exist, and all six rows are witnessed** by finite posets of 145 to 279 points. The
existence argument is a short paper proof that uses standard facts (status below). The witnesses' homology
is computed, and their π₁ coordinates rest on the facts about Higman's group that the study already uses
for 131 rows. The asphericity of Higman's presentation complex is **not** needed.

Status marks:
* **[proved]**: proved here on paper, from the standard facts cited;
* **[computed]**: checked by `tools/finite_t0_acyclic_rows.py` and the evaluator;
* **[standard]**: a textbook theorem;
* **[literature]**: a published claim, with the checking status stated.

Nothing here is formalised in Lean.

## 1. The construction

Let G = ⟨a, b, c, d | bab⁻¹ = a², cbc⁻¹ = b², dcd⁻¹ = c², ada⁻¹ = d²⟩ be Higman's group and K its
presentation complex. The facts about G that we use:

1. **G is torsion-free and infinite, and a has infinite order.** [literature] G is the amalgamated
   product A ∗_C B with A = ⟨a, b, c | bab⁻¹ = a², cbc⁻¹ = b²⟩, B the analogous group on c, d, a, and
   C free on a and c. This decomposition is in Baumslag, Dyer and Heller §3, checked against our copy;
   their presentation uses b⁻¹ab = a², which is isomorphic under inverting every generator. A is an
   amalgam of two copies of BS(1, 2) over ℤ. Amalgams of torsion-free groups are torsion-free (torsion is
   conjugate into a factor), the factors embed, and a has infinite order in BS(1, 2). These are the
   ledger's atoms "Higman's group infinite / torsion-free" (level 3), not re-proved here.
2. **G is nonabelian.** [proved] It is perfect, since each generator is a commutator (a = bab⁻¹a⁻¹ = [b, a], and
   cyclically), so H₁ = 0; it is nontrivial by 1; and a nontrivial perfect group is nonabelian.
3. **K is acyclic.** [proved] The presentation is balanced, so χ(K) = 1. H₁(K) = 0 by 2, and H₂(K) is free
   abelian of rank χ − 1 + rank H₁ = 0. This is already computed for the 97-point model.

Let Y = K ∨ S², with ι: S² → Y the inclusion, and let

  **X = Y ∪_φ e³, where [φ] = 2ι − g·ι ∈ π₂(Y),**

with g ∈ G, g ≠ 1. (In the model, g is a conjugate of a^{±1}; the class is fixed only up to
a unit ±h of ℤG. Every argument below allows for that.)

**X is acyclic.** [proved] The Hurewicz image of g·ι in H₂(Y) = H₂(K) ⊕ ℤ = ℤ is that of ι, because
π₁ acts trivially on the homology of Y. So the image of [φ] is 2 − 1 = 1, and the cellular boundary of
the 3-cell is a generator of H₂(Y). Hence H₂(X) = H₃(X) = 0. H₁(X) = H₁(K) = 0.

**π₁(X) = G.** [standard] Attaching 2-spheres and 3-cells does not change π₁ (Hatcher Prop. 1.26, for
the 3-cell). So π₁(X) is infinite, torsion-free and nonabelian.

**X is not aspherical.** [proved, using the Hurewicz theorem] Let X̃ ⊃ Ỹ ⊃ K̃ be the universal covers
(K̃ is the universal cover of K, since π₁(K) → π₁(Y) is an isomorphism). Ỹ/K̃ is a wedge of copies
g·S², one for each g ∈ G, so H₂(Ỹ, K̃) = ℤG as a left ℤG-module. The map H₂(Ỹ) → H₂(Ỹ, K̃) is onto
because H₁(K̃) = 0. The lifts h·φ̃ of the 3-cell's attaching map are sent to h·(2 − g). Passing to
cokernels, H₂(X̃) = H₂(Ỹ)/⟨h·φ̃⟩ maps onto ℤG/ℤG·(2 − g). The last group is nonzero: if b(2 − g) = 1
with b ∈ ℤG, then in the Banach algebra ℓ¹(G) ⊃ ℤG, where 2 − g has the two-sided inverse
u = Σ_{n≥0} 2^{−n−1} gⁿ (a Neumann series, since ‖g/2‖₁ = 1/2), we get b = b(2 − g)u = u. But the
coefficient of u at 1 is not an integer: it is 1/2 when g has infinite order (gⁿ ≠ 1 for n ≥ 1),
and Σ_{m|n} 2^{−n−1} = 2^{m−1}/(2^m − 1) when g has finite order m ≥ 2. So u ∉ ℤG. The same holds for ±h(2 − g^{±1}).
So H₂(X̃) ≠ 0. X̃ is simply connected, so π₂(X) = π₂(X̃) ≅ H₂(X̃) ≠ 0 by the Hurewicz theorem
[standard; Hatcher Thm 4.32]. Equivalently: if X were aspherical, then X̃ would be simply connected and
aspherical, hence acyclic (the rule "simply connected ∧ aspherical ⇒ acyclic", applied to an infinite
complex).

Three remarks:

* The asphericity of K was never used. Any finite acyclic complex with nontrivial π₁ works in place
  of K (g ≠ 1 suffices). The π₁ coordinates then come from the group.
* (π₂(X) is in fact the nonzero quotient ℤG/ℤG·(2 − g) when K is aspherical. Not needed.)
* The idea in one line: 2 − g has augmentation 1, so killing it kills homology; but it is not a unit in
  ℤG, so it does not kill π₂.

**A classical alternative** [expected; standard 3-manifold facts, citations not checked]. Let M be an
aspherical integral homology 3-sphere with π₁ ≠ 1, for instance the Brieskorn sphere Σ(2, 3, 7)
(Seifert fibred over a hyperbolic orbifold, so aspherical with infinite π₁). Then M minus an open ball
is acyclic and π₁(M°) = π₁(M) is torsion-free (aspherical and finite-dimensional), infinite and
nonabelian (perfect and nontrivial). M° is not aspherical. Its universal cover is M̃ minus disjoint balls
indexed by π₁, and Mayer–Vietoris with M̃ contractible embeds ⊕ℤ into H₂. M° is homotopy equivalent to a
2-complex, so the brief's worry is unfounded: 2-complexes need not be aspherical. We use the Higman
version, because it reuses an existing finite model and the group facts the study already relies on.

## 2. The finite model

`tools/finite_t0_acyclic_rows.py` builds X as a poset (open sets are upper sets) [computed]:

* **K**: the 97-point `presentation_complex` model of `finite_poset_constructions.py`. Its base vertex is
  v, and the loop of a is v < e > p < e' > v.
* **The bubble**: a four-point crown C (minima m₀, m₁ below maxima M₀, M₁) placed below v and coned
  above by a point β. This is the non-Hausdorff mapping cylinder of the constant map C → {v}, with a cone
  on C, so its order complex is K ∨ S², up to homotopy.
* **The sphere S**: Γ × F ∪ {b₁, b₂}, where Γ is the eight-point crown, F is the fence 0 < 1 > 2 < 3 > 4,
  b₁ lies above Γ × {0} and b₂ above Γ × {4}. Its order complex is an annulus capped by two discs; the
  computed homology is that of S².
* **The order-preserving map f: S → K ∪ bubble** (checked by the tool):
  * Γ × {0} wraps twice around C;
  * b₁ and b₂ go to β;
  * Γ × {1}, {2}, {3} go to e, p, e', so the tube runs once around a;
  * Γ × {4} wraps once around C, in the same direction. The two ends of the annulus carry opposite
    induced orientations, so this end contributes −ι.
* **X**: the non-Hausdorff mapping cylinder of f, plus one point above S (a cone on S). By McCord and
  Barmak's mapping-cylinder lemma, the order complex is homotopy equivalent to the mapping cone of |f|,
  which is (K ∨ S²) ∪_{|f|} e³. This is the lemma the presentation-complex model already uses.
  145 points; the poset is its own beat-point core.

**The class of f is ±tʲ(2 − t^{±1}).** [proved from the computation] In the universal cover of
"loop ∪ bubble" (≃ S¹ ∨ S²), the coefficient of each lifted bubble is the local degree at a lift of β.
The only preimages of β are b₁ and b₂, with local degrees ±2 and ±1 from the wrapping numbers, on
adjacent sheets. The relative sign is forced by acyclicity: with the opposite sign the class would be
2 + t, and H₂(X) would be ℤ/3. The tool computes ℤ/3 for that control (`opposite_second=True`). As a
cross-check, the n-fold cyclic covers of the local piece (loop, bubble, S and cone, 52 points) have
H₂ = ℤ/(2ⁿ − 1) for n = 1, …, 7. That is |Res(2 − t, tⁿ − 1)|; for 2 + t it would be 2ⁿ − (−1)ⁿ, and the
control gives exactly that.

**Homology** [computed]:
* The reduced integral homology of X vanishes in every degree. Two independent codes agree: the tool's
  sparse unit-pivot elimination, and the evaluator's `integral_homology` through `computed_components`.
* The sparse code agrees with the dense one on the projective plane, the circle models, the bicycle and
  20 random posets (test).

## 3. The six witnesses

Each witness decorates X with beat points, which leave the core and every homotopy coordinate unchanged.
All 32 coordinates are computed by the `evaluate` of `finite_poset_search.py` except the five π₁ and
asphericity coordinates. Those are declared: π₁ = G, not simply connected, nonabelian, infinite,
torsion-free, and not aspherical. The evaluator leaves them undecided. The fixed-point property follows
from rational acyclicity (Lefschetz); the homeomorphism fixed-point property and the automorphism
coordinates are computed.

| Witness | Points | Recipe | rigid | abelian group | semiregular |
|---|---:|---|---|---|---|
| `rigid` | 145 | X (as a `covers` term) | yes | yes | no |
| `rigid-semiregular` | 276 | `semiregularise` X | yes | yes | yes |
| `z2` | 147 | two twins above the cone point | no | yes (ℤ/2) | no |
| `z2-semiregular` | 278 | `semiregularise` (one twin above the cone point) | no | yes | yes |
| `s3` | 148 | three twins above the cone point | no | no (S₃) | no |
| `s3-semiregular` | 279 | `semiregularise` (two twins above the cone point) | no | no | yes |

Each row string is one of the six unsettled rows and lies in `allowed-rows-2320.json`. The recipes are
terms of `finite_poset_constructions.py` (`covers`, `add-beat-points`, `semiregularise`), so `build`
reconstructs them. That module's transfer rules know nothing of X's π₁: the declared component lives in
this tool (`row_of`), which raises an error if the evaluator disagrees with it.

**What a Lean certificate would need.** The homology is a computation. The π₁ facts reuse the Higman
atoms. Non-asphericity needs the ℓ¹ argument above, which is elementary and could also be done with
ℚ-valued formal power series in g, plus Hurewicz in degree 2 for a simply connected (infinite) complex.
That second ingredient is the Hurewicz input of parcel J, or the rule "simply connected ∧ aspherical ⇒
acyclic" for infinite complexes, together with the lifting of the cellular structure to the universal
cover. The asphericity of K is not needed.

## 4. Literature

* Baumslag, Dyer and Heller, *The topology of discrete groups*, §3 (checked against our copy): Higman's
  group as A ∗_C B, with C free of rank two, and acyclic. They attribute the asphericity of its
  presentation complex to Dyer and Vasquez (not checked against the source; not used here).
* Hatcher, *Algebraic Topology*: Prop. 1.26 (π₁ after attaching cells) and Thm 4.32 (Hurewicz). These
  are cited by number; we did not reread the statements.
* No source was found that states the specific combination (acyclic, not aspherical, π₁ infinite,
  torsion-free and nonabelian) as an example. A web search turned up only the punctured Poincaré sphere,
  whose π₁ is finite, and Seifert-fibred homology spheres with infinite π₁ (Wikipedia, "Acyclic space"
  and "Homology sphere"; not checked further). Both the construction in §1 and the punctured-Brieskorn
  example are routine consequences of standard theory, and we present them as such. We make no claim
  of novelty.

## Reproduce

```sh
uv run tools/finite_t0_acyclic_rows.py --check                      # homology of X, local covers
uv run tools/finite_t0_acyclic_rows.py --witnesses work/finite-poset-study/R-witnesses.json   # ~1.5 min
uv run pytest tests/test_finite_t0_acyclic_rows.py -n 0
```

---

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
