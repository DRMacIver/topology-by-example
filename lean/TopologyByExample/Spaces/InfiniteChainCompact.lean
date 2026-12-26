/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainExtension
public import Mathlib.Topology.NoetherianSpace

/-!
# Compact sets in the infinite-chain extension

When the residual sets are closed, the compact subsets of the extension
are exactly the sets with compact projection. On saturated sets projection
also respects binary intersections, giving a criterion for coherence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} (o : Z) {S : Set (Space o)}

/-- All fibres of the projection except the distinguished one are singletons. -/
theorem mem_image_proj {z : Z} (hz : z ≠ o) :
    z ∈ proj o '' S ↔ mu o z ∈ S := by
  constructor
  · rintro ⟨x | n, hx, h⟩
    · exact (show x = z from h) ▸ hx
    exact (hz h.symm).elim
  exact fun h ↦ ⟨mu o z, h, rfl⟩

/-- A subset missing the marked fibre is recovered from its projection. -/
theorem image_mu_of_proj_avoids (hm : o ∉ proj o '' S) : S = mu o '' (proj o '' S) := by
  apply subset_antisymm
  · rintro (z | n) hy
    · exact ⟨z, ⟨mu o z, hy, rfl⟩, rfl⟩
    exact (hm ⟨pt o n, hy, rfl⟩).elim
  rintro _ ⟨z, hz, rfl⟩
  exact (mem_image_proj o (fun e ↦ hm ((congrArg (· ∈ proj o '' S) e).mp hz))).mp hz

variable [TopologicalSpace Z] [PreirreducibleSpace Z]

private theorem cover_mark {ι : Type*} (U : ι → Set (Space o)) (ho : ∀ i, IsOpen (U i))
    (hs : S ⊆ ⋃ i, U i) (hm : o ∈ proj o '' S) :
    ∃ i, (∀ y ∈ S, proj o y = o → y ∈ U i) ∧ ∃ n, pt o n ∈ U i := by
  classical
  by_cases h : mu o o ∈ S
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hs h)
    have hh := ((isOpen_iff o).mp (ho i)).full hi
    refine ⟨i, ?_, 0, hh 0⟩
    rintro (z | n) _ hz
    · change z = o at hz
      subst z
      exact hi
    exact hh n
  have hn : ∃ n, pt o n ∈ S := by
    obtain ⟨z | n, hz, he⟩ := hm
    · exact (h ((show z = o from he) ▸ hz)).elim
    exact ⟨n, hz⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (Nat.find_spec hn))
  refine ⟨i, ?_, Nat.find hn, hi⟩
  rintro (z | n) hy he
  · exact (h ((show z = o from he) ▸ hy)).elim
  exact ((isOpen_iff o).mp (ho i)).upper (Nat.find_min' hn hy) hi

variable [CompactSpace Z]

/-- For closed residuals, compactness is detected on the old space. -/
theorem isCompact_iff (h : ClosedResiduals o) :
    IsCompact S ↔ IsCompact (proj o '' S) := by
  refine ⟨fun hc ↦ hc.image (continuous_proj o), fun hc ↦ ?_⟩
  by_cases hm : o ∈ proj o '' S
  · apply isCompact_of_finite_subcover
    intro ι U ho hs
    obtain ⟨i, hi, n, hn⟩ := cover_mark o U ho hs hm
    let R := (mu o ⁻¹' U i ∪ {o})ᶜ
    obtain ⟨hne, hr⟩ := ((isOpen_iff o).mp (ho i)).residual n hn
    have hR : IsClosed R := h _ ((ho i).preimage (continuous_mu o)) hne hr
    have sub : mu o '' (proj o '' S ∩ R) ⊆ S := by
      rintro _ ⟨z, ⟨hz, hr'⟩, rfl⟩
      exact (mem_image_proj o (fun e ↦ hr' (Or.inr e))).mp hz
    obtain ⟨t, ht⟩ := ((hc.inter_right hR).image (continuous_mu o)).elim_finite_subcover U ho
      (sub.trans hs)
    classical
    refine ⟨insert i t, fun y hy ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    by_cases he : proj o y = o
    · exact Or.inl (hi y hy he)
    rcases y with z | m
    · apply or_iff_not_imp_left.mpr
      intro hn'
      exact ht ⟨z, ⟨⟨mu o z, hy, rfl⟩, fun h ↦ h.elim hn' he⟩, rfl⟩
    exact (he rfl).elim
  rw [image_mu_of_proj_avoids o hm]
  exact hc.image (continuous_mu o)

/-- The Noetherian spaces in the family are determined by the old space. -/
theorem noetherianSpace_iff (h : ClosedResiduals o) :
    NoetherianSpace (Space o) ↔ NoetherianSpace Z := by
  constructor
  · intro hn
    exact (isEmbedding_mu o).isInducing.noetherianSpace
  intro hn
  exact noetherianSpace_iff_isCompact.mpr fun _ ↦
    (isCompact_iff o h).mpr (NoetherianSpace.isCompact _)

omit [CompactSpace Z] in
private theorem tail_of_mark (hs : IsSaturated S) (hm : o ∈ proj o '' S) :
    ∃ n, ∀ m ≥ n, pt o m ∈ S := by
  have hu := isSaturated_iff_forall_specLE.mp hs
  obtain ⟨x | n, hx, he⟩ := hm
  · change x = o at he
    subst x
    exact ⟨0, fun m _ ↦ hu _ hx _ (specLe_mu_z₀_pt o m)⟩
  exact ⟨n, fun m h ↦ hu _ hx _ (specLe_pt_pt o h)⟩

omit [CompactSpace Z] in
/-- Nonempty upper subsets of a fibre meet. -/
theorem image_inter {T : Set (Space o)} (hs : IsSaturated S) (ht : IsSaturated T) :
    proj o '' (S ∩ T) = proj o '' S ∩ proj o '' T := by
  refine subset_antisymm (image_inter_subset _ _ _) ?_
  rintro z ⟨hz, hz'⟩
  by_cases he : z = o
  · subst z
    obtain ⟨n, hn⟩ := tail_of_mark o hs hz
    obtain ⟨m, hm⟩ := tail_of_mark o ht hz'
    exact ⟨pt o (max n m), ⟨hn _ (le_max_left n m), hm _ (le_max_right n m)⟩, rfl⟩
  rw [mem_image_proj o he] at hz hz' ⊢
  exact ⟨hz, hz'⟩

/-- Coherence of the extension is equivalent to coherence of its old subspace. -/
theorem coherentSpace_iff [T1Space Z] (h : ClosedResiduals o) :
    CoherentSpace (Space o) ↔ CoherentSpace Z := by
  have sat (A : Set Z) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun _ hx _ he ↦ (specLe_iff_eq.mp he) ▸ hx
  constructor
  · intro hc
    have hs : Function.Surjective (proj o) := fun z ↦ ⟨mu o z, rfl⟩
    have he (A : Set Z) : IsCompact (proj o ⁻¹' A) ↔ IsCompact A := by
      rw [isCompact_iff o h, image_preimage_eq _ hs]
    have hu (A : Set Z) : IsSaturated (proj o ⁻¹' A) := by
      rw [isSaturated_iff_forall_specLE]
      intro x hx y hy
      exact isSaturated_iff_forall_specLE.mp (sat A) _ hx _ (hy.map (continuous_proj o))
    refine ⟨fun A B ha _ hb _ ↦ (he _).mp ?_⟩
    exact hc.isCompact_inter _ _ ((he A).mpr ha) (hu A) ((he B).mpr hb) (hu B)
  intro hc
  refine ⟨fun A B ha hA hb hB ↦ (isCompact_iff o h).mpr ?_⟩
  rw [image_inter o hA hB]
  exact hc.isCompact_inter _ _ (ha.image (continuous_proj o)) (sat _)
    (hb.image (continuous_proj o)) (sat _)

end TopologyByExample.InfiniteChain
