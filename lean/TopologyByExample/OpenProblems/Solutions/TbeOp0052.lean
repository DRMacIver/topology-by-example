/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Closed
public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Fresh
public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# An unconditionally closed subset that is not algebraic

The witness is a set of involutions in a central extension over the field with two
elements. It is closed in every Hausdorff group topology, while the identity is a
point of its Zariski closure outside the set.

Poór and Rinot, *A Shelah group in ZFC* (2025), prove the same existence statement
with a different group. The proof here constructs its witness directly.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0052

open MarkovWitness GroupTopologies

/-- There is a group with an unconditionally closed subset that is not algebraic. -/
theorem proved : TopologicalGroups.MoscowZfcUnconditionallyClosedNonAlgebraic := by
  refine ⟨G, inferInstance, A, isClosed_A, ?_⟩
  intro h
  exact Words.not_closed_of_fresh A one_not_mem fresh (isClosed_zariskiTopology_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0052
