/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeamedSheets

/-!
# Regions above a parabola with a sequence removed from the neighbourhoods of the vertex

Let `R` be the closed plane region above the parabola `y = x²`, or its part below the line `y = 1`.
The points `(1/(n+1), 1/(n+1)²)` of the parabola converge to the vertex, and they are extreme
points of the region. We remove them from the neighbourhoods of the vertex, and also take two
copies of the space so obtained, glued along the sequence.

## Main definitions

* `TopologyByExample.PunctureSequence`: the sequence on the parabola.
* `TopologyByExample.ParabolicRegion`: the region above the parabola, with the sequence removed from
  the neighbourhoods of the vertex.
* `TopologyByExample.ParabolicCap`: the same for the bounded region.
* `TopologyByExample.DoubledParabolicCap`: two copies of the cap, glued along the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points `(1/(n+1), 1/(n+1)²)` of the parabola. -/
def PunctureSequence : Set (ℝ × ℝ) :=
  range fun n : ℕ ↦ (1 / ((n : ℝ) + 1), (1 / ((n : ℝ) + 1)) ^ 2)

/-- The closed region above the parabola `y = x²` and in the horizontal strip `y ∈ I`. -/
def parabolicSet (I : Set ℝ) : Set (ℝ × ℝ) := {p | p.1 ^ 2 ≤ p.2 ∧ p.2 ∈ I}

namespace ParabolicSheets

theorem tendsto_punctures :
    Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 1), (1 / ((n : ℝ) + 1)) ^ 2) : ℝ × ℝ)) atTop
      (𝓝 (0, 0)) := by
  have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  exact h.prodMk_nhds (by simpa using h.pow 2)

theorem zero_notMem : ((0, 0) : ℝ × ℝ) ∉ PunctureSequence := by
  rintro ⟨n, hn⟩
  have h : 1 / ((n : ℝ) + 1) = 0 := congrArg Prod.fst hn
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  exact this.ne' h

theorem isCompact_insert : IsCompact (insert (0, 0) PunctureSequence) :=
  tendsto_punctures.isCompact_insert_range

theorem isSigmaCompact_punctures : IsSigmaCompact PunctureSequence := by
  have : PunctureSequence
      = ⋃ n : ℕ, {((1 / ((n : ℝ) + 1), (1 / ((n : ℝ) + 1)) ^ 2) : ℝ × ℝ)} := by
    simp [PunctureSequence, iUnion_singleton_eq_range]
  rw [this]
  exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ isCompact_singleton

theorem convex_parabolicSet {I : Set ℝ} (hI : Convex ℝ I) : Convex ℝ (parabolicSet I) := by
  intro p hp q hq a b ha hb hab
  refine ⟨?_, hI hp.2 hq.2 ha hb hab⟩
  have h1 := hp.1
  have h2 := hq.1
  simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul, Prod.snd_add, Prod.smul_snd]
  have hb' : b = 1 - a := by linarith
  subst hb'
  nlinarith [mul_nonneg (mul_nonneg ha hb) (sq_nonneg (p.1 - q.1)),
    mul_le_mul_of_nonneg_left h1 ha, mul_le_mul_of_nonneg_left h2 hb]

theorem isClosed_parabolicSet {I : Set ℝ} (hI : IsClosed I) : IsClosed (parabolicSet I) := by
  have h : IsClosed {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2} := isClosed_le (by fun_prop) (by fun_prop)
  exact h.inter (hI.preimage continuous_snd)

/-- The points of the parabola are extreme points of the region above it. -/
theorem mem_extremePoints_of_sq {I : Set ℝ} {x : ℝ} (hx : x ^ 2 ∈ I) :
    ((x, x ^ 2) : ℝ × ℝ) ∈ (parabolicSet I).extremePoints ℝ := by
  refine mem_extremePoints.2 ⟨⟨le_rfl, hx⟩, ?_⟩
  rintro ⟨p1, p2⟩ hp ⟨q1, q2⟩ hq ⟨a, b, ha, hb, hab, h⟩
  have h1 : a * p1 + b * q1 = x := congrArg Prod.fst h
  have h2 : a * p2 + b * q2 = x ^ 2 := congrArg Prod.snd h
  have hp1 : p1 ^ 2 ≤ p2 := hp.1
  have hq1 : q1 ^ 2 ≤ q2 := hq.1
  have hb' : b = 1 - a := by linarith
  have hpq : p1 = q1 := by
    have h3 : a * b * (p1 - q1) ^ 2 ≤ 0 := by
      subst hb' h1
      nlinarith [mul_le_mul_of_nonneg_left hp1 ha.le, mul_le_mul_of_nonneg_left hq1 hb.le]
    have h4 : (p1 - q1) ^ 2 ≤ 0 := by
      by_contra! h5
      exact absurd h3 (not_le.2 (by positivity))
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (h4.antisymm (sq_nonneg _)))
  have hx1 : p1 = x := by
    rw [← h1, ← hpq, ← add_mul, hab, one_mul]
  have hq1x : q1 = x := hpq ▸ hx1
  subst hx1
  rw [hq1x] at hq1
  have h5 : a * p1 ^ 2 + b * p1 ^ 2 = p1 ^ 2 := by rw [← add_mul, hab, one_mul]
  have e1 : p2 = p1 ^ 2 := by
    by_contra hne
    have := mul_lt_mul_of_pos_left (lt_of_le_of_ne hp1 (Ne.symm hne)) ha
    linarith [mul_le_mul_of_nonneg_left hq1 hb.le]
  have e2 : q2 = p1 ^ 2 := by
    by_contra hne
    have := mul_lt_mul_of_pos_left (lt_of_le_of_ne hq1 (Ne.symm hne)) hb
    linarith [mul_le_mul_of_nonneg_left hp1 ha.le]
  exact ⟨Prod.ext rfl e1, Prod.ext hq1x e2⟩

theorem insert_subset_extremePoints {I : Set ℝ} (hI : Icc 0 1 ⊆ I) :
    insert (0, 0) PunctureSequence ⊆ (parabolicSet I).extremePoints ℝ := by
  rintro _ (rfl | ⟨n, rfl⟩)
  · simpa using mem_extremePoints_of_sq (I := I) (x := 0) (hI (by simp))
  · refine mem_extremePoints_of_sq (hI ⟨by positivity, pow_le_one₀ (by positivity) ?_⟩)
    rw [div_le_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) n]

/-- The punctures as a subset of the region. -/
abbrev punctures (I : Set ℝ) : Set (parabolicSet I) := Subtype.val ⁻¹' PunctureSequence

/-- The regions above the parabola in a horizontal strip, `Λ` copies of each, with the sequence
removed from the neighbourhoods of the vertex. -/
abbrev Sheets (I : Set ℝ) (Λ : Type) : Type := SeamedSheets (punctures I) Λ

variable {I : Set ℝ} {Λ : Type}

/-- The vertex of the parabola. -/
def vertex (hI : Icc 0 1 ⊆ I) : parabolicSet I := ⟨(0, 0), by simp, hI (by simp)⟩

/-- The `n`th point of the sequence, as a point of the region. -/
def puncture (hI : Icc 0 1 ⊆ I) (n : ℕ) : parabolicSet I :=
  ⟨(1 / ((n : ℝ) + 1), (1 / ((n : ℝ) + 1)) ^ 2),
    extremePoints_subset (insert_subset_extremePoints hI (Or.inr ⟨n, rfl⟩))⟩

theorem vertex_notMem (hI : Icc 0 1 ⊆ I) : vertex hI ∉ punctures I := zero_notMem

theorem vertex_mem_closure (hI : Icc 0 1 ⊆ I) : vertex hI ∈ closure (punctures I) := by
  refine mem_closure_of_tendsto (f := puncture hI) (b := atTop) ?_
    (.of_forall fun n ↦ ⟨n, rfl⟩)
  exact tendsto_subtype_rng.2 tendsto_punctures

theorem subset_extremePoints (hI : Icc 0 1 ⊆ I) :
    PunctureSequence ⊆ (parabolicSet I).extremePoints ℝ :=
  (subset_insert _ _).trans (insert_subset_extremePoints hI)

theorem nontrivial (hI : Icc 0 1 ⊆ I) : Nontrivial (parabolicSet I) :=
  ⟨⟨vertex hI, puncture hI 0, fun h ↦ vertex_notMem hI (h ▸ ⟨0, rfl⟩)⟩⟩

theorem insert_vertex (hI : Icc 0 1 ⊆ I) :
    insert (vertex hI) (punctures I) = Subtype.val ⁻¹' insert (0, 0) PunctureSequence := by
  ext x
  simp [vertex, Subtype.ext_iff]

theorem dense_compl_insert (hI : Icc 0 1 ⊆ I) (hIc : Convex ℝ I) :
    Dense (insert (vertex hI) (punctures I))ᶜ := by
  have := nontrivial hI
  rw [insert_vertex]
  exact SeamedSheets.dense_compl_of_subset_extremePoints (convex_parabolicSet hIc)
    (insert_subset_extremePoints hI)

theorem dense_compl (hI : Icc 0 1 ⊆ I) (hIc : Convex ℝ I) : Dense (punctures I)ᶜ :=
  (dense_compl_insert hI hIc).mono (compl_subset_compl.2 (subset_insert _ _))

theorem isClosed_insert (hI : Icc 0 1 ⊆ I) : IsClosed (insert (vertex hI) (punctures I)) := by
  rw [insert_vertex]
  exact isCompact_insert.isClosed.preimage continuous_subtypeVal

theorem mk_parabolicSet (hI : Icc 0 1 ⊆ I) :
    Cardinal.mk (parabolicSet I) = Cardinal.continuum := by
  refine le_antisymm ((Cardinal.mk_set_le _).trans
    (by simp [Cardinal.mk_real])) ?_
  rw [← Cardinal.mk_Icc_real (zero_lt_one' ℝ)]
  refine Cardinal.mk_le_of_injective (f := fun y : Icc (0 : ℝ) 1 ↦
    (⟨(0, y), by simpa using y.property.1, hI y.property⟩ : parabolicSet I)) fun y z h ↦ ?_
  exact Subtype.ext (congrArg (fun p : parabolicSet I ↦ (p : ℝ × ℝ).2) h)

theorem isSigmaCompact_punctures' (hI : Icc 0 1 ⊆ I) : IsSigmaCompact (punctures I) := by
  rw [Subtype.isSigmaCompact_iff, Subtype.image_preimage_coe, inter_eq_right.2
    ((subset_extremePoints hI).trans extremePoints_subset)]
  exact isSigmaCompact_punctures

theorem isSigmaCompact_compl (hI : Icc 0 1 ⊆ I) (hIc : IsClosed I) :
    IsSigmaCompact (punctures I)ᶜ := by
  have : LocallyCompactSpace (parabolicSet I) := (isClosed_parabolicSet hIc).locallyCompactSpace
  have hO : IsOpen (insert (vertex hI) (punctures I))ᶜ := (isClosed_insert hI).isOpen_compl
  have : LocallyCompactSpace ↥(insert (vertex hI) (punctures I))ᶜ := hO.locallyCompactSpace
  have h1 : IsSigmaCompact (insert (vertex hI) (punctures I))ᶜ :=
    isSigmaCompact_iff_sigmaCompactSpace.2 inferInstance
  have h2 : (punctures I)ᶜ
      = ⋃ b : Bool, cond b {vertex hI} (insert (vertex hI) (punctures I))ᶜ := by
    rw [← union_eq_iUnion]
    ext x
    by_cases hx : x = vertex hI
    · simpa [hx] using vertex_notMem hI
    · simp [hx]
  rw [h2]
  exact isSigmaCompact_iUnion _ fun b ↦ by
    cases b
    · exact h1
    · exact isCompact_singleton.isSigmaCompact

/-! ### Properties of the sheets -/

section Laws

variable [Nonempty Λ]

theorem pathConnectedSpace (hI : Icc 0 1 ⊆ I) (hIc : Convex ℝ I) :
    PathConnectedSpace (Sheets I Λ) :=
  SeamedSheets.pathConnectedSpace (convex_parabolicSet hIc) (subset_extremePoints hI) ⟨_, 0, rfl⟩

theorem locallyPathConnectedSpace (hI : Icc 0 1 ⊆ I) (hIc : Convex ℝ I) :
    LocallyPathConnectedSpace (Sheets I Λ) :=
  SeamedSheets.locallyPathConnectedSpace (convex_parabolicSet hIc) (subset_extremePoints hI)

theorem not_regularSpace (hI : Icc 0 1 ⊆ I) (hIc : Convex ℝ I) : ¬ RegularSpace (Sheets I Λ) :=
  SeamedSheets.not_regularSpace (dense_compl hI hIc) (vertex_mem_closure hI) (vertex_notMem hI)

theorem sigmaCompactSpace [Countable Λ] (hI : Icc 0 1 ⊆ I) (hIc : IsClosed I) :
    SigmaCompactSpace (Sheets I Λ) :=
  SeamedSheets.sigmaCompactSpace (isSigmaCompact_punctures' hI) (isSigmaCompact_compl hI hIc)

theorem not_isMeagre_univ (hI : Icc 0 1 ⊆ I) (hIc : IsClosed I) (hIv : Convex ℝ I) :
    ¬ IsMeagre (univ : Set (Sheets I Λ)) := by
  have : LocallyCompactSpace (parabolicSet I) := (isClosed_parabolicSet hIc).locallyCompactSpace
  have : Nonempty (parabolicSet I) := ⟨vertex hI⟩
  exact SeamedSheets.not_isMeagre_univ (isClosed_insert hI).isOpen_compl
    (dense_compl_insert hI hIv).nonempty
    (disjoint_compl_left_iff_subset.2 (subset_insert _ _))

theorem mk_eq_continuum [Countable Λ] (hI : Icc 0 1 ⊆ I) :
    Cardinal.mk (Sheets I Λ) = Cardinal.continuum :=
  SeamedSheets.mk_eq_continuum (mk_parabolicSet hI)

theorem not_hasCountableDispersionSet (hI : Icc 0 1 ⊆ I) :
    ¬ HasCountableDispersionSet (Sheets I Λ) := by
  have hmem : ∀ z : unitInterval × unitInterval,
      ((-(1 + (z.1 : ℝ)) / 4, (1 + (z.2 : ℝ)) / 2) : ℝ × ℝ) ∈ parabolicSet I := by
    rintro ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩
    exact ⟨by change (-(1 + s) / 4) ^ 2 ≤ (1 + t) / 2; nlinarith,
      hI ⟨by change 0 ≤ (1 + t) / 2; linarith, by change (1 + t) / 2 ≤ 1; linarith⟩⟩
  refine SeamedSheets.not_hasCountableDispersionSet (g := fun z ↦ ⟨_, hmem z⟩)
    (Continuous.subtype_mk (by fun_prop) _) (fun z w h ↦ ?_) ?_
  · have h' := congrArg Subtype.val h
    have h1 : -(1 + (z.1 : ℝ)) / 4 = -(1 + (w.1 : ℝ)) / 4 := congrArg Prod.fst h'
    have h2 : (1 + (z.2 : ℝ)) / 2 = (1 + (w.2 : ℝ)) / 2 := congrArg Prod.snd h'
    exact Prod.ext (Subtype.ext (by linarith)) (Subtype.ext (by linarith))
  · rintro z ⟨n, hn⟩
    have h1 : 1 / ((n : ℝ) + 1) = -(1 + (z.1 : ℝ)) / 4 := congrArg Prod.fst hn
    have h2 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith [z.1.property.1]

end Laws

end ParabolicSheets

open ParabolicSheets

/-- The closed region above a parabola, with a sequence on the parabola removed from the
neighbourhoods of its limit, the vertex. -/
abbrev ParabolicRegion : Type := Sheets univ Unit

/-- The region between a parabola and a horizontal line, with a sequence on the parabola removed
from the neighbourhoods of its limit, the vertex. -/
abbrev ParabolicCap : Type := Sheets (Icc 0 1) Unit

/-- Two copies of `ParabolicCap`, glued along the sequence of removed points. -/
abbrev DoubledParabolicCap : Type := Sheets (Icc 0 1) Bool

theorem functionallyHausdorffSpace_coe (S : Set (ℝ × ℝ)) : FunctionallyHausdorffSpace S := by
  refine functionallyHausdorffSpace_iff_real.2 fun x y hxy ↦ ?_
  by_cases h : (x : ℝ × ℝ).1 = (y : ℝ × ℝ).1
  · exact ⟨⟨fun z ↦ (z : ℝ × ℝ).2, by fun_prop⟩, fun h' ↦ hxy (Subtype.ext (Prod.ext h h'))⟩
  · exact ⟨⟨fun z ↦ (z : ℝ × ℝ).1, by fun_prop⟩, h⟩

theorem isCompact_parabolicSet : IsCompact (parabolicSet (Icc 0 1)) := by
  refine (isCompact_Icc (a := ((-1, 0) : ℝ × ℝ)) (b := (1, 1))).of_isClosed_subset
    (isClosed_parabolicSet isClosed_Icc) fun p hp ↦ ?_
  have h1 : p.1 ^ 2 ≤ 1 := hp.1.trans hp.2.2
  exact ⟨⟨by nlinarith, hp.2.1⟩, ⟨by nlinarith, hp.2.2⟩⟩

instance compactSpace_parabolicSet : CompactSpace (parabolicSet (Icc 0 1)) :=
  isCompact_iff_compactSpace.1 isCompact_parabolicSet

namespace ParabolicRegion

instance : FunctionallyHausdorffSpace ParabolicRegion :=
  have := functionallyHausdorffSpace_coe (parabolicSet univ)
  SeamedSheets.functionallyHausdorffSpace

instance : SecondCountableTopology ParabolicRegion := SeamedSheets.secondCountableTopology

instance : SigmaCompactSpace ParabolicRegion := sigmaCompactSpace (subset_univ _) isClosed_univ

instance : PathConnectedSpace ParabolicRegion := pathConnectedSpace (subset_univ _) convex_univ

instance : LocallyPathConnectedSpace ParabolicRegion :=
  locallyPathConnectedSpace (subset_univ _) convex_univ

theorem not_regularSpace : ¬ RegularSpace ParabolicRegion :=
  ParabolicSheets.not_regularSpace (subset_univ _) convex_univ

theorem not_semiregularSpace : ¬ SemiregularSpace ParabolicRegion :=
  SeamedSheets.not_semiregularSpace (dense_compl (subset_univ _) convex_univ)
    (vertex_mem_closure (subset_univ _)) (vertex_notMem (subset_univ _))

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set ParabolicRegion) :=
  ParabolicSheets.not_isMeagre_univ (subset_univ _) isClosed_univ convex_univ

theorem mk_eq_continuum : Cardinal.mk ParabolicRegion = Cardinal.continuum :=
  ParabolicSheets.mk_eq_continuum (subset_univ _)

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet ParabolicRegion :=
  ParabolicSheets.not_hasCountableDispersionSet (subset_univ _)

/-- The height is an unbounded continuous function. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace ParabolicRegion := by
  refine SeamedSheets.not_pseudocompactSpace fun h ↦ ?_
  obtain ⟨C, hC⟩ := (h.bddAbove_and_bddBelow_range ⟨fun z ↦ (z : ℝ × ℝ).2, by fun_prop⟩).1
  have h1 : |C| + 1 ≤ C := hC ⟨⟨(0, |C| + 1), by
    change (0 : ℝ) ^ 2 ≤ |C| + 1
    have := abs_nonneg C
    norm_num
    linarith, mem_univ _⟩, rfl⟩
  linarith [le_abs_self C]

end ParabolicRegion

/-- The interval of heights of the caps. -/
theorem convex_heights : Convex ℝ (Icc (0 : ℝ) 1) := convex_Icc 0 1

namespace ParabolicCap

instance : FunctionallyHausdorffSpace ParabolicCap :=
  have := functionallyHausdorffSpace_coe (parabolicSet (Icc 0 1))
  SeamedSheets.functionallyHausdorffSpace

instance : SecondCountableTopology ParabolicCap := SeamedSheets.secondCountableTopology

instance : SigmaCompactSpace ParabolicCap := sigmaCompactSpace Subset.rfl isClosed_Icc

instance : PathConnectedSpace ParabolicCap := pathConnectedSpace Subset.rfl convex_heights

instance : LocallyPathConnectedSpace ParabolicCap :=
  locallyPathConnectedSpace Subset.rfl convex_heights

instance : PseudocompactSpace ParabolicCap :=
  SeamedSheets.pseudocompactSpace (dense_compl Subset.rfl convex_heights)

theorem not_regularSpace : ¬ RegularSpace ParabolicCap :=
  ParabolicSheets.not_regularSpace Subset.rfl convex_heights

theorem not_semiregularSpace : ¬ SemiregularSpace ParabolicCap :=
  SeamedSheets.not_semiregularSpace (dense_compl Subset.rfl convex_heights)
    (vertex_mem_closure Subset.rfl) (vertex_notMem Subset.rfl)

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set ParabolicCap) :=
  ParabolicSheets.not_isMeagre_univ Subset.rfl isClosed_Icc convex_heights

theorem mk_eq_continuum : Cardinal.mk ParabolicCap = Cardinal.continuum :=
  ParabolicSheets.mk_eq_continuum Subset.rfl

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet ParabolicCap :=
  ParabolicSheets.not_hasCountableDispersionSet Subset.rfl

end ParabolicCap

namespace DoubledParabolicCap

instance : SemiregularSpace DoubledParabolicCap :=
  SeamedSheets.semiregularSpace (dense_compl Subset.rfl convex_heights)

instance : SecondCountableTopology DoubledParabolicCap := SeamedSheets.secondCountableTopology

instance : SigmaCompactSpace DoubledParabolicCap := sigmaCompactSpace Subset.rfl isClosed_Icc

instance : PathConnectedSpace DoubledParabolicCap := pathConnectedSpace Subset.rfl convex_heights

instance : LocallyPathConnectedSpace DoubledParabolicCap :=
  locallyPathConnectedSpace Subset.rfl convex_heights

instance : PseudocompactSpace DoubledParabolicCap :=
  SeamedSheets.pseudocompactSpace (dense_compl Subset.rfl convex_heights)

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace DoubledParabolicCap :=
  SeamedSheets.not_stronglyConnectedSpace (f := fun z ↦ (z : ℝ × ℝ).2) (by fun_prop)
    (x := vertex Subset.rfl) (y := puncture Subset.rfl 0) (by norm_num [vertex, puncture])

theorem not_t25Space : ¬ T25Space DoubledParabolicCap :=
  SeamedSheets.not_t25Space (dense_compl Subset.rfl convex_heights)
    (vertex_mem_closure Subset.rfl) (vertex_notMem Subset.rfl)

theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set DoubledParabolicCap) :=
  ParabolicSheets.not_isMeagre_univ Subset.rfl isClosed_Icc convex_heights

theorem mk_eq_continuum : Cardinal.mk DoubledParabolicCap = Cardinal.continuum :=
  ParabolicSheets.mk_eq_continuum Subset.rfl

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet DoubledParabolicCap :=
  ParabolicSheets.not_hasCountableDispersionSet Subset.rfl

end DoubledParabolicCap

end TopologyByExample
