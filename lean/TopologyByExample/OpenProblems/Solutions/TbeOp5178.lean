/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-!
# TBE-OP-5178: normal, connected, not path connected, locally connected, separable, σ-compact

TBE-OP-5178 (`OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06`)
asks for a normal, connected, non-path-connected, locally connected, separable, `σ`-compact space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`, the countable isometric direct limit of
compact metric stages obtained by iteratively attaching scaled pseudo-arcs along finite
`1 / 2 ^ n`-nets. It is metrizable (hence normal), connected, locally connected, separable,
`σ`-compact, and totally path disconnected (hence not path connected).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5178

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5178** holds in ZFC: `IteratedPseudoArc` is normal, connected, not path connected,
locally connected, separable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    inferInstance,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.separableSpace,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5178
