/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaTwoCountablyClosedBounded

/-!
# A sequentially compact space with KC square that is not sober (TBE-OP-10601)

The witness and its properties are in `TopologyByExample.Spaces.OmegaTwoCountablyClosedBounded`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Ordinal hiding univ
open Cardinal hiding univ
open TopologyByExample.OmegaTwoCountablyClosedBounded

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10601

/-- Resolution of `TBE-OP-10601`: `ω₂`, with the whole space and the bounded sets closed under
countable suprema as closed sets, has KC square, is sequentially compact, and is not sober. -/
theorem curated100Frontier10601 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10601 :=
  ⟨Space, inferInstance, kcSquare, seqCompactSpace, not_soberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10601
