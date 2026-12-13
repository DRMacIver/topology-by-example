/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5299: completely regular, connected, separable, not Lindelöf, countably compact, WLC

TBE-OP-5299 (`OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0`)
asks for a completely regular, connected, separable, non-Lindelöf, countably compact, weakly
locally compact space.

This file proves the statement in ZFC (`proved`) using `BetaHalfLine.Punctured`, the punctured
Stone–Čech compactification `β[0, ∞) \ {remPt}`. It is locally compact Hausdorff (hence
completely regular and weakly locally compact), connected, separable, countably compact, and not
compact (hence not Lindelöf).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5299

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5299** holds in ZFC: `BetaHalfLine.Punctured` is completely regular, connected,
separable, not Lindelöf, countably compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0 :=
  ⟨BetaHalfLine.Punctured, inferInstance,
    inferInstance,
    BetaHalfLine.preconnectedSpace_punctured,
    BetaHalfLine.countablyCompactSpace_punctured,
    BetaHalfLine.not_lindelofSpace_punctured,
    BetaHalfLine.separableSpace_punctured,
    BetaHalfLine.weaklyLocallyCompactSpace_punctured⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5299
