/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.EdgedPlank

/-!
# A locally relatively compact, strongly connected, non-countably-paracompact space (TBE-OP-10534)

The deleted plank with edges `TopologyByExample.EdgedPlank.P` is locally relatively compact and
strongly connected but not countably paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10534

/-- `TBE-OP-10534`: a locally relatively compact, strongly connected space that is not countably
paracompact. -/
theorem curated100Frontier10534 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10534 :=
  ⟨EdgedPlank.P, inferInstance, EdgedPlank.locallyRelativelyCompactSpace,
    EdgedPlank.stronglyConnectedSpace, EdgedPlank.notCountablyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10534
