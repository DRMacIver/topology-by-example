/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0831.Matrix
public import TopologyByExample.OpenProblems.Solutions.TbeOp0831.Topology

/-!
# Countable pseudocharacter need not reflect from discrete closures in Cₚ(X)

For Problem 63 of V. V. Tkachuk, *Cₚ-theory in 2022*, Questions Answers Gen.
Topology 41 (2023), we take the distinct rows of a binary matrix as a subspace
of the product cube on ω₂. Each discrete family of continuous functions has
size at most ℵ₁. Its closure admits a continuous injection into the countable power
of the real line, while the full function space has uncountable pseudocharacter.

The matrix construction follows an informal argument developed for this problem.
The formal proof replaces the strong matrix coloring in that argument by a
rectangular coloring and finite tests. The reference for the walk argument is
given in the coloring module.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.TierA.Op0831

/-- A negative answer to TBE-OP-0831 in ZFC. -/
theorem not_discretely_countable_pseudocharacter :
    ¬ QagtPartQ3.TkachukCpDiscretelyCountablePseudocharImpliesCountablePseudochar := by
  obtain ⟨x, hd, hp, hz, hs⟩ := exists_matrix
  exact not_discretely_countable_pseudocharacter_of_matrix x hd hp hz hs

end TopologyByExample.OpenProblems.TierA.Op0831
