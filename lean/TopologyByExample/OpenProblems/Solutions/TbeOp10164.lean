/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.StationaryPsi

/-!
# A pseudocompact Tychonoff space that is not countably metacompact (TBE-OP-10164)

The space `TopologyByExample.StationaryPsi.Space`, built from a free ultrafilter Ψ-like
construction over `ω₁` and Ulam's disjoint stationary sets, is completely regular and
pseudocompact but not countably metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.StationaryPsi

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10164

/-- TBE-OP-10164: a completely regular pseudocompact space that is not countably metacompact. -/
theorem curated100Frontier10164 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10164 :=
  ⟨Space, inferInstance, inferInstance, pseudocompactSpace, notCountablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10164
