/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.OmegaOneEventualSuccessors

/-!
# A countably paracompact space with KC square that is not sober (TBE-OP-10215)

The countable ordinals whose nonempty open sets are the order-open sets containing all sufficiently
large successor ordinals, `TopologyByExample.OmegaOneEventualSuccessors.Space`, are countably
paracompact with KC square, and not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OmegaOneEventualSuccessors

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10215

/-- TBE-OP-10215 has a positive answer: the countable ordinals, with the order-open sets that
contain all sufficiently large successor ordinals as open sets, form a countably paracompact
space with KC square that is not sober. -/
theorem curated100Frontier10215 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10215 :=
  ⟨Space, inferInstance, countablyParacompact, kcSquare, notSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10215
