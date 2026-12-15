/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ThreeSequenceDispersionSpace

/-!
# A semiregular space with a dispersion point that is not coherent (TBE-OP-10173)

The witness and its properties are in `TopologyByExample.Spaces.ThreeSequenceDispersionSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ThreeSequenceDispersionSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10173

/-- TBE-OP-10173 holds: there is a semiregular space with a dispersion point that is not
coherent. -/
theorem curated100Frontier10173 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10173 :=
  ⟨Pt, inferInstance, hasDispersionPoint, semiregularSpace, not_coherentSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10173
