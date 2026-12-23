/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LevelConeTransfers
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CountablyParacompactFirstCountable

/-!
# Level cones are not countably paracompact

The cone over a point of `X` is a closed subspace of the level cone over a T₁ space `X`. It is a
first-countable Hausdorff space that is not regular, and such a space is not countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LevelCone

variable {L X : Type*} [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X]

/-- The cone over a point is a closed subspace of the cone over a T₁ space. -/
theorem isClosedEmbedding_ray [T1Space X] (x : X) : IsClosedEmbedding (ray (L := L) x) := by
  refine ⟨isEmbedding_ray x, ?_⟩
  have : range (ray (L := L) x) = (of '' (Prod.fst ⁻¹' {x})ᶜ)ᶜ := by
    ext z
    cases z with
    | apex => simpa using ⟨apex, rfl⟩
    | of p =>
      obtain ⟨a, y⟩ := p
      constructor
      · rintro ⟨w, hw⟩ ⟨q, hq, h⟩
        cases w with
        | apex => exact of_ne_apex _ hw.symm
        | of r => exact hq (congrArg Prod.fst (of_injective (h.trans hw.symm)))
      · intro h
        obtain rfl : a = x := by
          by_contra hax
          exact h ⟨_, hax, rfl⟩
        exact ⟨of ((), y), rfl⟩
  rw [this, isClosed_compl_iff]
  exact isOpenEmbedding_of.isOpenMap _ (isClosed_singleton.preimage continuous_fst).isOpen_compl

/-- The level cone over a nonempty T₁ space is not countably paracompact. -/
theorem not_countablyParacompactSpace [FirstCountableTopology L] [T2Space L] [T1Space X]
    [Nonempty X] : ¬CountablyParacompactSpace (LevelCone L X) := fun _ ↦ by
  have : CountablyParacompactSpace (LevelCone L Unit) :=
    (isClosedEmbedding_ray (Classical.arbitrary X)).countablyParacompactSpace
  have : FirstCountableTopology (LevelCone L Unit) := firstCountableTopology_iff.2 inferInstance
  have : T2Space (LevelCone L Unit) := t2Space
  exact not_regularSpace (L := L) (X := Unit)
    regularSpace_of_r1Space_of_firstCountableTopology_of_countablyParacompactSpace

end TopologyByExample.LevelCone
