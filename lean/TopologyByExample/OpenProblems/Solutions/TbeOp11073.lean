/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CountableExceptionHedgehog

/-!
# A hedgehog with continuum many spines and a countable-exception hub (TBE-OP-11073)

The witness and its properties are in `TopologyByExample.Spaces.CountableExceptionHedgehog`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal
open TopologyByExample.CountableExceptionHedgehog

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11073

/-- TBE-OP-11073 holds: there is a locally arc connected space of cardinality `𝔠` that is not
countably tight. -/
theorem curated100Frontier11073 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11073 :=
  ⟨Space, inferInstance, mk_space, locallyInjectivelyPathConnectedSpace, not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11073
