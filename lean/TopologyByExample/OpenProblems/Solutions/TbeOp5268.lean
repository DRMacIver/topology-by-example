/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5268: regular, not normal, connected, separable, countably compact, weakly locally compact

TBE-OP-5268 (`OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B`)
asks for a regular, non-normal, connected, separable, countably compact, weakly locally compact
space.

This file proves the statement in ZFC (`proved`) using `BetaHalfLine.BetaHalfLineProduct`, the
product `(β[0, ∞) \ {remPt}) × β[0, ∞)`. Since no nontrivial sequence in `β[0, ∞)` converges to a
remainder point `remPt`, the punctured space is countably compact, connected, separable, and
locally compact Hausdorff, and its product with `β[0, ∞)` fails to be normal by the Tamano-style
non-normality theorem.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5268

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5268** holds in ZFC: `BetaHalfLine.BetaHalfLineProduct` is regular, not normal,
connected, separable, countably compact, and weakly locally compact. -/
theorem proved :
    OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B :=
  ⟨BetaHalfLine.BetaHalfLineProduct, inferInstance,
    BetaHalfLine.preconnectedSpace_product,
    BetaHalfLine.countablyCompactSpace_product,
    BetaHalfLine.not_normalSpace_product,
    inferInstance,
    BetaHalfLine.separableSpace_product,
    BetaHalfLine.weaklyLocallyCompactSpace_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5268
