/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactOpenPermutations
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# The compact-open topology on homeomorphisms of scattered T₁ P-spaces

Every compact subset of a T₁ P-space is finite. This lets us apply the criterion
for continuity of the group operations on a scattered space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5661

/-- The compact-open topology on the homeomorphism group of a scattered T₁ P-space is a
 group topology. -/
theorem compact_open {X : Type*} [TopologicalSpace X] [T1Space X] [PSpace X] [ScatteredSpace X] :
    CompactOpenHomeoGroup X := by
  apply CompactOpenPermutations.of_scattered
  intro K U hK _ _
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : Finite K := PSpace.finite_of_countablyCompactSpace
  exact Or.inl (Set.toFinite K)

end TopologyByExample.OpenProblems.Solutions.TbeOp5661
