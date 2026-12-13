/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianOrbitCore

/-!
# Distinguishing summands by commutativity

A connected summand with nonabelian homeomorphism group cannot be moved
into a summand with abelian homeomorphism group, since commutativity
passes to clopen subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected nonabelian summand is invariant next to an abelian summand. -/
theorem sum_preserves_inl_of_nonabelian_abelian [PreconnectedSpace X]
    [AbelianHomeomorphismGroup Y] (hn : ¬AbelianHomeomorphismGroup X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range Sum.inl = range Sum.inl := by
  have step (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : f '' range Sum.inl ⊆ range Sum.inl := by
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    cases hx : f (Sum.inl x) with
    | inl z => exact mem_range_self z
    | inr y =>
      exfalso
      have hpre : IsPreconnected (f '' range Sum.inl) :=
        (isPreconnected_range continuous_inl).image f f.continuous.continuousOn
      have hs : f '' range Sum.inl ⊆ range Sum.inr := hpre.subset_isClopen isClopen_range_inr
        ⟨Sum.inr y, ⟨_, mem_range_self x, hx⟩, mem_range_self y⟩
      have hg (z : X) : ∃ w : Y, Sum.inr w = f (Sum.inl z) := hs ⟨_, mem_range_self z, rfl⟩
      choose g hg using hg
      have he : (Sum.inr : Y → X ⊕ Y) ∘ g = f ∘ Sum.inl := funext hg
      have hi : IsEmbedding g := (IsEmbedding.inr (X := X)).of_comp_iff.mp
        (he.symm ▸ f.isEmbedding.comp IsEmbedding.inl)
      have hc : IsClopen (f '' range Sum.inl) :=
        ⟨f.isClosedMap _ isClopen_range_inl.1, f.isOpenMap _ isClopen_range_inl.2⟩
      have he' : range g = (Sum.inr : Y → X ⊕ Y) ⁻¹' (f '' range Sum.inl) := by
        rw [← range_comp, ← he, range_comp, preimage_image_eq _ Sum.inr_injective]
      have hcg : IsClopen (range g) := he'.symm ▸ hc.preimage continuous_inr
      exact hn ((Homeomorph.abelianHomeomorphismGroup_iff hi.toHomeomorph).mpr
        (abelianHomeomorphismGroup_of_isClopen hcg))
  refine Subset.antisymm (step h) fun z hz => ?_
  exact ⟨_, step h.symm ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩

end TopologyByExample.HomeoGroups
