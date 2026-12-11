/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-!
# TBE-OP-5738: the Rubin–Schori–Walsh space is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchRswSpaceHasStronglyLocallyHomogeneous`. Since `RSWSpace`
is completely metrizable, strong local homogeneity would imply countable dense homogeneity via
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`,
contradicting `rswSpace_not_countableDenseHomogeneous`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5738

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-- TBE-OP-5738 fails: `RSWSpace` is completely metrizable and not countable dense homogeneous,
hence not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchRswSpaceHasStronglyLocallyHomogeneous := by
  intro hSLH
  have _ : StronglyLocallyHomogeneousSpace RSWSpace := hSLH
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  exact rswSpace_not_countableDenseHomogeneous
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5738
