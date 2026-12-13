/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

/-!
# TBE-OP-5265: Locally connected, not normal, regular, separable, weakly locally compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372`
using `ContinuumCubePunctured` (the continuum cube `[0, 1]^{[0, 1]}` with the zero function
removed).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5265

/-- `ContinuumCubePunctured` realizes TBE-OP-5265. -/
theorem proved :
    OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372 := by
  have : LocallyPathConnectedSpace ContinuumCubePunctured :=
    ContinuumCubePunctured.locallyPathConnectedSpace
  refine ⟨ContinuumCubePunctured, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact ContinuumCubePunctured.not_normalSpace
  · exact inferInstance
  · exact ContinuumCubePunctured.separableSpace
  · exact ContinuumCubePunctured.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5265
