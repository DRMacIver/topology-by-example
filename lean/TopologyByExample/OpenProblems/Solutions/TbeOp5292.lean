/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

/-!
# TBE-OP-5292: Completely regular, not first countable, locally connected, separable, seq. compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236`
using `HellyModDoubleArrow.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5292

/-- `HellyModDoubleArrow.Space` realizes TBE-OP-5292. -/
theorem proved :
    OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 := by
  have : FrechetUrysohnSpace HellyModDoubleArrow.Space :=
    HellyModDoubleArrow.frechetUrysohnSpace
  have : RadialSpace HellyModDoubleArrow.Space := CompactHausdorff.frechetUrysohn_radial
  refine ⟨HellyModDoubleArrow.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact HellyModDoubleArrow.not_firstCountableTopology
  · exact hellyModDoubleArrow_locallyConnectedSpace
  · exact HellyModDoubleArrow.separableSpace
  · exact CompactHausdorff.radial_compact_t2_seqCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp5292
