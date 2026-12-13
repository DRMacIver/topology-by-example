/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Solutions.TbeOp5588
public import TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

/-!
# TBE-OP-5788: the uncountable star is not Lindelöf

We prove `¬ FrontierMined.PartialMatchUncountableStarHasLindelof`. In the wedge of `ω₁` unit
intervals with the weak topology, every set of tips of spokes meets each spoke in at most one
point, so it is closed (TBE-OP-5588). The tips thus form an uncountable closed discrete set, which
cannot exist in a Lindelöf space. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5788

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  CWStar

/-- TBE-OP-5788: the uncountable star is not Lindelöf. -/
theorem disproved : ¬ FrontierMined.PartialMatchUncountableStarHasLindelof :=
  fun h ↦ not_countable_univ (by
    simpa using (@Sweep29BDiscrete.countable_of_forall_isClosed _ _ h _ fun _ ht ↦
      TbeOp5588.isClosed_of_subset_range_tip ht).preimage
        (TbeOp5588.tip_injective (ι := OmegaOne)))

end TopologyByExample.OpenProblems.Solutions.TbeOp5788
