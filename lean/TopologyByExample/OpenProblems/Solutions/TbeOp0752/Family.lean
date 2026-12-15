/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Borel
public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Construction
public import TopologyByExample.OpenProblems.Solutions.TbeOp0752.Test

/-!
# An almost disjoint family controlling real matrices

The Borel dichotomy applies to a family of branches coded by Baire space. The category
argument in the matrix test provides a witness to failure of acceptance inside any bad pair.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set CardinalCharacteristics TopologyByExample.BaireBranches

/-- An uncountable almost disjoint family on which acceptance controls the matrix. -/
theorem exists_few : ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ ¬ A.Countable ∧ Few A :=
  construct branch branch_infinite branch_ad measurable_bad good_of_accepts

end TopologyByExample.OpenProblems.Solutions.TbeOp0752
