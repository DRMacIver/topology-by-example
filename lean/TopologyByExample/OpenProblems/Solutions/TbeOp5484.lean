/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5484: compact, locally connected, weakly infinite-dim, not finite-dim Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195`
using `Sweep30F2Witnesses.BouquetOfCubes`, the shrinking bouquet of finite-dimensional cubes
`[0, 1]^(n + 1)` inside the Hilbert cube. It is compact Polish, locally connected,
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5484

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5484: `BouquetOfCubes` is a compact, locally connected, weakly infinite-dimensional,
not finite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195 :=
  ⟨BouquetOfCubes, inferInstance, BouquetOfCubes.compactSpace,
    BouquetOfCubes.isCompletelyMetrizableSpace, BouquetOfCubes.not_finiteDimensionalSpace,
    BouquetOfCubes.locallyConnectedSpace, BouquetOfCubes.separableSpace,
    BouquetOfCubes.weaklyInfiniteDimensionalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5484
