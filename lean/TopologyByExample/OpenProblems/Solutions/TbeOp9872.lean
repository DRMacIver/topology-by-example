/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CoarseBetaSpace

/-!
# A countably compact non-Baire space without nontrivial convergent sequences (TBE-OP-9872)

The coarsened `βℕ` of `TopologyByExample.CoarseBetaSpace` is compact, hence countably compact; it
is not Baire and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9872

/-- `Curated100Frontier9872` holds: the coarsened `βℕ` is countably compact, not Baire, and has
no nontrivial convergent sequence. -/
theorem curated100Frontier9872 : OpenProblems.FrontierMined.Curated100Frontier9872 :=
  ⟨CoarseBeta, inferInstance, inferInstance, not_baireSpace, not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9872
