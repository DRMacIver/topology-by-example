/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

/-!
# TBE-OP-5266: First countable, Lindelöf, locally path connected, regular, not separable

Proves
`FrontierMined.OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE`
using `ConnectedEberleinComb.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5266

/-- `ConnectedEberleinComb.Space` realizes TBE-OP-5266. -/
theorem proved :
    OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  refine ⟨ConnectedEberleinComb.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact ConnectedEberleinComb.firstCountableTopology
  · exact inferInstance
  · exact connectedEberleinComb_locallyPathConnectedSpace
  · exact inferInstance
  · exact ConnectedEberleinComb.not_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5266
