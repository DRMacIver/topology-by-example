/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompletelyMetrizableScatteredCard

/-!
# Resolution of `TBE-OP-11075`

Every non-scattered completely metrizable space has cardinality at least `𝔠`, refuting
`TBE-OP-11075` in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11075

/-- Refutation of `TBE-OP-11075`: every non-scattered completely metrizable space has cardinality
at least `𝔠`. -/
theorem not_curated100Frontier11075 : ¬ Curated100Frontier11075 := by
  rintro ⟨X, _, hlt, _, hNS⟩
  exact not_le_of_gt hlt (continuum_le_cardinal_of_completelyMetrizable_not_scattered hNS)

end TopologyByExample.OpenProblems.Solutions.TbeOp11075
