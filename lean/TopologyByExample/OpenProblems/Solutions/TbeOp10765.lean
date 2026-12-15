/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOneBlocks

/-!
# A rigid sequentially compact space that is not weakly locally compact (TBE-OP-10765)

The blocks `ω₁ · (n + 1)` with the down-set topology, together with a point whose neighbourhoods
contain all but finitely many blocks (`TopologyByExample.OmegaOneBlocks.Pt`), form a rigid
sequentially compact space that is not weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10765

open TopologyByExample.OmegaOneBlocks

/-- TBE-OP-10765 has a positive answer: the blocks `ω₁ · (n + 1)` with the down-set topology,
together with a point whose neighbourhoods contain all but finitely many blocks, form a rigid
sequentially compact space that is not weakly locally compact. -/
theorem curated100Frontier10765 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10765 :=
  ⟨Pt, inferInstance, Pt.rigidSpace, Pt.seqCompactSpace, Pt.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10765
