/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5293: Completely regular, not Lindelöf, locally path connected, separable, WLC

Proves
`FrontierMined.OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A`
using `ContinuumCubePunctured` (the continuum cube `[0, 1]^{[0, 1]}` with the zero function
removed).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5293

/-- `ContinuumCubePunctured` realizes TBE-OP-5293. -/
theorem proved :
    OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A := by
  refine ⟨ContinuumCubePunctured, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · intro _
    have : ParacompactSpace ContinuumCubePunctured :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact ContinuumCubePunctured.not_normalSpace
      normalSpace_of_paracompactSpace_of_regularSpace
  · exact ContinuumCubePunctured.locallyPathConnectedSpace
  · exact ContinuumCubePunctured.separableSpace
  · exact ContinuumCubePunctured.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5293
