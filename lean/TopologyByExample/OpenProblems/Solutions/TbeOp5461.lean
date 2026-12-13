/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5461: compact, locally connected, countable-dim, not finite-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385`
using `Sweep30F2Witnesses.BouquetOfCubes`, the shrinking bouquet of finite-dimensional cubes
`[0, 1]^(n + 1)` inside the Hilbert cube. It is compact Polish, locally connected,
countable-dimensional (a countable union of finite-dimensional cubes), and not finite-dimensional
(containing closed copies of `[0, 1]^(n + 1)` for every `n`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5461

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5461: `BouquetOfCubes` is a compact, locally connected, countable-dimensional,
infinite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385 :=
  ⟨BouquetOfCubes, inferInstance, BouquetOfCubes.compactSpace,
    BouquetOfCubes.isCompletelyMetrizableSpace, BouquetOfCubes.countableDimensionalSpace,
    BouquetOfCubes.not_finiteDimensionalSpace, BouquetOfCubes.locallyConnectedSpace,
    BouquetOfCubes.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5461
