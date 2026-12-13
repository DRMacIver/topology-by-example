/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.TbeOp5759

/-!
# TBE-OP-5757: the bouquet of pseudo-arcs over the split interval is not Corson compact

We prove `¬ FrontierMined.PartialMatchSplitIntervalPseudoArcHasCorsonCompact`. A separable
Corson compact space is metrizable. The space is separable (TBE-OP-5759: a continuous image of the
product of the split interval and the pseudo-arc) and it is not metrizable, since a fibre away from
the collapsed point contains a closed copy of the split interval. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5757

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5757: the bouquet of pseudo-arcs over the split interval is not Corson compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchSplitIntervalPseudoArcHasCorsonCompact :=
  fun h ↦ haveI := TbeOp5759.separableSpace
  SplitIntervalPseudoArc.not_metrizableSpace
    (@CompactHausdorff.corsonCompact_separable_metrizable _ _ h _)

end TopologyByExample.OpenProblems.Solutions.TbeOp5757
