/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

/-!
# TBE-OP-5334: Completely regular, first countable, locally path connected, not sep., σ-compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E`
using `ConnectedEberleinComb.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5334

/-- `ConnectedEberleinComb.Space` realizes TBE-OP-5334. -/
theorem proved :
    OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  refine ⟨ConnectedEberleinComb.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact ConnectedEberleinComb.firstCountableTopology
  · exact connectedEberleinComb_locallyPathConnectedSpace
  · exact ConnectedEberleinComb.not_separableSpace
  · exact inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5334
