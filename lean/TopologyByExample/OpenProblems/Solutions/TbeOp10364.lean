/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CoarseBetaSpace

/-!
# TBE-OP-10364

The coarsened `βℕ` is σ-compact and weakly locally compact,
not Baire, and has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10364

/-- `Curated100Frontier10364` holds: the coarsened `βℕ` is σ-compact and weakly locally compact,
not Baire, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10364 : OpenProblems.FrontierMined.Curated100Frontier10364 :=
  ⟨CoarseBeta, inferInstance, ⟨inferInstance, inferInstance⟩, not_baireSpace,
    not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10364
