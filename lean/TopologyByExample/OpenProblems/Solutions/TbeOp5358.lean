/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

/-!
# TBE-OP-5358: the uniform cone over the compactified disjoint cubes

We prove `PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C` (in
`FrontierMined`). The witness is `UniformCone CompactCubes`, the uniform-height cone over the
one-point compactification of the disjoint union of the cubes `[0, 1]^n` (`n ≥ 1`). It is compact
metrizable (hence Polish), contractible (hence path connected and connected),
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional (it contains
`CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5358

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5358 holds: the uniform cone over the compactified disjoint cubes realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C :=
  ⟨UniformCone CompactCubes,
    inferInstance,
    Sweep30F1Witnesses.coneCubes_completelyMetrizable,
    Sweep30F1Witnesses.coneCubes_not_finiteDimensional,
    Sweep30F1Witnesses.coneCubes_pathPreconnected,
    Sweep30F1Witnesses.coneCubes_separable,
    Sweep30F1Witnesses.coneCubes_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5358
