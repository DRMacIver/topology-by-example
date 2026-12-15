/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CoarseBetaSpace

/-!
# TBE-OP-9626

The coarsened `βℕ` is compact, not Baire, and has no
nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9626

/-- `Curated100Frontier9626` holds: the coarsened `βℕ` is compact, not Baire, and has no
nontrivial convergent sequence. -/
theorem curated100Frontier9626 : OpenProblems.FrontierMined.Curated100Frontier9626 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9626
