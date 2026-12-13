/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-!
# TBE-OP-5264: locally connected, not locally path connected, metrizable, σ-compact

TBE-OP-5264 (`OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB`)
asks for a locally connected, non-locally-path-connected, metrizable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5264

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5264** holds in ZFC: `IteratedPseudoArc` is locally connected, not locally path
connected, metrizable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_locallyPathConnectedSpace,
    inferInstance,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5264
