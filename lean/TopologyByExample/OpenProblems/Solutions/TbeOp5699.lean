/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3

/-!
# TBE-OP-5699: the pseudo-arc is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchPseudoArcHasStronglyLocallyHomogeneous`. Since the
pseudo-arc is a compact metrizable continuum, strong local homogeneity would imply countable dense
homogeneity (via `countableDenseHomogeneous_of_stronglyLocallyHomogeneous`), which by Ungar's
theorem (`PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected`) would force local
connectedness, contradicting `PseudoArcConstruction.not_locallyConnectedSpace`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5699

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh

/-- TBE-OP-5699 fails: the pseudo-arc is compact, connected, metrizable, and not locally
connected, so by Ungar's theorem it is not countable dense homogeneous and hence not strongly
locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchPseudoArcHasStronglyLocallyHomogeneous := by
  intro hSLH
  have _ : StronglyLocallyHomogeneousSpace PseudoArcConstruction.Space := hSLH
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have _ : CountableDenseHomogeneousSpace PseudoArcConstruction.Space :=
    countableDenseHomogeneous_of_stronglyLocallyHomogeneous
  exact PseudoArcConstruction.not_locallyConnectedSpace
    PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected

end TopologyByExample.OpenProblems.Solutions.TbeOp5699
