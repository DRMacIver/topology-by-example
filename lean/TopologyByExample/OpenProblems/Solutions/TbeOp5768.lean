/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-!
# TBE-OP-5768: the three-sphere is countable dense homogeneous

We prove `FrontierMined.PartialMatchThreeSphereHasCountableDenseHomogeneous`: the three-sphere
`S³` (the unit sphere of the quaternions) is countable dense homogeneous. It is compact metrizable,
hence completely metrizable, and the library proves it strongly locally homogeneous
(`CWManifolds.threeSphere_stronglyLocallyHomogeneous`); strongly locally homogeneous completely
metrizable spaces are countable dense homogeneous (a classical fact, here
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`). Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5768

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5768 holds: the three-sphere is countable dense homogeneous. -/
theorem proved : FrontierMined.PartialMatchThreeSphereHasCountableDenseHomogeneous := by
  have : StronglyLocallyHomogeneousSpace ThreeSphere :=
    CWManifolds.threeSphere_stronglyLocallyHomogeneous
  exact StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5768
