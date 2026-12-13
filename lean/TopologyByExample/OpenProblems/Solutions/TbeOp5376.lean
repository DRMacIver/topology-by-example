/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5376: the countable metric hedgehog

We prove `PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4` (in
`FrontierMined`). The witness is `Spaces.CountableMetricHedgehog.Hedgehog`, the countable metric
hedgehog in `ℓ¹`. It is Polish, locally connected, non-compact, not locally compact (every ball
around the origin contains a discrete sequence on distinct spines), contractible (by radial
scaling to the origin) and hence path connected, has the fixed-point property, and has a countable
dispersion set (the origin together with all rational points on the spines). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5376

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5376 holds: the countable metric hedgehog realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 :=
  ⟨Spaces.CountableMetricHedgehog.Hedgehog,
    inferInstance,
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.hedgehog_hasCountableDispersionSet,
    Sweep30F1Witnesses.hedgehog_not_locallyCompact,
    Spaces.CountableMetricHedgehog.locallyConnected,
    Spaces.CountableMetricHedgehog.separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5376
