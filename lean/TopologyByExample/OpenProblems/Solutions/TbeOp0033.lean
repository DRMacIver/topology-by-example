/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Theorems.NumberOfOpenSets.CountablePower
public import TopologyByExample.Theorems.NumberOfOpenSets.Singular
public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Bound

/-!
# The number of open subsets of an infinite compact Hausdorff space

Shelah's Conclusion 2.13(2) in *Remarks on the numbers of ideals of Boolean
algebra and open sets of a topology* settles de Groot's question. For an
infinite compact Hausdorff space, raising the number of open sets to the
countable power leaves it unchanged.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0033

/-- The number of open sets of an infinite compact Hausdorff space is a fixed
point of countable cardinal exponentiation. -/
theorem proved : CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2 := by
  intro X _ _ _ _
  exact ShelahAssembly.countable_power_of_weightSpread X
    (ShelahWeight.weight_power_bound (fun hs hl => ShelahSingular.attained X hs hl))

end TopologyByExample.OpenProblems.Solutions.TbeOp0033
