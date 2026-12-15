/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.MadNoetherian

/-!
# TBE-OP-11003

TBE-OP-11003: there is a locally arc connected Noetherian space that is not radial. The proof uses
`TopologyByExample.Spaces.MadNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11003

/-- TBE-OP-11003: there is a locally arc connected Noetherian space that is not radial. -/
theorem curated100Frontier11003 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11003 :=
  ⟨MadNoetherian.Space, inferInstance, MadNoetherian.locallyInjectivelyPathConnectedSpace,
    MadNoetherian.noetherianSpace, MadNoetherian.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11003
