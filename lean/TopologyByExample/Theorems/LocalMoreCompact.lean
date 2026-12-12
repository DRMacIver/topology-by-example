/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Spaces.SimpleProducts

/-!
# Local compactness from neighbourhood bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem lift_compact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] {f : X → Y} (hf : IsOpenEmbedding f) (x : X)
    (s : Set Y) (h : s ∈ 𝓝 (f x)) : ∃ K ∈ 𝓝 (f x), K ⊆ s ∧ IsCompact K := by
  obtain ⟨K, hK, hs, hc⟩ := local_compact_nhds (hf.continuous.tendsto x h)
  exact ⟨_, hf.image_mem_nhds.mpr hK, image_subset_iff.mpr hs, hc.image hf.continuous⟩

/-- Each point lies on a compact Hausdorff sheet. -/
theorem modifiedFort {X : Type*} : LocallyCompactSpace (ModifiedFort X) := by
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  constructor
  intro x
  induction x using ModifiedFort.rec with
  | coe y => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint false) (y : OnePoint X)
  | infty b => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint b) OnePoint.infty

/-- Use the compact ordinal interval on either sheet. -/
theorem doubled : LocallyCompactSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro x
  obtain ⟨a, i, rfl⟩ := WithOrigins.exists_mk x
  exact lift_compact (WithOrigins.isOpenEmbedding_chart i) a

/-- Compact principal upper sets refine the open rays. -/
theorem upper {X : Type*} [LinearOrder X] : LocallyCompactSpace (WithUpper X) where
  local_compact_nhds x s hs := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds hs with ⟨a, ha, h⟩ | rfl
    · by_cases h' : ∃ y, a < y ∧ y < x
      · obtain ⟨y, hy, hyx⟩ := h'
        exact ⟨Ici y, mem_of_superset (isOpen_Ioi.mem_nhds hyx) Ioi_subset_Ici_self,
          fun _ hz ↦ h (hy.trans_le hz), IsUpper.isCompact_Ici y⟩
      · have hh : Ioi a ⊆ Ici x := fun y hy ↦ le_of_not_gt fun hlt ↦ h' ⟨y, hy, hlt⟩
        exact ⟨Ici x, mem_of_superset (isOpen_Ioi.mem_nhds ha) hh,
          fun _ hz ↦ h (ha.trans_le hz), IsUpper.isCompact_Ici x⟩
    · have : WeaklyLocallyCompactSpace (WithUpper X) := IsUpper.weaklyLocallyCompactSpace
      obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
      exact ⟨K, hk, subset_univ _, hc⟩

/-- Product with the discrete real line. -/
theorem upper_product : LocallyCompactSpace (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  have := upper (X := ℝ)
  infer_instance

section

open CompactComplement

private theorem compact_closed {K : Set CompactComplement}
    (hc : IsClosed (ofReal ⁻¹' K)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hx)
  have hk : IsCompact ((U i)ᶜ ∩ K) := by
    have hh := ((isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩).inter_right hc).image continuous_ofReal
    rwa [← preimage_inter, image_preimage_eq _ ofReal_surjective] at hh
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U hU (inter_subset_right.trans hcover)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨h, hy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- Enlarge the excluded compact set slightly in the ordinary topology. -/
theorem compact_complement : LocallyCompactSpace CompactComplement where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have hc := isCompact_compl_of_isOpen ho ⟨x, hx⟩
    obtain ⟨L, hl, hsub, hL⟩ := exists_compact_between hc
      (isOpen_compl_singleton (x := toReal x)) (fun _ hy he ↦ hy (he.symm ▸ hx))
    have hm : IsOpen (toReal ⁻¹' Lᶜ) := by
      apply CompactComplement.isOpen_iff.mpr
      right
      rwa [← preimage_compl, compl_compl]
    refine ⟨toReal ⁻¹' (interior L)ᶜ, mem_of_superset
      (hm.mem_nhds (show toReal x ∉ L from fun h ↦ hL h rfl))
      (preimage_mono (compl_subset_compl.mpr interior_subset)), ?_, ?_⟩
    · exact fun y hy ↦ hu (by_contra fun h ↦ hy (hsub (show toReal y ∈ ofReal ⁻¹' Uᶜ from h)))
    · exact compact_closed (show IsClosed (interior L)ᶜ from isOpen_interior.isClosed_compl)

end

section

open OverlappingInterval

private theorem shrink {s : Set OverlappingInterval} (hs : IsOpen s) {x} (hx : x ∈ s) :
    ∃ t ∈ 𝓝 x, t ⊆ s ∧ IsClosed (toIcc.symm ⁻¹' t) := by
  have h : GenerateOpen subbasis s := hs
  clear hs
  induction h with
  | basic s hs =>
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (max_lt hb (show toReal x < b from hx))
      obtain ⟨hc, hx'⟩ := max_lt_iff.mp h₁
      exact ⟨{y | toReal y ≤ c}, mem_of_superset ((isOpen_lt hc).mem_nhds hx')
        (fun y h ↦ (show toReal y < c from h).le), fun y h ↦ (show toReal y ≤ c from h).trans_lt h₂,
        isClosed_le continuous_subtypeVal continuous_const⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (lt_min ha (show a < toReal x from hx))
      obtain ⟨hc, hx'⟩ := lt_min_iff.mp h₂
      exact ⟨{y | c ≤ toReal y}, mem_of_superset ((isOpen_gt hc).mem_nhds hx')
        (fun y h ↦ (show c < toReal y from h).le), fun y h ↦ h₁.trans_le (show c ≤ toReal y from h),
        isClosed_le continuous_const continuous_subtypeVal⟩
  | univ => exact ⟨univ, univ_mem, subset_rfl, isClosed_univ⟩
  | inter _ _ _ _ h₁ h₂ =>
    obtain ⟨V, hv, hsv, hcv⟩ := h₁ hx.1
    obtain ⟨W, hw, hsw, hcw⟩ := h₂ hx.2
    exact ⟨_, inter_mem hv hw, inter_subset_inter hsv hsw, hcv.inter hcw⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨V, hv, hsv, hcv⟩ := ih s hs hxs
    exact ⟨V, hv, hsv.trans (subset_sUnion_of_mem hs), hcv⟩

/-- Subbasic rays can be shrunk to ordinary closed rays. -/
theorem overlapping : LocallyCompactSpace OverlappingInterval where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, hsub, hc⟩ := shrink ho hx
    have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hh := hc.isCompact.image continuous_ofIcc
    rw [image_preimage_eq _ toIcc.symm.surjective] at hh
    exact ⟨V, hv, hsub.trans hu, hh⟩

end

open TwoLimitLattice

/-- A compact neighbourhood avoiding the other limit cannot contain a full column. -/
theorem lattice : ¬LocallyCompactSpace TwoLimitLattice := by
  intro h
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds ((isOpen_limNhd false 0).mem_nhds
    (show lim false ∈ limNhd false 0 from rfl))
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds_lim false).mem_iff.mp hk
  have hd : IsDiscrete (K ∩ (limNhd false (n + 1))ᶜ) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro (⟨a, b⟩ | i) hx
    · exact ⟨_, isOpen_singleton_pt a b, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    · exact (hx.2 (lim_mem_limNhd.mpr (lim_mem_limNhd.mp (hs hx.1)))).elim
  have hf := (hc.inter_right (isOpen_limNhd false (n + 1)).isClosed_compl).finite hd
  exact (infinite_range_of_injective (f := pt n) (fun _ _ he ↦ (pt.inj he).2)).not_finite
    (hf.subset (by rintro _ ⟨m, rfl⟩; exact ⟨hn (by simp), by simp⟩))

end TopologyByExample.LocalMore
