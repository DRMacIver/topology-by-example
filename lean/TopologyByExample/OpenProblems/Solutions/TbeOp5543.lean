/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles

/-!
# TBE-OP-5543: Ultrafilter bridge tree over Bing's Example H is not separable

`BridgeProfiles.BingH` is `BiconnectedBridgeTree BingExampleH.Space`. Since `BingExampleH.point`
injects `ℝ` into `BingExampleH.Space`, the seed is uncountable, so the strict descendant subtrees
of distinct base points form uncountably many pairwise disjoint nonempty open sets. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5543

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5543: `BridgeProfiles.BingH` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBingHHasSeparable := by
  have hunc : ¬Countable BingExampleH.Space := fun _ ↦ by
    have hR : Countable ℝ := Function.Injective.countable BingExampleH.point_injective
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0 (α := ℝ))
  exact biconnectedBridgeTree_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5543
