/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.RatApex

/-!
# A countable sequentially discrete space with a dispersion point (TBE-OP-7909)

The refined rationals with an apex (`TopologyByExample.RatApex`) have a dispersion point, are
sequentially discrete, and are not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7909

/-- TBE-OP-7909 has a positive answer. -/
theorem curated100Frontier7909 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7909 :=
  ⟨RatApex, inferInstance, inferInstance, inferInstance,
    RatApex.not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7909
