/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Shani.Analytic
public import TopologyByExample.OpenProblems.Solutions.Shani.Topology

/-!
# A counterexample to the countable-spread square conjecture

Assaf Shani's *On Moore's partition* (2016), Theorems 13–14 and Corollary 15, gives a two-column
coloring of the first uncountable ordinal. Shani records an earlier announcement by Yinhe Peng
and Liuzhen Wu. We mark the diagonal of each color profile and prove directly that the resulting
regular nonseparable T₁ space has a square of countable spread.
Thus the implication in the catalogue fails in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0018

open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-- Countable spread of the square of a regular T₁ space does not imply hereditary separability. -/
theorem disproved : ¬ TodorcevicConjectureMSquareCountableSpread := by
  obtain ⟨c, hc⟩ : ∃ c, ShaniSquare.Rectangles c := ShaniAnalytic.exists_rectangles
  exact ShaniSquare.refutes_of_rectangles c hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0018
