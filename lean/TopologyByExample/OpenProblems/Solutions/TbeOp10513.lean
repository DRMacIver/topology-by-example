/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.PLimitClosure

/-!
# An anticompact countably compact space with more than `2 ^ 𝔠` points (TBE-OP-10513)

The closure of a large discrete set under `p`-limits (`TopologyByExample.PLimitClosure`)
is anticompact and countably compact and has more than `2 ^ 𝔠` points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.PLimitClosure

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10513

/-- There is an anticompact countably compact space with more than `2 ^ 𝔠` points. -/
theorem curated100Frontier10513 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10513 :=
  ⟨Space, inferInstance, anticompactSpace, countablyCompactSpace, not_mk_space_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10513
