/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses

/-!
# TBE-OP-5203: completely regular, locally connected, separable, not Lindelöf, countably compact

We prove the row using `Sweep30E1.PCompactConvex`, the `p`-compact convex subspace of
`ContinuumCube` generated from a countable dense subset by transfinite recursion of length `ω₁`.
It is completely regular, locally connected (convex in the product), separable, countably compact
(closed under `p`-limits), and noncompact (dense proper subset of `ContinuumCube`), hence not
Lindelöf. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5203

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5203 holds: `Sweep30E1.PCompactConvex` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x068CompletelyRegularAndLocallyConnectedAndSeparablHAC05C3 :=
  ⟨PCompactConvex, inferInstance,
    PCompactConvex.completelyRegularSpace,
    PCompactConvex.countablyCompactSpace,
    PCompactConvex.not_lindelofSpace,
    PCompactConvex.locallyConnectedSpace,
    PCompactConvex.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5203
