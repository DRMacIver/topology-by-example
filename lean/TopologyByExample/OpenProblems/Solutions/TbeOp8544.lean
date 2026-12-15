/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Theorems.SigmaCompactPerfectlyNormalWeight

/-!
# Perfectly normal σ-locally compact spaces have weight at most `𝔠` (TBE-OP-8544)

Every perfectly normal σ-compact space has a base of cardinality at most `𝔠`
(`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`);
a σ-locally compact space is σ-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8544

/-- `TBE-OP-8544` has a negative answer: every perfectly normal σ-locally compact space has
weight at most `𝔠`. -/
theorem not_curated100Frontier8544 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8544 := by
  rintro ⟨X, _, hP, ⟨hS, -⟩, hW⟩
  exact hW weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8544
