/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5312: Hausdorff, not regular, connected, not path conn., separable, cnt. comp., ¬seq. comp.

TBE-OP-5312 (`OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303`)
asks for a Hausdorff, non-regular, connected, non-path-connected, separable, countably compact,
non-sequentially-compact space.

This file proves the statement in ZFC (`proved`) using
`AlteredContinuumCube.AlteredContinuumProduct`, the product of `AlteredContinuumCube` (obtained by
declaring the `Σ`-product closed in `[0, 1]^I`) with the pseudo-arc `PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5312

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5312** holds in ZFC: `AlteredContinuumCube.AlteredContinuumProduct` is Hausdorff,
not regular, connected, not path connected, separable, countably compact, and not sequentially
compact. -/
theorem proved :
    OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303 :=
  ⟨AlteredContinuumCube.AlteredContinuumProduct, inferInstance,
    AlteredContinuumCube.preconnectedSpace_product,
    AlteredContinuumCube.countablyCompactSpace_product,
    AlteredContinuumCube.not_pathPreconnectedSpace_product,
    AlteredContinuumCube.not_regularSpace_product,
    AlteredContinuumCube.separableSpace_product,
    AlteredContinuumCube.not_seqCompactSpace_product,
    (by have _ := AlteredContinuumCube.t25Space_product; infer_instance)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5312
