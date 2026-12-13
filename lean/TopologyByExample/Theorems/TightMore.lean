/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Theorems.DomainTheorySeedValues

/-!
# Radiality and sequential properties of quotients and cocountable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal Ordinal
universe u

private theorem omegaEmbedding {Y : Type u} [Uncountable Y] : Nonempty (OmegaOne ↪ Y) := by
  have h : #(ULift.{u} OmegaOne) ≤ #Y := by
    have ho : #OmegaOne = ℵ₁ := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [mk_uLift, ho, lift_aleph, Ordinal.lift_one]
    exact aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr inferInstance)
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp h
  exact ⟨(Equiv.ulift.symm.toEmbedding).trans f⟩

private theorem cocountable_radial {Y : Type u} [TopologicalSpace Y]
    (h : ∀ (A : Set Y) (x : Y), x ∈ closure A → x ∉ A →
      ¬A.Countable ∧ ∀ U, IsOpen U → x ∈ U → Uᶜ.Countable) :
    RadialSpace Y := by
  apply RadialSpace.of_net
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ x, fun _ ↦ ha,
      tendsto_const_nhds⟩
  obtain ⟨hn, hu⟩ := h A x hx ha
  have : Uncountable A := ⟨fun hA ↦ hn (Set.countable_coe_iff.mp hA)⟩
  obtain ⟨e⟩ := omegaEmbedding (Y := A)
  let f : OmegaOne → Y := fun i ↦ e i
  refine ⟨OmegaOne, inferInstance, inferInstance, inferInstance, f, fun i ↦ (e i).property,
    tendsto_nhds.mpr ?_⟩
  intro U ho hm
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable ((hu U ho hm).preimage hf)
  filter_upwards [eventually_gt_atTop i] with j hj
  by_contra hn
  exact hj.not_ge (hi (show j ∈ f ⁻¹' Uᶜ from hn))

/-- A cocountable space is radial, with an injective ω₁-sequence for each new limit. -/
theorem CocountableTopology.radial {Y : Type u} : RadialSpace (CocountableTopology Y) := by
  apply cocountable_radial
  intro A x hx hn
  exact ⟨fun hc ↦ hn (hc.isClosed_cocountableTopology.closure_subset hx),
    fun U ho hm ↦ isOpen_iff.mp ho ⟨x, hm⟩⟩

/-- A fortissimo space is radial at its exceptional point as well as the isolated points. -/
theorem Fortissimo.radial {Y : Type u} : RadialSpace (Fortissimo Y) := by
  apply cocountable_radial
  intro A x hx hn
  have hp : x = point := by
    by_contra he
    obtain ⟨y, heq, hy⟩ := mem_closure_iff.mp hx {x}
      (isOpen_of_point_notMem (Ne.symm he)) rfl
    exact hn ((show y = x from heq) ▸ hy)
  subst x
  refine ⟨fun hc ↦ hn ((isClosed_of_countable (hc.preimage some_injective)).closure_subset hx),
    fun U ho hm ↦ ?_⟩
  refine ((isOpen_iff.mp ho hm).image some).mono ?_
  intro z hz
  cases z with
  | point => exact (hz hm).elim
  | coe y => exact ⟨y, hz, rfl⟩

/-- Collapsing the integers is a closed quotient of the real line. -/
theorem CountableBouquet.frechet : FrechetUrysohnSpace CountableBouquet :=
  CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective Collapse.continuous_mk
    (Collapse.isClosedMap_mk isClosed_integerPoints) Collapse.surjective_mk

/-- The wedge of radial lines is a closed quotient of a metrizable space. -/
theorem RadialInterval.frechet : FrechetUrysohnSpace RadialInterval := by
  obtain ⟨e⟩ := nonempty_homeomorph_wedge
  exact (Homeomorph.frechetUrysohnSpace_iff e).mpr
    (CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective Collapse.continuous_mk
      (Collapse.isClosedMap_mk isClosed_zeroSet) Collapse.surjective_mk)

/-- In the radial plane, sequential closedness can be tested line by line. -/
theorem RadialPlane.sequential : SequentialSpace RadialPlane :=
  ⟨fun {_} hs ↦ isClosed_iff.mpr fun p v ↦ isSeqClosed_iff_isClosed.mp
    (hs.preimage (continuous_line p v).seqContinuous)⟩

/-- The two-point indiscrete factor poses no constraint on convergence. -/
theorem CocountableReal.double_radial :
    RadialSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  apply RadialSpace.of_net
  intro A x hx
  obtain ⟨S, hn, hl, hw, hs, ht⟩ := (CocountableTopology.radial (Y := ℝ)).out
    (Prod.fst '' A) x.1 (image_closure_subset_closure_image continuous_fst ⟨x, hx, rfl⟩)
  choose f hf he using fun i : S ↦ hs i.property
  refine ⟨S, hn, hl, hw, f, hf, ?_⟩
  let L := @atTop S hl.toPreorder
  have h₂ : Tendsto (fun i ↦ (f i).2) L (𝓝 x.2) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    rcases (IndiscreteTopology.isOpen_iff _).mp ho with h | h
    · simp_all
    · simp_all
  have h₁ : Tendsto (fun i ↦ (f i).1) L (𝓝 x.1) := by
    rw [show (fun i ↦ (f i).1) = Subtype.val from funext he]
    exact ht
  exact h₁.prodMk_nhds h₂

/-- The two-point fibres over a compact projection have finite union. -/
theorem CocountableReal.double_anticompact :
    AnticompactSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  constructor
  intro K hK
  have h := AnticompactSpace.finite_of_isCompact _ (hK.image continuous_fst)
  have : Finite (WithTopology Bool ⊤) := by infer_instance
  exact (h.prod (finite_univ (α := WithTopology Bool ⊤))).subset
    (fun p hp ↦ ⟨mem_image_of_mem _ hp, trivial⟩)

namespace ConvergingSequenceNonHausdorff

open _root_.OnePoint

/-- Compactness can be checked on the clopen copies, with a compactness
condition at infinity when the compact set misses that point. -/
theorem kc : KCSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  constructor
  intro K hK
  have hc : IsClosed (OnePoint.some ⁻¹' K) := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨z,n⟩ hz
    have he : IsOpenEmbedding (incl n) :=
      IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_incl n) (incl_injective n)
        (isOpenMap_incl n)
    have hk : IsCompact (incl n ⁻¹' K) := by
      rw [he.isEmbedding.isCompact_iff, image_preimage_eq_inter_range]
      exact hK.inter_right (isClosed_range_incl n)
    have h := DomainTheorySeedValues.opcSequentialFan_kcSpace.isClosed_of_isCompact _ hk
    exact mem_of_superset
      ((((isOpenMap_incl n) _ h.isOpen_compl).preimage continuous_coe).mem_nhds
        (show (z,n) ∈ OnePoint.some ⁻¹' _ from ⟨z,hz,rfl⟩))
      (by rintro x ⟨y,hy,heq⟩; exact fun hx ↦ hy (show incl n y ∈ K by rw [heq]; exact hx))
  by_cases h : ∞ ∈ K
  · exact (isClosed_iff_of_mem h).mpr hc
  refine (isClosed_iff_of_notMem h).mpr ⟨hc, ?_⟩
  rw [isOpenEmbedding_coe.isEmbedding.isCompact_iff, image_preimage_eq_inter_range,
    inter_eq_self_of_subset_left]
  · exact hK
  · rw [← compl_infty]
    exact fun p hp he ↦ h ((show p = ∞ from he) ▸ hp)

end ConvergingSequenceNonHausdorff

namespace OpcRationals

open _root_.OnePoint

/-- In a metric space a set with noncompact closure admits a sequence escaping
every compact subset. -/
private theorem escape {Y : Type*} [MetricSpace Y] {S : Set Y}
    (hn : ¬IsCompact (closure S)) :
    ∃ u : ℕ → Y, (∀ n, u n ∈ S) ∧ ∀ K : Set Y, IsCompact K → ∀ᶠ n in atTop, u n ∉ K := by
  rw [isCompact_iff_isSeqCompact, IsSeqCompact] at hn
  push Not at hn
  obtain ⟨v, hv, he⟩ := hn
  choose u hu hd using fun n ↦ Metric.mem_closure_iff.mp (hv n) (1 / (n + 1 : ℝ))
    (by positivity)
  refine ⟨u, hu, fun K hk ↦ ?_⟩
  by_contra h
  have hfreq : ∃ᶠ n in atTop, u n ∈ K := h
  obtain ⟨a, -, φ, hm, ht⟩ := hk.isSeqCompact.subseq_of_frequently_in hfreq
  have ha : a ∈ closure S :=
    isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ subset_closure (hu (φ n)))
  apply he a ha φ hm
  have h₁ : Tendsto (fun n ↦ 1 / ((φ n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hm.tendsto_atTop
  have h₂ := h₁.add (tendsto_iff_dist_tendsto_zero.mp ht)
  rw [zero_add] at h₂
  rw [tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦
    (dist_triangle _ (u (φ n)) _).trans (add_le_add_left (hd (φ n)).le _)) h₂

/-- At infinity use a sequence with no convergent subsequence in the rationals. -/
theorem frechet : FrechetUrysohnSpace (OnePoint ℚ) := by
  constructor
  intro A x hx
  cases x with
  | coe q =>
    have hq : q ∈ closure (OnePoint.some ⁻¹' A) :=
      isOpenEmbedding_coe.isOpenMap.preimage_closure_subset_closure_preimage hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hq
    exact ⟨fun n ↦ ↑(u n), hu, (continuous_coe.tendsto _).comp ht⟩
  | infty =>
    by_cases h : ∞ ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ h, tendsto_const_nhds⟩
    let S := (OnePoint.some ⁻¹' A : Set ℚ)
    have hn : ¬IsCompact (closure S) := by
      intro hk
      have hs : A ⊆ OnePoint.some '' closure S := by
        intro p hp
        obtain ⟨q, rfl⟩ := ne_infty_iff_exists.mp (show p ≠ ∞ from fun he ↦ h (he ▸ hp))
        exact ⟨q, subset_closure hp, rfl⟩
      exact infty_notMem_image_coe
        (closure_minimal hs (isClosed_image_coe.mpr ⟨isClosed_closure, hk⟩) hx)
    obtain ⟨u, hu, he⟩ := escape hn
    refine ⟨fun n ↦ ↑(u n), hu, tendsto_nhds.mpr fun U ho hm ↦ ?_⟩
    filter_upwards [he _ ((isOpen_iff_of_mem hm).mp ho).2] with n hn
    exact not_not.mp hn

end OpcRationals

end TopologyByExample
