/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5177: regular, not normal, locally path connected, sequentially compact

TBE-OP-5177 (`OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C`)
asks for a regular, non-normal, locally path connected, sequentially compact space.

This file proves the statement in ZFC (`proved`) using `Deep1OtherPropsSpaces.LongConeProduct`,
the product `LongRay × OnePoint (LongRay × Ioc 0 1)`. It is completely regular (hence regular),
locally path connected, sequentially compact, and contains `OmegaOne × OnePoint OmegaOne` as a
closed subspace, so it is not normal.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5177

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5177** holds in ZFC: `LongConeProduct` is regular, not normal, locally path
connected, and sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C :=
  ⟨LongConeProduct, inferInstance,
    LongConeOnePoint.locallyPathConnectedSpace_prod,
    LongConeOnePoint.not_normalSpace_prod,
    (by have _ := LongConeOnePoint.completelyRegularSpace_prod; infer_instance),
    LongConeOnePoint.seqCompactSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5177
