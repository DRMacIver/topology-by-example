/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIndicators
public import TopologyByExample.Theorems.TinyBundle011

/-!
# Detecting Lindelöfness by a single target

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

open PointwiseFunctionSpace

/-- The ordinary pointwise function space gives the very same topology. -/
def presentation (Y : Type) [TopologicalSpace Y] :
    PointwiseFunctionSpace I.Domain Y ≃ₜ I.Functions Y :=
  homeomorphSubtype

/-- Testing Lindelöfness with any single nontrivial second countable
Hausdorff target suffices. -/
theorem lindelof_iff (Y : Type) [TopologicalSpace Y] [T2Space Y] [Nontrivial Y]
    [SecondCountableTopology Y] :
    LindelofSpace (I.Functions Y) ↔ LindelofSpace I.bits := by
  refine ⟨fun h ↦ ?_, fun h ↦ I.lindelof_functions h Y⟩
  obtain ⟨a, b, hne⟩ := exists_pair_ne Y
  let e : Bool → Y := fun i ↦ if i then b else a
  have hi : Injective e := by
    intro i j
    cases i <;> cases j <;> simp [e, hne, Ne.symm hne]
  exact isLindelof_univ_iff.mp ((I.isClosedEmbedding_indicator e hi).isLindelof_preimage
    isLindelof_univ)

end System

end TopologyByExample.IdealPoint
