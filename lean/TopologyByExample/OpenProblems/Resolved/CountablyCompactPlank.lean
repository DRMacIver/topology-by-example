/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.PLots
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.OpenProblems.Resolved.ScatteredOnto

/-!
# A functionally countable countably compact space which is not exponentially separable

Under the Continuum Hypothesis let `Z` be a scattered locally compact countably compact Hausdorff
space of size `ℵ₁` which maps onto the unit interval. We remove the corner from the product of the
one-point compactifications of `Z` and of the ordinal `ω₂`. The result is countably compact. A
continuous real function on it is constant on the vertical lines from some ordinal `β < ω₂` on, so
its range is that of its restriction to a compact scattered space, hence countable. But the space
contains a closed copy of `Z`, and the preimages in `Z` of the intervals with a rational end point
form a countable family for which no countable set is strongly dense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal unitInterval OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactPlank

open QagtPartQ3 PLotsSpace

/-! ### The ordinal `ω₂` -/

private noncomputable instance : TopologicalSpace OmegaTwo := Preorder.topology OmegaTwo

private instance : OrderTopology OmegaTwo := ⟨rfl⟩

private theorem isCompact_Iic (b : OmegaTwo) : IsCompact (Iic b) := by
  rw [← Icc_bot]
  exact isCompact_Icc

private theorem isOpen_Iic (b : OmegaTwo) : IsOpen (Iic b) := by
  have h : Iic b = Iio (OmegaTwo.succ b) := by
    ext x
    refine ⟨fun h ↦ (mem_Iic.1 h).trans_lt (OmegaTwo.lt_succ b), fun h ↦ ?_⟩
    by_contra hx
    exact (OmegaTwo.succ_le_of_lt (not_le.1 hx)).not_gt h
  rw [h]
  exact isOpen_Iio

private instance : WeaklyLocallyCompactSpace OmegaTwo :=
  ⟨fun b ↦ ⟨Iic b, isCompact_Iic b, (isOpen_Iic b).mem_nhds (mem_Iic.2 le_rfl)⟩⟩

private instance : ScatteredSpace OmegaTwo := scatteredSpace_iff_exists_isolated.2 fun s hs ↦ by
  obtain ⟨x, hx, hmin⟩ := wellFounded_lt.has_min s hs
  exact ⟨x, hx, Iic x, (isOpen_Iic x).mem_nhds (mem_Iic.2 le_rfl), fun y hy ↦
    le_antisymm hy.1 (not_lt.1 (hmin y hy.2))⟩

/-- A continuous function on the one-point compactification of `ω₂` is close to its value at
infinity from some ordinal on. -/
private theorem exists_bound {f : OnePoint OmegaTwo → ℝ} (hf : Continuous f) {ε : ℝ}
    (hε : 0 < ε) : ∃ b : OmegaTwo, ∀ k, b < k → |f k - f ∞| < ε := by
  have hO : IsOpen (f ⁻¹' Metric.ball (f ∞) ε) := Metric.isOpen_ball.preimage hf
  obtain ⟨b, hb⟩ := ((OnePoint.isOpen_iff_of_mem
    (show ∞ ∈ f ⁻¹' Metric.ball (f ∞) ε from Metric.mem_ball_self hε)).1 hO).2.bddAbove
  refine ⟨b, fun k hk ↦ ?_⟩
  by_contra h
  exact hk.not_ge (hb fun h' ↦ h h')

section Plank

variable (Z : Type) [TopologicalSpace Z]

/-- The product of the compactifications without the corner. -/
private abbrev Plank : Type := {x : OnePoint Z × OnePoint OmegaTwo // x ≠ (∞, ∞)}

variable {Z}

/-- The top line. -/
private def top (z : Z) : Plank Z := ⟨(z, ∞), fun h ↦ OnePoint.coe_ne_infty z (congrArg Prod.fst h)⟩

/-- The points below the top line. -/
private def low (x : OnePoint Z) (k : OmegaTwo) : Plank Z :=
  ⟨(x, k), fun h ↦ OnePoint.coe_ne_infty k (congrArg Prod.snd h)⟩

private theorem continuous_top : Continuous (top : Z → Plank Z) :=
  (OnePoint.continuous_coe.prodMk continuous_const).subtype_mk _

private theorem continuous_low : Continuous fun x : OnePoint Z × OmegaTwo ↦ low x.1 x.2 :=
  (continuous_fst.prodMk (OnePoint.continuous_coe.comp continuous_snd)).subtype_mk _

omit [TopologicalSpace Z] in
private theorem cases (x : Plank Z) : (∃ z, x = top z) ∨ ∃ y k, x = low y k := by
  obtain ⟨⟨y, k⟩, h⟩ := x
  induction k using OnePoint.rec with
  | coe k => exact .inr ⟨y, k, rfl⟩
  | infty =>
    induction y using OnePoint.rec with
    | coe z => exact .inl ⟨z, rfl⟩
    | infty => exact (h rfl).elim

private theorem isClosedEmbedding_top : IsClosedEmbedding (top : Z → Plank Z) := by
  refine ⟨⟨.of_comp continuous_top (continuous_fst.comp continuous_subtypeVal)
    OnePoint.isOpenEmbedding_coe.isInducing, fun x y h ↦ ?_⟩, ?_⟩
  · exact OnePoint.coe_injective (congrArg (fun p : Plank Z ↦ p.val.1) h)
  · have h : range (top : Z → Plank Z) = (fun p : Plank Z ↦ p.val.2) ⁻¹' {∞} := by
      ext x
      refine ⟨fun ⟨z, hz⟩ ↦ hz ▸ rfl, fun hx ↦ ?_⟩
      rcases cases x with ⟨z, rfl⟩ | ⟨y, k, rfl⟩
      · exact mem_range_self z
      · exact (OnePoint.coe_ne_infty k hx).elim
    rw [h]
    exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

private theorem countablyCompactSpace [T2Space (OnePoint Z)] [CountablyCompactSpace Z] :
    CountablyCompactSpace (Plank Z) := by
  refine countablyCompactSpace_of_limitPointCompact fun s hs ↦ ?_
  by_cases h : (top ⁻¹' s : Set Z).Infinite
  · obtain ⟨z, -, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ (top ⁻¹' s : Set Z)) h
    have h1 := hz.map continuous_top.continuousAt isClosedEmbedding_top.injective
    rw [map_principal] at h1
    exact ⟨_, h1.mono (principal_mono.2 (image_preimage_subset top s))⟩
  · have h1 : (s \ top '' (top ⁻¹' s)).Infinite := hs.sdiff ((not_infinite.1 h).image top)
    let u : ℕ → Plank Z := fun n ↦ (h1.natEmbedding _ n).val
    have hu : ∀ n, ∃ y k, u n = low y k := fun n ↦ by
      have h2 : u n ∈ s \ top '' (top ⁻¹' s) := (h1.natEmbedding _ n).property
      rcases cases (u n) with ⟨z, hz⟩ | h'
      · exact (h2.2 ⟨z, (congrArg (· ∈ s) hz).mp h2.1, hz.symm⟩).elim
      · exact h'
    choose y k hyk using hu
    obtain ⟨e⟩ : Nonempty (ℕ ↪ OmegaOne) :=
      Cardinal.le_def _ _ |>.1 (mk_nat.trans_le (aleph0_le_mk OmegaOne))
    obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne fun i ↦ k (Function.invFun e i)
    have hb' : ∀ n, k n < b := fun n ↦ by
      have := hb (e n)
      rwa [Function.leftInverse_invFun e.injective] at this
    have hK : IsCompact ((fun x : OnePoint Z × OmegaTwo ↦ low x.1 x.2) '' Set.univ ×ˢ Iic b) :=
      (isCompact_univ.prod (isCompact_Iic b)).image continuous_low
    have hinj : Function.Injective u := Subtype.val_injective.comp (h1.natEmbedding _).injective
    obtain ⟨x, -, hx⟩ := (infinite_range_of_injective hinj).exists_accPt_of_subset_isCompact hK (by
      rintro _ ⟨n, rfl⟩
      exact ⟨(y n, k n), ⟨trivial, (hb' n).le⟩, (hyk n).symm⟩)
    refine ⟨x, hx.mono (principal_mono.2 ?_)⟩
    rintro _ ⟨n, rfl⟩
    exact (h1.natEmbedding _ n).property.1

private theorem isFunctionallyCountable [ScatteredSpace Z] [NoncompactSpace Z]
    (hZ : #Z = ℵ₁) : IsFunctionallyCountable (Plank Z) := by
  intro f
  have hline : ∀ z : Z, Continuous fun k : OnePoint OmegaTwo ↦
      f ⟨(z, k), fun h ↦ OnePoint.coe_ne_infty z (congrArg Prod.fst h)⟩ := fun z ↦
    f.continuous.comp ((continuous_const.prodMk continuous_id).subtype_mk _)
  have h1 : ∀ p : Z × ℕ, ∃ b : OmegaTwo, ∀ k, b < k →
      |f (low p.1 k) - f (top p.1)| < 1 / ((p.2 : ℝ) + 1) := fun p ↦
    exists_bound (hline p.1) (by positivity)
  choose b hb using h1
  obtain ⟨g⟩ : Nonempty (Z × ℕ ↪ OmegaOne) := by
    refine Cardinal.le_def _ _ |>.1 ?_
    rw [mk_prod, lift_id, lift_id, hZ, mk_nat, OmegaOne, mk_toType, Ordinal.card_omega]
    exact mul_le_of_le (aleph0_le_aleph 1) le_rfl (aleph0_le_aleph 1)
  have hne : Nonempty (Z × ℕ) := by
    have : Nonempty Z := mk_ne_zero_iff.1 (hZ ▸ (aleph_pos 1).ne')
    infer_instance
  obtain ⟨b₀, hb₀⟩ := OmegaTwo.exists_gt_of_omegaOne fun i ↦ b (Function.invFun g i)
  have h2 : ∀ z : Z, ∀ k, b₀ ≤ k → f (low z k) = f (top z) := fun z k hk ↦ by
    by_contra h
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 h))
    have h3 := hb₀ (g (z, n))
    rw [Function.leftInverse_invFun g.injective] at h3
    exact lt_asymm hn (hb (z, n) k (h3.trans_le hk))
  have h3 : ∀ k, b₀ ≤ k → ∀ y, f (low y k) = f (low y b₀) := fun k hk ↦ by
    have hc : ∀ k, Continuous fun y : OnePoint Z ↦ f (low y k) := fun k ↦
      f.continuous.comp (continuous_low.comp (continuous_id.prodMk continuous_const))
    refine congrFun (Continuous.ext_on OnePoint.denseRange_coe (hc k) (hc b₀) ?_)
    rintro _ ⟨z, rfl⟩
    exact (h2 z k hk).trans (h2 z b₀ le_rfl).symm
  have : CompactSpace (Iic b₀) := isCompact_iff_compactSpace.1 (isCompact_Iic b₀)
  have : ScatteredSpace (Iic b₀) :=
    .of_injective (f := Subtype.val) Subtype.val_injective continuous_subtypeVal
  have : ScatteredSpace (OnePoint Z × Iic b₀) := inferInstance
  have h4 : Continuous fun x : OnePoint Z × Iic b₀ ↦ f (low x.1 x.2.val) :=
    f.continuous.comp (continuous_low.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))
  refine (ScatteredOnto.countable_range_of_scattered h4).mono ?_
  rintro _ ⟨x, rfl⟩
  rcases cases x with ⟨z, rfl⟩ | ⟨y, k, rfl⟩
  · exact ⟨(z, ⟨b₀, mem_Iic.2 le_rfl⟩), h2 z b₀ le_rfl⟩
  · rcases le_total k b₀ with hk | hk
    · exact ⟨(y, ⟨k, hk⟩), rfl⟩
    · exact ⟨(y, ⟨b₀, mem_Iic.2 le_rfl⟩), (h3 k hk y).symm⟩

private theorem not_isExponentiallySeparable {g : Z → I}
    (hg : Continuous g) (hgs : Function.Surjective g) : ¬ IsExponentiallySeparable (Plank Z) := by
  intro h
  have hg' : Continuous fun z ↦ (g z : ℝ) := continuous_subtypeVal.comp hg
  let L : ℚ → Set (Plank Z) := fun q ↦ top '' {z | (g z : ℝ) ≤ q}
  let R : ℚ → Set (Plank Z) := fun q ↦ top '' {z | (q : ℝ) ≤ g z}
  obtain ⟨A, hA, hAd⟩ := h (range L ∪ range R)
    ((Set.countable_range L).union (Set.countable_range R)) (by
      rintro _ (⟨q, rfl⟩ | ⟨q, rfl⟩)
      · exact isClosedEmbedding_top.isClosedMap _ (isClosed_le hg' continuous_const)
      · exact isClosedEmbedding_top.isClosedMap _ (isClosed_le continuous_const hg'))
  have key : ∀ r : I, ∃ z : Z, top z ∈ A ∧ g z = r := fun r ↦ by
    obtain ⟨z₀, hz₀⟩ := hgs r
    obtain ⟨x, hxA, hx⟩ := hAd (L '' {q | (r : ℝ) ≤ q} ∪ R '' {q | (q : ℝ) ≤ r})
      (union_subset_union (image_subset_range _ _) (image_subset_range _ _)) ⟨top z₀, by
        rintro _ (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩)
        · exact ⟨z₀, (congrArg Subtype.val hz₀).trans_le hq, rfl⟩
        · exact ⟨z₀, hq.trans_eq (congrArg Subtype.val hz₀).symm, rfl⟩⟩
    obtain ⟨q₀, hq₀⟩ := exists_rat_gt (r : ℝ)
    obtain ⟨z, -, rfl⟩ := hx _ (.inl ⟨q₀, hq₀.le, rfl⟩)
    refine ⟨z, hxA, Subtype.ext (le_antisymm (not_lt.1 fun hlt ↦ ?_) (not_lt.1 fun hlt ↦ ?_))⟩
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
      obtain ⟨z', hz', hzz⟩ := hx _ (.inl ⟨q, h1.le, rfl⟩)
      rw [isClosedEmbedding_top.injective hzz] at hz'
      exact h2.not_ge hz'
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
      obtain ⟨z', hz', hzz⟩ := hx _ (.inr ⟨q, h2.le, rfl⟩)
      rw [isClosedEmbedding_top.injective hzz] at hz'
      exact h1.not_ge hz'
  have h1 : (Set.univ : Set I).Countable := by
    refine ((hA.preimage isClosedEmbedding_top.injective).image g).mono fun r _ ↦ ?_
    obtain ⟨z, hz, hr⟩ := key r
    exact ⟨z, hz, hr⟩
  have h2 := mk_le_aleph0_iff.2 (countable_univ_iff.1 h1)
  rw [show #I = 𝔠 from mk_Icc_real zero_lt_one] at h2
  exact aleph0_lt_continuum.not_ge h2

end Plank

/-- **TBE-OP-1437**, negative answer under the Continuum Hypothesis. -/
theorem op1437 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ TkachukCountablyCompactFuncCountableIsExpSeparable := by
  intro h
  obtain ⟨Z, _, _, _, _, _, hZ, g, hg, hgs⟩ := ScatteredOnto.exists_space hCH
  have : NoncompactSpace Z := not_compactSpace_iff.1 fun _ ↦ by
    have h1 := ScatteredOnto.countable_range_of_scattered (continuous_subtypeVal.comp hg)
    have h2 : (Set.univ : Set I).Countable :=
      (h1.preimage Subtype.val_injective).mono fun r _ ↦ by
        obtain ⟨z, rfl⟩ := hgs r
        exact ⟨z, rfl⟩
    have h3 := mk_le_aleph0_iff.2 (countable_univ_iff.1 h2)
    rw [show #I = 𝔠 from mk_Icc_real zero_lt_one] at h3
    exact aleph0_lt_continuum.not_ge h3
  have : T2Space (OnePoint Z) := t2Space_onePoint
  exact not_isExponentiallySeparable hg hgs
    (h (Plank Z) inferInstance countablyCompactSpace (isFunctionallyCountable hZ))

end TopologyByExample.OpenProblems.Resolved.CountablyCompactPlank

end
