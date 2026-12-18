/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import all TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# A noncompact connected summand

When the components of the other summand are compact, the noncompact
connected summand is invariant under every homeomorphism. This lets us
transfer countable dense homogeneity across the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A noncompact connected summand is preserved when every component of the other
summand is compact. -/
theorem sum_invariant_of_compact_components [ConnectedSpace X] [Nonempty Y]
    (hx : ¬CompactSpace X) (hy : ∀ y : Y, IsCompact (connectedComponent y)) :
    ∀ h : X ⊕ Y ≃ₜ X ⊕ Y, h '' range Sum.inl = range Sum.inl := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let r : X ⊕ Y → Y := Sum.elim (fun _ ↦ y₀) id
  have hr : Continuous r := continuous_const.sumElim continuous_id
  have keep (h : X ⊕ Y ≃ₜ X ⊕ Y) : h '' range Sum.inl ⊆ range Sum.inl := by
    have hc : IsPreconnected (h '' range Sum.inl) :=
      (isPreconnected_range continuous_inl).image h h.continuous.continuousOn
    rcases isPreconnected_sum_subset_inl_or_inr hc with hs | hs
    · exact hs
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    let y := r (h (Sum.inl x))
    have hsub : r '' (h '' range Sum.inl) ⊆ connectedComponent y :=
      (hc.image r hr.continuousOn).subset_connectedComponent
        ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, rfl⟩
    have hk : IsCompact (h '' range Sum.inl) := by
      refine ((hy y).image continuous_inr).of_isClosed_subset
        (h.isClosedMap _ IsClosedEmbedding.inl.isClosed_range) ?_
      intro z hz
      obtain ⟨b, rfl⟩ := hs hz
      exact ⟨b, hsub ⟨_, hz, rfl⟩, rfl⟩
    exfalso
    apply hx
    apply isCompact_univ_iff.mp
    have he : IsEmbedding (Sum.inl : X → X ⊕ Y) := .inl
    rw [he.isCompact_iff, image_univ, h.isEmbedding.isCompact_iff]
    exact hk
  intro h
  refine Subset.antisymm (keep h) ?_
  intro z hz
  exact ⟨_, keep h.symm (mem_image_of_mem _ hz), h.apply_symm_apply z⟩

/-- A countable summand allows countable dense homogeneity to be reflected
when every homeomorphism preserves the first summand. -/
theorem sum_cdh_left_of_inv_countable [Countable Y]
    (h : ∀ f : X ⊕ Y ≃ₜ X ⊕ Y, f '' range Sum.inl = range Sum.inl) :
    CountableDenseHomogeneousSpace (X ⊕ Y) → CountableDenseHomogeneousSpace X := by
  intro hc
  by_cases hx : SeparableSpace X
  · have keep (f : X ⊕ Y ≃ₜ X ⊕ Y) (x : X) : ∃ x', f (Sum.inl x) = Sum.inl x' := by
      obtain ⟨z, hz⟩ := (h f).subset (mem_image_of_mem _ (mem_range_self x))
      exact ⟨z, hz.symm⟩
    exact ((sum_cdh_iff_of_preserves_inl keep).mp hc).1
  exact ⟨fun D _ hd hd' _ _ ↦ (hx ⟨⟨D, hd, hd'⟩⟩).elim⟩

end TopologyByExample.HomeoGroups
