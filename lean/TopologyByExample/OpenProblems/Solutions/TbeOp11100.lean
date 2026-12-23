/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.BetaNatBranchSubspace

/-!
# Resolution of `TBE-OP-11100`

Thin wrapper applying `TopologyByExample.BetaNatBranchSubspace` to settle `TBE-OP-11100`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11100

/-- Resolution of `TBE-OP-11100`: `ℕ ∪ range branchUltrafilter ⊆ βℕ` has cardinality `𝔠`, is
sequentially discrete, and is not countable dense homogeneous. -/
theorem curated100Frontier11100 : Curated100Frontier11100 :=
  ⟨BetaNatBranchSubspace.Space, inferInstance, BetaNatBranchSubspace.card_space,
    BetaNatBranchSubspace.sequentiallyDiscreteSpace,
    BetaNatBranchSubspace.not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11100
