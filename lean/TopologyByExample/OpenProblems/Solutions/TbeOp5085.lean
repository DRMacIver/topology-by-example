/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-!
# TBE-OP-5085: bihomogeneous, not strongly locally homogeneous, not a topological group

We prove
`HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3`.
The witness is `ℝ × CofiniteTopology ℕ` (`RealCofinite.Sp`). It is bihomogeneous, not Hausdorff
(hence admits no topological group structure), and not strongly locally homogeneous (any
homeomorphism supported outside `ℝ × {0}` fixes `(0, 0)` and hence preserves the fiber
`{0} × ℕ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5085

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

/-- TBE-OP-5085 holds, witnessed by `ℝ × CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 :=
  ⟨RealCofinite.Sp, inferInstance, RealCofinite.not_admitsGroup, RealCofinite.bihomogeneous,
    RealCofinite.not_slh, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5085
