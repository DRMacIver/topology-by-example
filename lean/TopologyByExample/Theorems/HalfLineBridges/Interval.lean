/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.RegularPoints
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Pasting along a closed subinterval of a real chart

Every open copy of the real line in a quasi-regular space contains a
nondegenerate compact interval closed in the entire space. A continuous
map on this interval can be pasted to one on the complement of its
interior when they agree at both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace SmallArcs

open Circles Bands

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {f : ℝ → Y}

theorem closed_interval (hq : QuasiRegularSpace Y) (hf : IsOpenEmbedding f) :
    ∃ a b : ℝ, a < b ∧ IsClosed (f '' Icc a b) := by
  obtain ⟨V, hv, ⟨y, hy⟩, hs⟩ := hq _ hf.isOpen_range (range_nonempty _)
  obtain ⟨t, rfl⟩ := hs (subset_closure hy)
  have hu : f ⁻¹' V ∈ 𝓝 t := hf.continuous.continuousAt.preimage_mem_nhds (hv.mem_nhds hy)
  obtain ⟨l, r, ht, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp hu
  obtain ⟨a, ha, ha'⟩ := exists_between ht.1
  obtain ⟨b, hb, hb'⟩ := exists_between ht.2
  have hsub : f '' Icc a b ⊆ V := image_subset_iff.mpr ((Icc_subset_Ioo ha hb').trans h)
  refine ⟨a, b, ha'.trans hb, isClosed_of_closure_subset fun z hz ↦ ?_⟩
  exact chart_trace hf (Or.inl (image_subset_range _ _)) (isCompact_Icc.image hf.continuous)
    Subset.rfl (hs (closure_mono hsub hz)) hz

variable {a b : ℝ}

/-- Use coordinates on the selected interval and the outside map elsewhere. -/
def paste (f : ℝ → Y) (a b : ℝ) (g : ℝ → Z) (k : Y → Z) (y : Y) : Z := by
  classical
  exact if y ∈ f '' Icc a b then g (invFun f y) else k y

omit [TopologicalSpace Z] in
theorem paste_at (hf : IsOpenEmbedding f) (g : ℝ → Z) (k : Y → Z) {t : ℝ}
    (ht : t ∈ Icc a b) : paste f a b g k (f t) = g t := by
  classical
  rw [paste, ite_eq_left (mem_image_of_mem _ ht), leftInverse_invFun hf.injective]

omit [TopologicalSpace Y] [TopologicalSpace Z] in
theorem paste_outside (g : ℝ → Z) (k : Y → Z) {y : Y} (hy : y ∉ f '' Icc a b) :
    paste f a b g k y = k y := by
  classical
  exact ite_eq_right hy

theorem paste_continuous (hf : IsOpenEmbedding f) (hc : IsClosed (f '' Icc a b))
    {g : ℝ → Z} (hg : Continuous g) {k : Y → Z} (hk : Continuous k)
    (ha : g a = k (f a)) (hb : g b = k (f b)) : Continuous (paste f a b g k) := by
  have hi : ContinuousOn (invFun f) (f '' Icc a b) := by
    rw [hf.isEmbedding.continuousOn_iff]
    refine continuousOn_id.congr ?_
    rintro _ ⟨t, -, rfl⟩
    rw [comp_apply, leftInverse_invFun hf.injective, id_eq]
  have h1 : ContinuousOn (paste f a b g k) (f '' Icc a b) := by
    refine (hg.comp_continuousOn hi).congr ?_
    rintro _ ⟨t, ht, rfl⟩
    rw [paste_at hf g k ht, comp_apply, leftInverse_invFun hf.injective]
  have h2 : ContinuousOn (paste f a b g k) (f '' Ioo a b)ᶜ := by
    refine hk.continuousOn.congr ?_
    intro y hy
    by_cases hm : y ∈ f '' Icc a b
    · obtain ⟨t, ht, rfl⟩ := hm
      rw [paste_at hf g k ht]
      rcases ht.1.eq_or_lt with rfl | hl
      · exact ha
      rcases ht.2.eq_or_lt with rfl | hr
      · exact hb
      exact (hy ⟨_, ⟨hl, hr⟩, rfl⟩).elim
    exact paste_outside g k hm
  have hh : f '' Icc a b ∪ (f '' Ioo a b)ᶜ = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ f '' Ioo a b
    · exact .inl (image_mono Ioo_subset_Icc_self hy)
    exact .inr hy
  rw [← continuousOn_univ, ← hh]
  exact h1.union_of_isClosed h2 hc (hf.isOpenMap _ isOpen_Ioo).isClosed_compl

end SmallArcs

end TopologyByExample.HalfLineBridges
