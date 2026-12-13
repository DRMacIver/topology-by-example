/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5407: arcless hereditarily decomposable continuum plus two points

We prove `PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4` (in
`FrontierMined`). The witness is `SineInsertionConstruction.Space ⊕ Bool`, the disjoint sum of the
arcless hereditarily decomposable continuum with a two-point discrete space. It is compact
metrizable (hence Polish), disconnected (hence lacking the fixed-point property), totally
path-disconnected, not punctiform (the left summand is a nondegenerate continuum), and has a
countable dispersion set. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5407

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5407 holds: arcless hereditarily decomposable continuum plus two points realizes
the row. -/
theorem proved :
    PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4 :=
  ⟨SineInsertionConstruction.Space ⊕ Bool,
    inferInstance,
    Sweep30F1Witnesses.arclessBool_completelyMetrizable,
    Sweep30F1Witnesses.arclessBool_not_preconnected,
    Sweep30F1Witnesses.arclessBool_hasCountableDispersionSet,
    Sweep30F1Witnesses.arclessBool_not_punctiform,
    Sweep30F1Witnesses.arclessBool_separable,
    Sweep30F1Witnesses.arclessBool_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5407
