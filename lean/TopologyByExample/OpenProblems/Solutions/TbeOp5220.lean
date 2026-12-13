/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-!
# TBE-OP-5220: completely normal, connected, not path connected, locally conn., separable, σ-compact

TBE-OP-5220 (`OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3`)
asks for a completely normal, connected, non-path-connected, locally connected, separable,
`σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5220

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5220** holds in ZFC: `IteratedPseudoArc` is completely normal, connected, not path
connected, locally connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3 :=
  ⟨IteratedPseudoArc, inferInstance,
    inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5220
