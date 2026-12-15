/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CoarseBetaSpace

/-!
# TBE-OP-9531

The coarsened `βℕ` is weakly locally compact, not Baire, and
has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9531

/-- `Curated100Frontier9531` holds: the coarsened `βℕ` is weakly locally compact, not Baire, and
has no nontrivial convergent sequence. -/
theorem curated100Frontier9531 : OpenProblems.FrontierMined.Curated100Frontier9531 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9531
