/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.CompactComplementRationals

/-!
# TBE-OP-10333

TBE-OP-10333: there is a homogeneous σ-compact, weakly locally compact space that is not locally
compact. The proof uses `TopologyByExample.Spaces.CompactComplementRationals`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10333

open TopologyByExample.CompactComplementRationals

/-- TBE-OP-10333: there is a homogeneous σ-compact, weakly locally compact space that is not
locally compact. -/
theorem curated100Frontier10333 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10333 :=
  ⟨CQ, inferInstance, homogeneousSpace, ⟨inferInstance, inferInstance⟩, not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10333
