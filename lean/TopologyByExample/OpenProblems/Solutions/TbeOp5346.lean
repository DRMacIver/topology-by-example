/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5346: Urysohn, not T3.5, connected, not path conn., separable, cnt. comp., ¬seq. comp.

TBE-OP-5346 (`OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B`)
asks for a Urysohn (`T25Space`), non-completely-regular, connected, non-path-connected, separable,
countably compact, non-sequentially-compact space.

This file proves the statement in ZFC (`proved`) using
`AlteredContinuumCube.AlteredContinuumProduct`, the product of `AlteredContinuumCube` with the
pseudo-arc `PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5346

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5346** holds in ZFC: `AlteredContinuumCube.AlteredContinuumProduct` is Urysohn,
not completely regular, connected, not path connected, separable, countably compact, and not
sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B :=
  ⟨AlteredContinuumCube.AlteredContinuumProduct, inferInstance,
    fun h ↦ AlteredContinuumCube.not_regularSpace_product (by have _ := h; infer_instance),
    AlteredContinuumCube.preconnectedSpace_product,
    AlteredContinuumCube.countablyCompactSpace_product,
    AlteredContinuumCube.not_pathPreconnectedSpace_product,
    AlteredContinuumCube.separableSpace_product,
    AlteredContinuumCube.not_seqCompactSpace_product,
    AlteredContinuumCube.t25Space_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5346
