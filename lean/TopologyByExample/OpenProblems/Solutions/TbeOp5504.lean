/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# TBE-OP-5504: connected, countable-dim, not NLC, not `σ`-compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1`
using `ClosedPointWedge unitInterval CompleteErdosInfinity`. Both summands are connected
countable-dimensional Polish spaces; `I` is nontrivial and locally compact (preventing nowhere
local compactness), while `CompleteErdosInfinity` is not `σ`-compact.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5504

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5504: `ClosedPointWedge unitInterval CompleteErdosInfinity` is a connected,
countable-dimensional Polish space that is neither `σ`-compact nor nowhere locally compact. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1 :=
  by
  have _ : HasClosedPoint unitInterval := ⟨⟨0, isClosed_singleton⟩⟩
  have _ : HasClosedPoint CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.point, isClosed_singleton⟩⟩
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : DimAtMostOneSpace CompleteErdosInfinity := completeErdosDispersion_dimAtMostOne
  have _ : CountableDimensionalSpace CompleteErdosInfinity :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact ⟨ClosedPointWedge unitInterval CompleteErdosInfinity, inferInstance,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_countableDimensional_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_not_nowhereLocallyCompact_of_locallyCompact_left,
    wedge_separableSpace,
    wedge_not_sigmaCompact_right CompleteErdosInfinity.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5504
