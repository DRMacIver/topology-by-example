/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-!
# TBE-OP-5194: regular, locally connected, not locally path connected, separable, σ-compact

TBE-OP-5194 (`OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603`)
asks for a regular, locally connected, non-locally-path-connected, separable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5194

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5194** holds in ZFC: `IteratedPseudoArc` is regular, locally connected, not locally
path connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_locallyPathConnectedSpace,
    inferInstance,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5194
