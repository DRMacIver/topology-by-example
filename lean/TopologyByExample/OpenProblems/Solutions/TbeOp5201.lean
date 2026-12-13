/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-!
# TBE-OP-5201: regular, not normal, locally connected, separable, countably compact

TBE-OP-5201 (`OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C`)
asks for a regular, non-normal, locally connected, separable, countably compact space.

This file proves the statement in ZFC (`proved`) using `CubeClosure.CubeClosureProduct`, the
product `carrier × ContinuumCube` where `carrier ⊆ ContinuumCube` is the `ω₁`-closure of a
countable dense set under convex segments and sequential cluster points. Since `carrier` is a
proper dense countably compact subspace of `ContinuumCube`, `carrier × ContinuumCube` fails to be
normal by the Tamano-style non-normality theorem.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5201

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- **TBE-OP-5201** holds in ZFC: `CubeClosure.CubeClosureProduct` is regular, not normal,
locally connected, separable, and countably compact. -/
theorem proved :
    OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C :=
  ⟨CubeClosure.CubeClosureProduct, inferInstance,
    CubeClosure.countablyCompactSpace_product,
    CubeClosure.locallyConnectedSpace_product,
    CubeClosure.not_normalSpace_product,
    CubeClosure.regularSpace_product,
    CubeClosure.separableSpace_product⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5201
