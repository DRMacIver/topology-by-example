/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.ArcPathTools

/-!
# Local arc connectedness of sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

private theorem liftProp {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [LocallyArcConnectedSpace B] {f : A → B} (hf : IsOpenEmbedding f) :
    LocallyArcConnectedSpace A := by
  have h' := locallyArcConnectedSpace_open hf.isOpen_range
  exact (Homeomorph.locallyArcConnectedSpace_iff hf.isEmbedding.toHomeomorph).mpr h'
/-- A binary sum is locally arc connected precisely when its two summands are. -/
theorem locallyArcConnectedSpace_sum_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    LocallyArcConnectedSpace (X ⊕ Y) ↔ LocallyArcConnectedSpace X ∧ LocallyArcConnectedSpace Y := by
  constructor
  · intro h
    exact ⟨liftProp (B := X ⊕ Y) IsOpenEmbedding.inl,
      liftProp (B := X ⊕ Y) IsOpenEmbedding.inr⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z U hU hz ↦ ?_⟩
    cases z with
    | inl x => exact LocallyArcConnectedSpace.exists_open_image IsOpenEmbedding.inl x hU hz
    | inr y => exact LocallyArcConnectedSpace.exists_open_image IsOpenEmbedding.inr y hU hz

end TopologyByExample
