/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelof.WitnessTower
public import TopologyByExample.OpenProblems.Solutions.CpLindelof.ReverseHit
public import TopologyByExample.OpenProblems.Solutions.CpLindelof.RemainderLindelof
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# Lindelöfness is invariant under t-equivalence

This answers the question in Spaces of Functions in Pointwise Topology in the
Encyclopedia of General Topology, p. 134. For each compact part of the output
remainder, select countably many coordinates excluding every possible reverse
label there. Every actual output point has a reverse label at an actual input point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0077
/-- A homeomorphism of pointwise function spaces preserves Lindelöfness of the underlying spaces. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesLindelof := by
  rintro X Y _ _ _ _ ⟨e⟩ _
  apply lindelof_of_separated_models
  intro P hc disj
  obtain ⟨A, B, C, D, cd, ac, bd, he, stable⟩ := witness_families e P hc disj
  exact ⟨D, cd, separates_of_reverse_hit B D stable (reverse_hit A B C D ac bd e he)⟩
end TopologyByExample.OpenProblems.Solutions.TbeOp0077
