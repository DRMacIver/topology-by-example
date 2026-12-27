/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinDefs
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Restricting a match to a dense subspace

A relatively dense set in a dense subspace is ambient dense, so a
color-preserving ambient homeomorphism suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V] {X : Set V}

/-- If all matches can be realized in the ambient space, the dense subspace
is countable dense homogeneous. -/
theorem Matched.cdh (h : Matched X) (hd : Dense X) : CountableDenseHomogeneousSpace X := by
  constructor
  intro D E hcD hdD hcE hdE
  obtain ⟨g, hDE, hg⟩ := h _ _ (hcD.image Subtype.val)
    (hd.denseRange_subtypeVal.dense_image continuous_subtypeVal hdD) (hcE.image Subtype.val)
    (hd.denseRange_subtypeVal.dense_image continuous_subtypeVal hdE)
    (image_subset_iff.mpr fun x _ ↦ x.property) (image_subset_iff.mpr fun x _ ↦ x.property)
  let e : X ≃ₜ X := g.subtype fun x ↦ (hg x).symm
  refine ⟨e, ?_⟩
  apply (image_injective.mpr Subtype.val_injective)
  rw [image_image]
  rw [image_image] at hDE
  exact hDE

end TopologyByExample.CDHBernstein
