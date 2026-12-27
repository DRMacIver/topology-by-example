/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProximal
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Pointwise group operations on continuous maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    (I : System D)

/-- Continuous functions as an additive subgroup of the full product. -/
def subgroup (Y : Type) [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y] :
    AddSubgroup (I.Domain → Y) where
  carrier := {f | Continuous f}
  add_mem' := fun hf hg ↦ Continuous.add hf hg
  zero_mem' := continuous_const
  neg_mem' := fun hf ↦ Continuous.neg hf

/-- The pointwise topology makes the function space a topological group. -/
theorem function_group : AdmitsTopologicalGroupStructure (I.Functions Y) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup (X := I.subgroup Y)

/-- The ambient W-group can be taken to be the function group itself. -/
theorem function_wgroup [T1Space Y] [FirstCountableTopology Y] [PseudoMetrizableSpace Y] :
    EmbedsInWGroup (I.Functions Y) := by
  have : ProximalSpace (I.Functions Y) := I.proximal
  exact ⟨_, _, I.function_group (Y := Y), ProximalSpace.wSpace, id, IsEmbedding.id⟩

end System

end TopologyByExample.IdealPoint
