/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPatches
public import TopologyByExample.Spaces.ThinDeletionDiscrete
public import TopologyByExample.Theorems.LocalCountability

/-!
# Extent in each neighbourhood of a bounded deletion space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [PerfectSpace X] {κ : Cardinal.{0}}

/-- Every nonempty open set contains a closed discrete set attaining the global extent. -/
theorem local_extent {U : Set (Space X κ)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ D ⊆ U, IsClosed D ∧ IsDiscrete D ∧ #D = min (max ℵ₀ κ) 𝔠 := by
  obtain ⟨V, hv, hnv, hs⟩ := inside hu hn
  have : PolishSpace V := hv.isGδ.polishSpace
  have : Uncountable V := by
    rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, big_open hv hnv]
    exact aleph0_lt_continuum.not_ge
  obtain ⟨N, hN, he, -⟩ := large_set V
  have hd := IsInducing.subtypeVal.isNowhereDense_image hN
  have hc : #(Subtype.val '' N) = 𝔠 := (mk_image_eq Subtype.val_injective).trans he
  obtain ⟨F, hf, hF⟩ := le_mk_iff_exists_subset.mp
    ((min_le_right (max ℵ₀ κ) 𝔠).trans hc.ge)
  have hi : F ∈ ideal X κ := ⟨hd.mono hf, hF.trans_le (min_le_left _ _)⟩
  obtain ⟨h₁, h₂⟩ := closed_discrete hi
  refine ⟨_, (preimage_mono (hf.trans ?_)).trans hs, h₁, h₂, (mk_preimage_equiv toBase _).trans hF⟩
  rintro _ ⟨x, -, rfl⟩
  exact x.property

theorem not_local [Nonempty X] (h : ℵ₀ < κ) : ¬LocallyLindelofSpace (Space X κ) := by
  intro hl
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hu, hU⟩ := hl.out (toBase.symm x)
  obtain ⟨V, hv, ho, hx⟩ := _root_.mem_nhds_iff.mp hu
  obtain ⟨D, hs, hc, hd, he⟩ := local_extent ho ⟨_, hx⟩
  have hb := le_aleph0_iff_set_countable.mpr
    ((hU.of_isClosed_subset hc (hs.trans hv)).countable_of_isDiscrete hd)
  rw [he] at hb
  exact (lt_min (h.trans_le (le_max_right _ _)) aleph0_lt_continuum).not_ge hb

end TopologyByExample.ThinDeletion
