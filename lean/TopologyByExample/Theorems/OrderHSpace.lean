/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Lattice
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# H-space structures from linear orders

Maximum gives a continuous multiplication with the least element as its unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Maximum is a continuous multiplication with strict unit in a linear order with bottom. -/
theorem admitsHSpace_of_orderBot [LinearOrder X] [OrderBot X] [OrderTopology X] :
    AdmitsHSpaceStructure X := by
  let : MulOneClass X :=
    { mul := max
      one := ⊥
      one_mul := fun _ ↦ max_eq_right bot_le
      mul_one := fun _ ↦ max_eq_left bot_le }
  let : ContinuousMul X := ⟨continuous_fst.max continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace X⟩⟩

/-- Completely linearly orderable spaces admit H-space structures. -/
theorem completeLinearlyOrderable_admitsHSpace
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    AdmitsHSpaceStructure X := by
  obtain ⟨o, ho⟩ := h
  exact admitsHSpace_of_orderBot

end TopologyByExample
