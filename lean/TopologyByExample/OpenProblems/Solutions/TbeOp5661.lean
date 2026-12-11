/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations
public import TopologyByExample.Spaces.MisraPart03

/-!
# Compact-open homeomorphisms of Misra's E₀

In a scattered space the evaluation of homeomorphisms is locally constant at each individual
point. Compact subsets of a T₁ P-space are finite, so its compact-open topology is determined
by these point evaluations. Misra's E₀ satisfies both hypotheses.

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

/-- Misra's E₀ has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchMisraE0HasCompactOpenHomeoGroup := compact_open

end TopologyByExample.OpenProblems.Solutions.TbeOp5661
