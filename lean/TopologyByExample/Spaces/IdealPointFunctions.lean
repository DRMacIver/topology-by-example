/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointDomain
public import TopologyByExample.Spaces.IdealPointLindelof

/-!
# Lindelöf spaces of continuous functions on one-point extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

/-- Continuous functions with the topology induced by the full product. -/
abbrev Functions (Y : Type) [TopologicalSpace Y] := {f : I.Domain → Y // Continuous f}

/-- Continuity need only be checked at the distinguished point. -/
theorem continuous_iff {f : I.Domain → Y} :
    Continuous f ↔ ∀ V : Set Y, IsOpen V → f I.star ∈ V →
      I.Small {d | f (I.point d) ∉ V} := by
  rw [continuous_def]
  exact Iff.rfl

/-- Lindelöfness of the ideal in the binary cube suffices for the
pointwise topology for any second countable target. -/
theorem lindelof_functions (hl : LindelofSpace I.bits) (Y : Type) [TopologicalSpace Y]
    [SecondCountableTopology Y] : LindelofSpace (I.Functions Y) := by
  have he : {f : I.Domain → Y | Continuous f} = I.convergent Y := by
    ext f
    exact I.continuous_iff
  refine (isLindelof_iff_lindelofSpace (s := {f : I.Domain → Y | Continuous f})).mp ?_
  rw [he]
  exact I.isLindelof_convergent hl Y

variable (Y : Type) [TopologicalSpace Y] (J : Type)

/-- Taking a product of the target spaces amounts to taking a product
of the spaces of continuous functions, in the pointwise topology. -/
def coordinates : I.Functions (J → Y) ≃ₜ (J → I.Functions Y) where
  toFun x j := ⟨fun d ↦ x.val d j, (continuous_apply j).comp x.property⟩
  invFun y := ⟨fun d j ↦ (y j).val d, continuous_pi fun j ↦ (y j).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun j ↦ Continuous.subtype_mk
    (continuous_pi fun d ↦
      (continuous_apply j).comp ((continuous_apply d).comp continuous_subtypeVal)) _
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun d ↦ continuous_pi fun j ↦ ?_
    exact (continuous_apply d).comp
      (continuous_subtypeVal.comp (continuous_apply (A := fun _ : J ↦ I.Functions Y) j))

/-- The same ideal hypothesis gives Lindelöfness of every countable power. -/
theorem lindelof_power [SecondCountableTopology Y] [Countable J]
    (hl : LindelofSpace I.bits) : LindelofSpace (J → I.Functions Y) := by
  have := I.lindelof_functions hl (J → Y)
  exact (I.coordinates Y J).symm.isClosedEmbedding.LindelofSpace

end System

end TopologyByExample.IdealPoint
