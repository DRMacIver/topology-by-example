/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5295: completely regular, connected, first countable, separable, not σ-compact, WLC

TBE-OP-5295 (`OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68`)
asks for a completely regular, connected, first countable, separable, non-`σ`-compact, weakly
locally compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.PrueferHalfPlane`,
the Prüfer half-plane (open upper half-plane `ℝ × (0, ∞)` with boundary `ℝ × ℝ` attached via
slanted half-disk charts). It is locally compact Hausdorff (hence completely regular), connected,
first countable, separable, and contains an uncountable closed discrete subset `{(a, 0) | a : ℝ}`
so it cannot be `σ`-compact.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5295

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5295** holds in ZFC: `PrueferHalfPlane` is completely regular, connected, first
countable, separable, not `σ`-compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68 :=
  ⟨PrueferHalfPlane, inferInstance,
    PrueferHalfPlane.completelyRegularSpace,
    PrueferHalfPlane.preconnectedSpace,
    PrueferHalfPlane.firstCountableTopology,
    PrueferHalfPlane.separableSpace,
    PrueferHalfPlane.not_sigmaCompactSpace,
    PrueferHalfPlane.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5295
