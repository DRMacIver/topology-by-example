/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5429: a rigid attachment over the uniform cone of disjoint cubes times the unit interval

We prove `PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional` (in
`FrontierMined`). The witness is `RigidConeCubesI`, the rigid dendrite-attachment space over
`UniformCone CompactCubes × I`. It is compact metrizable (hence Polish), rigid, weakly
infinite-dimensional (as a countable-dimensional compactum), and not finite-dimensional (it
contains `CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5429

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5429 holds: a rigid attachment over the uniform cone of disjoint cubes times the
unit interval realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional :=
  ⟨Sweep30F1Witnesses.RigidConeCubesI,
    inferInstance,
    Sweep30F1Witnesses.rigidConeCubesI_completelyMetrizable,
    Sweep30F1Witnesses.rigidConeCubesI_not_finiteDimensional,
    Sweep30F1Witnesses.rigidConeCubesI_rigid,
    Sweep30F1Witnesses.rigidConeCubesI_separable,
    Sweep30F1Witnesses.rigidConeCubesI_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5429
