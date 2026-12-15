/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.SigmaCompactPerfectlyNormalWeight

/-!
# Perfectly normal σ-compact spaces have weight at most `𝔠` (TBE-OP-8576)

Every perfectly normal σ-compact space has a base of cardinality at most `𝔠`
(`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8576

/-- `TBE-OP-8576` has a negative answer: every perfectly normal σ-compact space has weight at
most `𝔠`. -/
theorem not_curated100Frontier8576 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8576 := by
  rintro ⟨X, _, hP, hS, hW⟩
  exact hW weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8576
