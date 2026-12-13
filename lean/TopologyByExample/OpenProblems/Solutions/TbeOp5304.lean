/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-!
# TBE-OP-5304: normal, connected, not path connected, locally connected, second countable, σ-compact

TBE-OP-5304 (`OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81`)
asks for a normal, connected, non-path-connected, locally connected, second countable, `σ`-compact
space.

This file proves the statement in ZFC (`proved`) using
`Deep1OtherPropsIteratedPseudoArc.IteratedPseudoArc`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5304

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-- **TBE-OP-5304** holds in ZFC: `IteratedPseudoArc` is normal, connected, not path connected,
locally connected, second countable, and `σ`-compact. -/
theorem proved :
    OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81 :=
  ⟨IteratedPseudoArc, inferInstance,
    IteratedPseudoArc.preconnectedSpace,
    IteratedPseudoArc.locallyConnectedSpace,
    inferInstance,
    IteratedPseudoArc.not_pathPreconnectedSpace,
    IteratedPseudoArc.secondCountableTopology,
    IteratedPseudoArc.sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5304
