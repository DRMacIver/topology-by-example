/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpenParacompact

/-!
# TBE-OP-10172

TBE-OP-10172: there is a locally relatively compact strongly connected space that is not
paracompact. The proof uses `TopologyByExample.Spaces.KhalimskyOmegaOneOpenParacompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10172

/-- TBE-OP-10172: there is a locally relatively compact strongly connected space that is not
paracompact. -/
theorem curated100Frontier10172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10172 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance, KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, KhalimskyOmegaOneOpen.not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10172
