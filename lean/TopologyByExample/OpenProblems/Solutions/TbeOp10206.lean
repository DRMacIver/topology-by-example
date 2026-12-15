/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ContinuumFan

/-!
# A realcompact space of cardinality `𝔠` and weight above `𝔠` (TBE-OP-10206)

The fan `TopologyByExample.ContinuumFan.Fan` of continuum many sequences converging to one vertex
has cardinality `𝔠`, is realcompact, and has weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10206

/-- `TBE-OP-10206`: a realcompact space of cardinality `𝔠` whose weight exceeds `𝔠`. -/
theorem curated100Frontier10206 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10206 :=
  ⟨ContinuumFan.Fan, inferInstance, ContinuumFan.mkFan, ContinuumFan.realcompactSpace,
    ContinuumFan.notWeightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10206
