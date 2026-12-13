/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5180: completely regular, not normal, locally path connected, sequentially compact

TBE-OP-5180 (`OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6`)
asks for a completely regular, non-normal, locally path connected, sequentially compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.LongConeProduct`,
the product `LongRay × OnePoint (LongRay × Ioc 0 1)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5180

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5180** holds in ZFC: `LongConeProduct` is completely regular, not normal, locally
path connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6 :=
  ⟨LongConeProduct, inferInstance,
    LongConeOnePoint.completelyRegularSpace_prod,
    LongConeOnePoint.locallyPathConnectedSpace_prod,
    LongConeOnePoint.not_normalSpace_prod,
    LongConeOnePoint.seqCompactSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5180
