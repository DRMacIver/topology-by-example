/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.NullAdditive

/-!
# Box-counting null sets are null-additive

Machinery for TBE-OP-1003 (the sufficiency half), in the form adapted to the
known proofs of the converse direction, where the pieces of a cover may depend on the scales.

`IsBoxNull X` says: for every sequence of scales `δ k > 0` and every sequence of bounds
`B k → ∞`, the set `X` is a countable union of pieces `S j` each of which, for all large `k`, is
covered by at most `B k` balls of radius `δ k`. `IsBoxNull2` is the planar analogue, with
coordinatewise distances (open squares). We prove

* `HasSmallCovers.isBoxNull`: small covers with bound `id` give `IsBoxNull`;
* `IsBoxNull.prod`: `IsBoxNull X → IsBoxNull Y → IsBoxNull2 (X ×ˢ Y)` (bounds `Nat.sqrt (B k)`);
* `isNull2_add_of_isBoxNull2`: `IsBoxNull2 Z → IsNull2 N → IsNull2 (Z + N)`;
* `nullAdditiveProduct_of_isBoxNull`: the conclusion of the catalogue statement of TBE-OP-1003
  for `X` and `Y` with `IsBoxNull X` and `IsBoxNull Y`.

That every null-additive subset of the line satisfies `IsBoxNull` is proved in the file
`Necessity`, by our own adaptation to the reals of the scheme of S. Shelah, *Every null-additive
set is meager-additive*, together with the counting step of O. Zindulka, *Null-additive sets and
packing measures* (preprint).
The proofs below are our own direct arguments; the Borel–Cantelli step is
`isNull2_add_core`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- `IsBoxNull X`: for all scales `δ k > 0` and all bounds `B k → ∞`, `X` is covered by
countably many pieces `S j`, each covered for all large `k` by at most `B k` balls of radius
`δ k`. -/
def IsBoxNull (X : Set ℝ) : Prop :=
  ∀ δ : ℕ → ℝ, (∀ k, 0 < δ k) → ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set ℝ, X ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset ℝ, F.card ≤ B k ∧ S j ⊆ ⋃ y ∈ F, ball y (δ k)

/-- The planar analogue of `IsBoxNull`, with distances measured coordinatewise: each piece is,
for all large `k`, covered by at most `B k` open squares of half-side `δ k`. -/
def IsBoxNull2 (Z : Set (ℝ × ℝ)) : Prop :=
  ∀ δ : ℕ → ℝ, (∀ k, 0 < δ k) → ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set (ℝ × ℝ), Z ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset (ℝ × ℝ), F.card ≤ B k ∧
        S j ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < δ k ∧ |z.2 - y.2| < δ k}

/-- Small covers with bound `id` give `IsBoxNull`: the pieces are the sets of points covered
from stage `j` on, and at scale `k` one uses the net of stage `B k`. -/
theorem HasSmallCovers.isBoxNull {X : Set ℝ} (H : HasSmallCovers id X) : IsBoxNull X := by
  intro δ hδ B hB
  have hK : ∀ n, ∃ K, ∀ k ≥ K, n < B k := fun n =>
    eventually_atTop.1 (tendsto_atTop.1 hB (n + 1))
  choose K hK using hK
  have hε := fun n => exists_pos_le_finset (range (K n)) δ hδ
  choose ε hεpos hεle using hε
  obtain ⟨F, hF, hcov⟩ := H ε hεpos
  refine ⟨fun j => {x | ∀ n ≥ j, ∃ y ∈ F n, |x - y| < ε n}, fun x hx => ?_, fun j => ?_⟩
  · obtain ⟨j, hj⟩ := eventually_atTop.1 (hcov x hx)
    exact mem_iUnion.2 ⟨j, hj⟩
  · filter_upwards [tendsto_atTop.1 hB j] with k hk
    refine ⟨F (B k), hF (B k), fun x hx => ?_⟩
    obtain ⟨y, hy, hxy⟩ := hx (B k) hk
    have hkK : k < K (B k) := by
      by_contra hcon
      exact lt_irrefl _ (hK (B k) k (not_lt.1 hcon))
    have := hεle (B k) k (Finset.mem_range.2 hkK)
    exact mem_iUnion₂.2 ⟨y, hy, by rw [mem_ball, Real.dist_eq]; linarith⟩

/-- `Nat.sqrt` of a sequence tending to infinity tends to infinity. -/
theorem tendsto_sqrt_comp {B : ℕ → ℕ} (hB : Tendsto B atTop atTop) :
    Tendsto (fun k => Nat.sqrt (B k)) atTop atTop := by
  refine tendsto_atTop.2 fun m => ?_
  filter_upwards [tendsto_atTop.1 hB (m * m)] with k hk
  exact Nat.le_sqrt.2 hk

/-- Products of box-null sets of reals are box-null in the plane. -/
theorem IsBoxNull.prod {X Y : Set ℝ} (hX : IsBoxNull X) (hY : IsBoxNull Y) :
    IsBoxNull2 (X ×ˢ Y) := by
  intro δ hδ B hB
  obtain ⟨S, hXS, hS⟩ := hX δ hδ _ (tendsto_sqrt_comp hB)
  obtain ⟨T, hYT, hT⟩ := hY δ hδ _ (tendsto_sqrt_comp hB)
  refine ⟨fun j => S (Nat.unpair j).1 ×ˢ T (Nat.unpair j).2, fun z hz => ?_, fun j => ?_⟩
  · obtain ⟨m, hm⟩ := mem_iUnion.1 (hXS hz.1)
    obtain ⟨m', hm'⟩ := mem_iUnion.1 (hYT hz.2)
    exact mem_iUnion.2 ⟨Nat.pair m m', by simpa [Nat.unpair_pair] using And.intro hm hm'⟩
  · filter_upwards [hS (Nat.unpair j).1, hT (Nat.unpair j).2] with k ⟨F, hF, hFS⟩ ⟨G, hG, hGT⟩
    refine ⟨F ×ˢ G, ?_, fun z hz => ?_⟩
    · rw [Finset.card_product]
      exact (Nat.mul_le_mul hF hG).trans (Nat.sqrt_le _)
    · obtain ⟨f, hf, hzf⟩ := mem_iUnion₂.1 (hFS hz.1)
      obtain ⟨g, hg, hzg⟩ := mem_iUnion₂.1 (hGT hz.2)
      rw [mem_ball, Real.dist_eq] at hzf hzg
      exact mem_iUnion₂.2 ⟨(f, g), Finset.mem_product.2 ⟨hf, hg⟩, hzf, hzg⟩

/-- A set covered for all large `k` by finite sets `F` with at most `h k` points (within `ε k`
coordinatewise) is covered in the indexed form used by `isNull2_add_core`. -/
theorem exists_seq_of_eventually {Z : Set (ℝ × ℝ)} {h : ℕ → ℕ} {ε : ℕ → ℝ}
    (H : ∀ᶠ k in atTop, ∃ F : Finset (ℝ × ℝ), F.card ≤ h k ∧
      Z ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < ε k ∧ |z.2 - y.2| < ε k}) :
    ∃ y : ℕ → ℕ → ℝ × ℝ, ∀ z ∈ Z, ∀ᶠ k in atTop,
      ∃ i < h k, |z.1 - (y k i).1| < ε k ∧ |z.2 - (y k i).2| < ε k := by
  obtain ⟨K, hK⟩ := eventually_atTop.1 H
  have hex : ∀ k, ∃ F : Finset (ℝ × ℝ), K ≤ k → F.card ≤ h k ∧
      Z ⊆ ⋃ y ∈ F, {z | |z.1 - y.1| < ε k ∧ |z.2 - y.2| < ε k} := by
    intro k
    by_cases hk : K ≤ k
    · obtain ⟨F, hF⟩ := hK k hk
      exact ⟨F, fun _ => hF⟩
    · exact ⟨∅, fun h' => absurd h' hk⟩
  choose G hGspec using hex
  refine ⟨fun k i => (G k).toList.getD i 0, fun z hz => ?_⟩
  filter_upwards [eventually_ge_atTop K] with k hk
  have hG := hGspec k hk
  obtain ⟨w, hw, h₁, h₂⟩ := mem_iUnion₂.1 (hG.2 hz)
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
  refine ⟨i, lt_of_lt_of_le (by simpa using hi) hG.1, ?_⟩
  rw [List.getD_eq_getElem _ _ hi]
  exact ⟨h₁, h₂⟩

/-- **Box-null sets are null-additive.** If `IsBoxNull2 Z`, then `Z + N` is null for every
planar null set `N`. -/
theorem isNull2_add_of_isBoxNull2 {Z N : Set (ℝ × ℝ)} (hZ : IsBoxNull2 Z) (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  obtain ⟨ε, hεpos, hcore⟩ := isNull2_add_core (fun k => k + 1) hN
  obtain ⟨S, hZS, hS⟩ := hZ ε hεpos (fun k => k + 1) (tendsto_add_atTop_nat 1)
  have hpiece : ∀ j, IsNull2 {p : ℝ × ℝ | ∃ q ∈ S j, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
    fun j => by
      obtain ⟨y, hy⟩ := exists_seq_of_eventually (hS j)
      exact hcore (S j) y hy
  refine (isNull2_iUnion hpiece).mono ?_
  rintro _ ⟨q, hq, t, ht, rfl⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hZS hq)
  exact mem_iUnion.2 ⟨j, q, hj, t, ht, rfl⟩

/-- **Box-null sets have null-additive products.** If `IsBoxNull X` and `IsBoxNull Y`, then
`X ×ˢ Y + N` is null for every planar null set `N`: the conclusion of the catalogue statement of
TBE-OP-1003 for such `X` and `Y`. -/
theorem nullAdditiveProduct_of_isBoxNull {X Y : Set ℝ} (hX : IsBoxNull X) (hY : IsBoxNull Y)
    {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
  isNull2_add_of_isBoxNull2 (hX.prod hY) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
