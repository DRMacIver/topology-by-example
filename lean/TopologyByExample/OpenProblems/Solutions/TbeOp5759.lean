/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5759: the bouquet of pseudo-arcs over the split interval is separable

We prove `FrontierMined.PartialMatchSplitIntervalPseudoArcHasSeparable`. The space is the quotient
of the product of the split interval and the pseudo-arc collapsing the fibre over the origin of the
pseudo-arc. The split interval is separable and the pseudo-arc is a compact metric space, so the
product is separable, and so is its continuous image under the quotient map. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5759

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace SplitIntervalPseudoArc
  SuslinCantorCone

attribute [local instance] origin in
/-- The bouquet of pseudo-arcs over the split interval is separable: it is a continuous image of
the product of the split interval and the pseudo-arc. -/
theorem separableSpace : SeparableSpace Space := by
  have hs : Function.Surjective (collapse DoubleArrow PseudoArcConstruction.Space) :=
    ClosedSetCollapse.surjective ⟨(Classical.arbitrary DoubleArrow, ⊥), rfl⟩
  exact hs.denseRange.separableSpace continuous_collapse

/-- TBE-OP-5759: the bouquet of pseudo-arcs over the split interval is separable. -/
theorem proved : FrontierMined.PartialMatchSplitIntervalPseudoArcHasSeparable :=
  separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5759
