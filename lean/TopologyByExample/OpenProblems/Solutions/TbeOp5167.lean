/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5167: Hausdorff, not regular, locally connected, countably compact

TBE-OP-5167 (`OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact`)
asks for a Hausdorff, non-regular, locally connected, countably compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.AlteredLongStrip`,
the one-point extension of `LongRay × [0, 1]` whose neighbourhoods of `∞` omit the closed cofinal
set `{(ofOmegaOne β, 0) | β : OmegaOne}`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5167

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5167** holds in ZFC: `AlteredLongStrip` is Hausdorff, not regular, locally
connected, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact :=
  ⟨AlteredLongStrip, inferInstance,
    AlteredLongStrip.countablyCompactSpace,
    AlteredLongStrip.locallyConnectedSpace,
    AlteredLongStrip.not_regularSpace,
    AlteredLongStrip.t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5167
