/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.SigmaLevel

/-!
# A countably compact Hausdorff space that is not a Baire space (TBE-OP-8591)

The functions `ℝ → (ℕ → Bool)` that are constant off a countable set, with the pointwise topology
refined by the level sets `L n` (`TopologyByExample.SigmaLevel.Pt`), form a sequentially compact,
totally separated space that is not a Baire space; it is therefore countably compact and Hausdorff.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8591

/-- TBE-OP-8591 has a positive answer. -/
theorem curated100Frontier8591 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8591 := by
  have := SigmaLevel.seqCompactSpace
  exact ⟨SigmaLevel.Pt, inferInstance, inferInstance, SigmaLevel.t2Space,
    SigmaLevel.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8591
