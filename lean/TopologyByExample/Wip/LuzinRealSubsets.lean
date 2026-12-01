/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSets
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.Connectedness

/-!
# Compact subsets of real Luzin sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.LuzinRealSubsets

/-- The Cantor space is uncountable. -/
theorem not_countable_cantor : ¬(Set.univ : Set (ℕ → Bool)).Countable := by
  intro hu
  have hb := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
  have hc : continuum ≤ aleph0 := by simpa [Cardinal.mk_arrow] using hb
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Every compact subset of a real Luzin set is countable. -/
theorem compact_countable {L : Set ℝ} (hL : IsLuzinSet L)
    {K : Set L} (hK : IsCompact K) : K.Countable := by
  by_contra hKc
  let A : Set ℝ := Subtype.val '' K
  have hAc : IsCompact A := hK.image continuous_subtypeVal
  have hAu : ¬A.Countable := fun hc ↦ hKc
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hc)
  let D : Set ℝ := range (fun q : ℚ ↦ (q : ℝ))
  let B := A \ D
  have hBu : ¬B.Countable := fun hc ↦ hAu (hc.of_sdiff (countable_range _))
  have hBg : IsGδ B := by
    have he : B = A ∩ ⋂ q : ℚ, ({(q : ℝ)} : Set ℝ)ᶜ := by
      ext x
      simp [B, D, eq_comm]
    rw [he]
    exact hAc.isClosed.isGδ.inter (IsGδ.iInter fun q ↦ (isClosed_singleton.isOpen_compl).isGδ)
  let : PolishSpace B := hBg.polishSpace
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := B) (by
      intro hc
      exact hBu (by simpa only [countable_univ_iff, countable_coe_iff] using hc))
  let g : (ℕ → Bool) → ℝ := fun t ↦ (f t).val
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have hgi : Function.Injective g := Subtype.val_injective.comp hfi
  have hgc : IsCompact (range g) := isCompact_range hg
  have hgL : range g ⊆ L := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨x, _, hx⟩ := (f t).property.1
    change (f t).val ∈ L
    rw [← hx]
    exact x.property
  have hgd : D ⊆ (range g)ᶜ := by
    intro x hx hgx
    obtain ⟨t, rfl⟩ := hgx
    exact (f t).property.2 hx
  have hgn : IsNowhereDense (range g) := hgc.isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (Rat.denseRange_cast.mono hgd))
  have hc := hL.countable_inter (range g) hgn.isMeagre
  rw [inter_eq_right.mpr hgL] at hc
  apply not_countable_cantor
  exact countable_of_injective_of_countable_image hgi.injOn
    (by simpa only [image_univ] using hc)

/-- No nondegenerate compact interval can lie in a real Luzin set. -/
theorem interval_degenerate {L : Set ℝ} (hL : IsLuzinSet L) {a b : ℝ}
    (hab : Icc a b ⊆ L) : b ≤ a := by
  let K : Set L := Subtype.val ⁻¹' Icc a b
  have he : Subtype.val '' K = Icc a b := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, hab hx⟩, hx, rfl⟩
  have hK : IsCompact K := Topology.IsInducing.subtypeVal.isCompact_iff.mpr
    (he.symm ▸ isCompact_Icc)
  have hc := (compact_countable hL hK).image Subtype.val
  rw [he] at hc
  exact Real.Icc_countable_iff.mp hc

/-- The complement of a real Luzin set is dense. -/
theorem dense_compl {L : Set ℝ} (hL : IsLuzinSet L) : Dense Lᶜ := by
  apply interior_eq_empty_iff_dense_compl.mp
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  have hi : Icc (x - ε / 2) (x + ε / 2) ⊆ L := by
    intro y hy
    apply hsub
    rw [Metric.mem_ball, Real.dist_eq]
    rw [abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  have := interval_degenerate hL hi
  linarith

/-- Clopen intervals with endpoints outside the set give a zero-dimensional topology. -/
theorem zeroDimensionalSpace {L : Set ℝ} (hL : IsLuzinSet L) : ZeroDimensionalSpace L := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  apply (Metric.nhds_basis_ball).to_hasBasis
  · intro ε hε
    obtain ⟨a, ha, haL⟩ := (dense_compl hL).inter_open_nonempty
      (Ioo (x.val - ε) x.val) isOpen_Ioo (nonempty_Ioo.mpr (by linarith))
    obtain ⟨b, hb, hbL⟩ := (dense_compl hL).inter_open_nonempty
      (Ioo x.val (x.val + ε)) isOpen_Ioo (nonempty_Ioo.mpr (by linarith))
    let C : Set L := Subtype.val ⁻¹' Ioo a b
    have he : C = Subtype.val ⁻¹' Icc a b := by
      ext y
      constructor
      · exact fun hy ↦ ⟨hy.1.le, hy.2.le⟩
      · intro hy
        exact ⟨lt_of_le_of_ne hy.1 (fun he ↦ haL (he ▸ y.property)),
          lt_of_le_of_ne hy.2 (fun he ↦ hbL (he.symm ▸ y.property))⟩
    have hcl : IsClopen C := ⟨he ▸ isClosed_Icc.preimage continuous_subtypeVal,
      isOpen_Ioo.preimage continuous_subtypeVal⟩
    refine ⟨C, ⟨hcl, ha.2, hb.1⟩, ?_⟩
    intro y hy
    change dist y.val x.val < ε
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2, ha.1, hb.2]
  · intro C hC
    exact Metric.mem_nhds_iff.mp (hC.1.isOpen.mem_nhds hC.2)

end TopologyByExample.LuzinRealSubsets
