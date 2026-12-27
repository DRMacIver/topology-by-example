/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSubpara
public import TopologyByExample.Spaces.ThinDeletionCardinals
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle009

/-!
# More bounds on coverings and extent

Subparacompactness and submetacompactness have the same
threshold as countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X]
  {κ : Cardinal.{0}}

theorem no_countable_extent (hk : ℵ₀ < κ) :
    ¬∀ s : Set (Space X κ), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨D, hc, hd, he⟩ := large_discrete (X := X) (κ := κ)
  exact (lt_min (hk.trans_le (le_max_right _ _)) aleph0_lt_continuum).not_ge
    (he.ge.trans (le_aleph0_iff_set_countable.mpr (countableExtent_iff.mp h D hc hd)))

theorem submeta_bound : SubmetacompactSpace (Space X κ) ↔ 𝔠 ≤ κ :=
  ⟨fun _ ↦ meta_bound.mp (Refinements.countablyMetacompact_of_submeta (X := Space X κ)),
    fun h ↦ by
      have := subpara_full (X := X) h
      exact submeta_of_subpara⟩

theorem subpara_bound : SubparacompactSpace (Space X κ) ↔ 𝔠 ≤ κ :=
  ⟨fun _ ↦ submeta_bound.mp (submeta_of_subpara (X := Space X κ)), subpara_full⟩

theorem cover_one :
    (CountablyMetacompactSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) ∧
    (SubmetacompactSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) ∧
    (SubparacompactSpace (Space X ℵ₁) ↔ (𝔠 : Cardinal.{0}) = ℵ₁) := by
  have h : (𝔠 : Cardinal.{0}) ≤ ℵ₁ ↔ (𝔠 : Cardinal.{0}) = ℵ₁ :=
    ⟨fun h ↦ h.antisymm aleph_one_le_continuum, fun h ↦ h.le⟩
  exact ⟨meta_bound.trans h, submeta_bound.trans h, subpara_bound.trans h⟩

end TopologyByExample.ThinDeletion
