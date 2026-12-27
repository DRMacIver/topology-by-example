/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProfiles
public import TopologyByExample.Theorems.SparseCubeLastTest
public import TopologyByExample.Theorems.SparseCubeOuter

/-!
# Countable outer character and disjoint dense Gδ sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

variable (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
    [MetrizableSpace G] [Nontrivial G]

/-- A sequence of labels converging to the extra point supplies the tests. -/
theorem function_not_weaklyVolterra : ¬ WeaklyVolterraSpace (Cp G) := by
  apply (family.functionModel G).not_weaklyVolterra (family.injective.comp marks_injective)
  intro x
  have h := (x.property.continuousAt.tendsto.comp tends).sub
    (tendsto_const_nhds (x := x.val family.star))
  rw [sub_self] at h
  exact h

/-- No nonempty compact set has countable character in the function group. -/
theorem function_no_compact : ¬ HasCompactSetOfCountableCharacter (Cp G) := by
  have := domain_uncountable
  exact (family.functionModel G).no_compact_character

end Ranked

end TopologyByExample.IdealPoint
