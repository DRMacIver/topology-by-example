/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Operators.IliadisAbsolute
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SwingleMillerMainClosures

/-!
# Iliadis absolutes of products with the rationals

Applying `IliadisAbsolute.Space` to `K × ℚ` for compact Hausdorff spaces `K` yields
extremally disconnected, regular Hausdorff, `σ`-compact, non-compact, meagre spaces that
contain `βℕ` (hence are not anticompact, not completely normal, and not countably tight),
while preserving `ccc`, non-separability, and cardinality bounds:

* `IliadisMeasureRationals`: `E(MeasureAlgebraStoneSpace × ℚ)` — ccc, non-separable,
  cardinality `≤ 2^𝔠`.
* `IliadisMeasureTwoToCRationals`: `E(MeasureAlgebraTwoToC × ℚ)` — ccc, non-separable,
  cardinality `> 2^𝔠`.
* `IliadisBetaUncountableRationals`: `E(βD(𝔠) × ℚ)` — non-ccc, cardinality `> 2^𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.IliadisSpaces

section ProdRat

variable {K : Type} [TopologicalSpace K]

/-- Every singleton `{q}` in `ℚ` has empty interior. -/
private theorem interior_singleton_rat (q : ℚ) : interior ({q} : Set ℚ) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  have hxq : x = q := mem_singleton_iff.1 (interior_subset hx)
  subst hxq
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior x hx
  obtain ⟨r, hqr, hrε⟩ := exists_rat_btwn (lt_add_of_pos_right (x : ℝ) hε)
  have hr_ball : r ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, Rat.dist_eq, abs_of_pos (sub_pos.2 hqr)]
    linarith
  have hrq : r = x := mem_singleton_iff.1 (interior_subset (hball hr_ball))
  subst hrq
  linarith

/-- `ℚ` is not compact. -/
private theorem not_compactSpace_rat : ¬CompactSpace ℚ := by
  intro hc
  have hbdd : Bornology.IsBounded (Set.univ : Set ℚ) := isCompact_univ.isBounded
  obtain ⟨R, hR⟩ := (Metric.isBounded_iff_subset_closedBall (0 : ℚ)).1 hbdd
  obtain ⟨n, hn⟩ := exists_nat_gt R
  have hmem : ((n : ℚ)) ∈ Metric.closedBall (0 : ℚ) R := hR (mem_univ _)
  rw [Metric.mem_closedBall, Rat.dist_eq, Rat.cast_zero, sub_zero, Rat.cast_natCast,
    abs_of_nonneg (Nat.cast_nonneg n)] at hmem
  linarith

/-- For compact `K`, `K × ℚ` is `σ`-compact. -/
private theorem sigmaCompactSpace_prod_rat [CompactSpace K] : SigmaCompactSpace (K × ℚ) := by
  have hcomp : ∀ q : ℚ, IsCompact ((Set.univ : Set K) ×ˢ ({q} : Set ℚ)) := fun q ↦
    isCompact_univ.prod isCompact_singleton
  let e : ℕ ≃ ℚ := (Cardinal.eq.1 (by simp)).some
  refine ⟨⟨fun n ↦ (Set.univ : Set K) ×ˢ ({e n} : Set ℚ), fun n ↦ hcomp (e n), ?_⟩⟩
  ext ⟨x, q⟩
  simp only [mem_iUnion, mem_prod, mem_univ, true_and, mem_singleton_iff, iff_true]
  exact ⟨e.symm q, by simp⟩

/-- For nonempty `K`, `K × ℚ` is not compact. -/
private theorem not_compactSpace_prod_rat [Nonempty K] : ¬CompactSpace (K × ℚ) := by
  intro hc
  apply not_compactSpace_rat
  rw [← isCompact_univ_iff]
  have hsurj : Surjective (Prod.snd : K × ℚ → ℚ) := fun q ↦ ⟨(Classical.arbitrary K, q), rfl⟩
  rw [← hsurj.range_eq]
  exact isCompact_range continuous_snd

/-- For regular Hausdorff `K`, `E(K × ℚ)` is meagre. -/
private theorem isMeagre_iliadis_prod_rat [T2Space K] [RegularSpace K] :
    IsMeagre (Set.univ : Set (IliadisAbsolute.Space (K × ℚ))) := by
  refine IliadisAbsolute.isMeagre_univ (fun q : ℚ ↦ (Set.univ : Set K) ×ˢ ({q} : Set ℚ))
    (fun q ↦ isClosed_univ.prod isClosed_singleton) (fun q ↦ ?_) (by ext ⟨x, q⟩; simp)
  rw [interior_prod_eq, interior_singleton_rat, prod_empty]

/-- If `K` is ccc, then `K × ℚ` is ccc (since `ℚ` is second countable). -/
private theorem ccc_prod_rat
    (hccc : ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (K × ℚ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  obtain ⟨B, hBcnt, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis ℚ
  have hpick : ∀ s : S, ∃ (U : Set K) (b : Set ℚ),
      IsOpen U ∧ U.Nonempty ∧ b ∈ B ∧ b.Nonempty ∧ U ×ˢ b ⊆ s.val := by
    rintro ⟨s, hs⟩
    obtain ⟨hso, ⟨⟨x, q⟩, hxq⟩⟩ := hSo s hs
    obtain ⟨U, V, hUo, hVo, hxU, hqV, hUV⟩ := isOpen_prod_iff.1 hso x q hxq
    obtain ⟨b, hbB, hqb, hbV⟩ := hBbasis.exists_subset_of_mem_open hqV hVo
    exact ⟨U, b, hUo, ⟨x, hxU⟩, hbB, ⟨q, hqb⟩, (prod_mono Subset.rfl hbV).trans hUV⟩
  choose fU fb hfUo hfUne hfbB hfbne hsub using hpick
  have hfib : ∀ b ∈ B, {s : S | fb s = b}.Countable := by
    intro b _
    let T : Set S := {s : S | fb s = b}
    have hinj : InjOn fU T := by
      intro s₁ hs₁ s₂ hs₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hfUne s₁
      have hx2 : x ∈ fU s₂ := heq ▸ hx
      obtain ⟨q, hq⟩ := hfbne s₁
      have hq2 : q ∈ fb s₂ := (hs₁.trans hs₂.symm) ▸ hq
      exact Set.disjoint_left.1 (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hne))
        (hsub s₁ (mk_mem_prod hx hq)) (hsub s₂ (mk_mem_prod hx2 hq2))
    have hdisj : (fU '' T).PairwiseDisjoint id := by
      rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun h ↦ hne (congrArg fU h)
      change Disjoint (fU s₁) (fU s₂)
      rw [Set.disjoint_left]
      intro x hx1 hx2
      obtain ⟨q, hq⟩ := hfbne s₁
      have hq2 : q ∈ fb s₂ := (hs₁.trans hs₂.symm) ▸ hq
      exact Set.disjoint_left.1 (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne))
        (hsub s₁ (mk_mem_prod hx1 hq)) (hsub s₂ (mk_mem_prod hx2 hq2))
    have himg : (fU '' T).Countable := hccc (fU '' T)
      (by rintro _ ⟨s, _, rfl⟩; exact ⟨hfUo s, hfUne s⟩) hdisj
    exact countable_of_injective_of_countable_image hinj himg
  have hcov : (Set.univ : Set S) = ⋃ b ∈ B, {s : S | fb s = b} := by
    ext s
    simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    exact ⟨fb s, hfbB s, rfl⟩
  have huniv_cnt : (Set.univ : Set S).Countable := by
    rw [hcov]
    exact hBcnt.biUnion hfib
  exact countable_coe_iff.1 (countable_univ_iff.1 huniv_cnt)

/-- If `K` is not ccc, then `K × ℚ` is not ccc. -/
private theorem not_ccc_prod_rat
    (hnc : ¬∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ¬∀ S : Set (Set (K × ℚ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  apply hnc
  intro S hSo hSd
  let g : S → Set (K × ℚ) := fun s ↦ Prod.fst ⁻¹' s.val
  have hg_inj : Injective g := by
    intro s₁ s₂ heq
    apply Subtype.ext
    ext x
    have := Set.ext_iff.1 heq (x, (0 : ℚ))
    simpa [g] using this
  have hrc : (range g).Countable := hccc (range g)
    (by
      rintro _ ⟨s, rfl⟩
      obtain ⟨hso, ⟨x, hx⟩⟩ := hSo s.val s.property
      exact ⟨hso.preimage continuous_fst, ⟨(x, 0), hx⟩⟩)
    (by
      rintro _ ⟨s₁, rfl⟩ _ ⟨s₂, rfl⟩ hne
      have hsne : s₁ ≠ s₂ := fun h ↦ hne (congrArg g h)
      exact (hSd s₁.property s₂.property (Subtype.coe_ne_coe.2 hsne)).preimage Prod.fst)
  have hSc : Countable S :=
    (countable_coe_iff.2 hrc).of_equiv _ (Equiv.ofInjective g hg_inj).symm
  exact countable_coe_iff.1 hSc

/-- If `K` is not separable, then `K × ℚ` is not separable. -/
private theorem not_separableSpace_prod_rat (hns : ¬SeparableSpace K) :
    ¬SeparableSpace (K × ℚ) := by
  intro hs
  have hsurj : Surjective (Prod.fst : K × ℚ → K) := fun x ↦ ⟨(x, 0), rfl⟩
  exact hns (hsurj.denseRange.separableSpace continuous_fst)

/-- If `K` has weight at most `𝔠`, so does `K × ℚ`. -/
private theorem weightAtMostContinuum_prod_rat (hw : WeightAtMostContinuum K) :
    WeightAtMostContinuum (K × ℚ) := by
  obtain ⟨BK, hBKbasis, hBKcard⟩ := hw.out
  obtain ⟨BQ, hBQcnt, _, hBQbasis⟩ := TopologicalSpace.exists_countable_basis ℚ
  let B : Set (Set (K × ℚ)) := image2 Set.prod BK BQ
  have hBbasis : IsTopologicalBasis B := hBKbasis.prod hBQbasis
  have hBcard : #B ≤ 𝔠 := by
    have h1 : #B ≤ #(BK × BQ) := by
      have hsurj : Surjective (fun p : BK × BQ ↦
          (⟨p.1.val ×ˢ p.2.val, mem_image2_of_mem p.1.property p.2.property⟩ : B)) := by
        rintro ⟨_, ⟨u, hu, v, hv, rfl⟩⟩
        exact ⟨(⟨u, hu⟩, ⟨v, hv⟩), rfl⟩
      exact Cardinal.mk_le_of_surjective hsurj
    have hBQle : #BQ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hBQcnt
    calc
      #B ≤ #(BK × BQ) := h1
      _ = #BK * #BQ := by rw [Cardinal.mk_prod]; simp only [Cardinal.lift_id]
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBKcard hBQle
      _ ≤ 𝔠 := mul_le_of_le aleph0_le_continuum le_rfl aleph0_le_continuum
  exact ⟨⟨B, hBbasis, hBcard⟩⟩

/-- For infinite compact `K`, `K × {0}` is an infinite compact subset of `K × ℚ`. -/
private theorem containsBetaNat_iliadis_prod_rat [CompactSpace K] [T2Space K]
    (hinf : ¬Finite K) :
    ContainsBetaNat (IliadisAbsolute.Space (K × ℚ)) := by
  have : Infinite K := not_finite_iff_infinite.1 hinf
  have hKc : IsCompact ((Set.univ : Set K) ×ˢ ({(0 : ℚ)} : Set ℚ)) :=
    isCompact_univ.prod isCompact_singleton
  have hKinf : ((Set.univ : Set K) ×ˢ ({(0 : ℚ)} : Set ℚ)).Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun x : K ↦ (x, (0 : ℚ)))
      (fun _ _ h ↦ congrArg Prod.fst h) fun _ ↦ ⟨trivial, rfl⟩
  exact IliadisAbsolute.containsBetaNat hKc hKinf

/-- Lower cardinality bound `#K ≤ #(IliadisAbsolute.Space (K × ℚ))`. -/
private theorem mk_le_iliadis_prod_rat :
    #K ≤ #(IliadisAbsolute.Space (K × ℚ)) := by
  have h1 : #K ≤ #(K × ℚ) :=
    Cardinal.mk_le_of_injective (f := fun x : K ↦ (x, (0 : ℚ))) (fun _ _ h ↦ congrArg Prod.fst h)
  exact h1.trans IliadisAbsolute.mk_le_space

end ProdRat

/-! ### 1. `IliadisMeasureRationals`: `E(MeasureAlgebraStoneSpace × ℚ)` -/

/-- The Iliadis absolute of `MeasureAlgebraStoneSpace × ℚ`. -/
abbrev IliadisMeasureRationals : Type :=
  IliadisAbsolute.Space (MeasureAlgebraStoneSpace.Space × ℚ)

instance instNonemptyIliadisMeasureRationals : Nonempty IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.nonempty
  infer_instance

theorem iliadisMeasureRationals_t2 : T2Space IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.t2Space
  infer_instance

theorem iliadisMeasureRationals_regular : RegularSpace IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact IliadisAbsolute.regularSpace

theorem iliadisMeasureRationals_extremallyDisconnected :
    ExtremallyDisconnected IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact IliadisAbsolute.extremallyDisconnected

theorem iliadisMeasureRationals_sigmaCompact : SigmaCompactSpace IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.compactSpace
  have : SigmaCompactSpace (MeasureAlgebraStoneSpace.Space × ℚ) := sigmaCompactSpace_prod_rat
  exact IliadisAbsolute.sigmaCompactSpace

theorem iliadisMeasureRationals_not_compact : ¬CompactSpace IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.nonempty
  exact IliadisAbsolute.not_compactSpace not_compactSpace_prod_rat

theorem iliadisMeasureRationals_meagre :
    IsMeagre (Set.univ : Set IliadisMeasureRationals) := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact isMeagre_iliadis_prod_rat

theorem iliadisMeasureRationals_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set IliadisMeasureRationals) :=
  fun h ↦ h iliadisMeasureRationals_meagre

theorem iliadisMeasureRationals_ccc :
    ∀ S : Set (Set IliadisMeasureRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact IliadisAbsolute.countableChainCondition
    (ccc_prod_rat MeasureAlgebraStoneSpace.countableChainCondition)

theorem iliadisMeasureRationals_not_separable : ¬SeparableSpace IliadisMeasureRationals :=
  IliadisAbsolute.not_separableSpace
    (not_separableSpace_prod_rat MeasureAlgebraStoneSpace.not_separableSpace)

theorem iliadisMeasureRationals_containsBetaNat : ContainsBetaNat IliadisMeasureRationals := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact containsBetaNat_iliadis_prod_rat MeasureAlgebraStoneSpace.not_finite

theorem iliadisMeasureRationals_card_le_two_to_c :
    #IliadisMeasureRationals ≤ 2 ^ 𝔠 := by
  have := MeasureAlgebraStoneSpace.t2Space
  have := MeasureAlgebraStoneSpace.compactSpace
  exact IliadisAbsolute.card_le_two_to_c
    (ccc_prod_rat MeasureAlgebraStoneSpace.countableChainCondition)
    (weightAtMostContinuum_prod_rat MeasureAlgebraStoneSpace.weightAtMostContinuum)

/-! ### 2. `IliadisMeasureTwoToCRationals`: `E(MeasureAlgebraTwoToC × ℚ)` -/

/-- The Iliadis absolute of `MeasureAlgebraTwoToC × ℚ`. -/
abbrev IliadisMeasureTwoToCRationals : Type :=
  IliadisAbsolute.Space (MeasureAlgebraTwoToC.Space × ℚ)

instance instNonemptyIliadisMeasureTwoToCRationals : Nonempty IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.nonempty
  infer_instance

theorem iliadisMeasureTwoToCRationals_t2 : T2Space IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.t2Space
  infer_instance

theorem iliadisMeasureTwoToCRationals_regular : RegularSpace IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.t2Space
  have := MeasureAlgebraTwoToC.compactSpace
  exact IliadisAbsolute.regularSpace

theorem iliadisMeasureTwoToCRationals_extremallyDisconnected :
    ExtremallyDisconnected IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.t2Space
  have := MeasureAlgebraTwoToC.compactSpace
  exact IliadisAbsolute.extremallyDisconnected

theorem iliadisMeasureTwoToCRationals_sigmaCompact :
    SigmaCompactSpace IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.compactSpace
  have : SigmaCompactSpace (MeasureAlgebraTwoToC.Space × ℚ) := sigmaCompactSpace_prod_rat
  exact IliadisAbsolute.sigmaCompactSpace

theorem iliadisMeasureTwoToCRationals_not_compact :
    ¬CompactSpace IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.nonempty
  exact IliadisAbsolute.not_compactSpace not_compactSpace_prod_rat

theorem iliadisMeasureTwoToCRationals_meagre :
    IsMeagre (Set.univ : Set IliadisMeasureTwoToCRationals) := by
  have := MeasureAlgebraTwoToC.t2Space
  have := MeasureAlgebraTwoToC.compactSpace
  exact isMeagre_iliadis_prod_rat

theorem iliadisMeasureTwoToCRationals_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set IliadisMeasureTwoToCRationals) :=
  fun h ↦ h iliadisMeasureTwoToCRationals_meagre

theorem iliadisMeasureTwoToCRationals_ccc :
    ∀ S : Set (Set IliadisMeasureTwoToCRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have := MeasureAlgebraTwoToC.t2Space
  have := MeasureAlgebraTwoToC.compactSpace
  exact IliadisAbsolute.countableChainCondition
    (ccc_prod_rat MeasureAlgebraTwoToC.countableChainCondition)

theorem iliadisMeasureTwoToCRationals_not_separable :
    ¬SeparableSpace IliadisMeasureTwoToCRationals :=
  IliadisAbsolute.not_separableSpace
    (not_separableSpace_prod_rat MeasureAlgebraTwoToC.not_separableSpace)

theorem iliadisMeasureTwoToCRationals_containsBetaNat :
    ContainsBetaNat IliadisMeasureTwoToCRationals := by
  have := MeasureAlgebraTwoToC.t2Space
  have := MeasureAlgebraTwoToC.compactSpace
  exact containsBetaNat_iliadis_prod_rat MeasureAlgebraTwoToC.not_finite

theorem iliadisMeasureTwoToCRationals_not_card_le_two_to_c :
    ¬(#IliadisMeasureTwoToCRationals ≤ 2 ^ 𝔠) := fun h ↦
  CardinalityOnlyMainClosures.measureAlgebraTwoToC_not_cardinalityAtMostTwoToC
    (mk_le_iliadis_prod_rat.trans h)

/-! ### 3. `IliadisBetaUncountableRationals`: `E(βD(𝔠) × ℚ)` -/

/-- The Iliadis absolute of `βD(𝔠) × ℚ`. -/
abbrev IliadisBetaUncountableRationals : Type :=
  IliadisAbsolute.Space (StoneCechUncountable.Space × ℚ)

instance instNonemptyIliadisBetaUncountableRationals :
    Nonempty IliadisBetaUncountableRationals := by
  have := StoneCechUncountable.nonempty
  infer_instance

theorem iliadisBetaUncountableRationals_t2 : T2Space IliadisBetaUncountableRationals :=
  inferInstance

theorem iliadisBetaUncountableRationals_regular :
    RegularSpace IliadisBetaUncountableRationals :=
  IliadisAbsolute.regularSpace

theorem iliadisBetaUncountableRationals_extremallyDisconnected :
    ExtremallyDisconnected IliadisBetaUncountableRationals :=
  IliadisAbsolute.extremallyDisconnected

theorem iliadisBetaUncountableRationals_sigmaCompact :
    SigmaCompactSpace IliadisBetaUncountableRationals := by
  have : SigmaCompactSpace (StoneCechUncountable.Space × ℚ) := sigmaCompactSpace_prod_rat
  exact IliadisAbsolute.sigmaCompactSpace

theorem iliadisBetaUncountableRationals_not_compact :
    ¬CompactSpace IliadisBetaUncountableRationals :=
  IliadisAbsolute.not_compactSpace not_compactSpace_prod_rat

theorem iliadisBetaUncountableRationals_meagre :
    IsMeagre (Set.univ : Set IliadisBetaUncountableRationals) :=
  isMeagre_iliadis_prod_rat

theorem iliadisBetaUncountableRationals_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set IliadisBetaUncountableRationals) :=
  fun h ↦ h iliadisBetaUncountableRationals_meagre

theorem iliadisBetaUncountableRationals_not_ccc :
    ¬∀ S : Set (Set IliadisBetaUncountableRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  IliadisAbsolute.not_countableChainCondition
    (not_ccc_prod_rat StoneCechUncountable.not_countableChainCondition)

theorem iliadisBetaUncountableRationals_containsBetaNat :
    ContainsBetaNat IliadisBetaUncountableRationals := by
  have hinf : ¬Finite StoneCechUncountable.Space := by
    intro hfin
    have hle : #StoneCechUncountable.Space ≤ 2 ^ 𝔠 := by
      have hlt : #StoneCechUncountable.Space < ℵ₀ := Cardinal.lt_aleph0_of_finite _
      exact hlt.le.trans (aleph0_le_continuum.trans (cantor 𝔠).le)
    exact CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC hle
  exact containsBetaNat_iliadis_prod_rat hinf

theorem iliadisBetaUncountableRationals_not_card_le_two_to_c :
    ¬(#IliadisBetaUncountableRationals ≤ 2 ^ 𝔠) := fun h ↦
  CardinalityOnlyMainClosures.stoneCechUncountable_not_cardinalityAtMostTwoToC
    (mk_le_iliadis_prod_rat.trans h)

end TopologyByExample.IliadisSpaces
