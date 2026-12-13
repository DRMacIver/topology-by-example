/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5115: admits a topological group structure, not compact, not strongly locally homogeneous

We prove
`HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5`.
The witness is the additive topological group `ℝ × ℚ`, which is non-compact and fails strong local
homogeneity because any homeomorphism supported in `(-1, 1) × ℚ` fixes `(2, 0)` and preserves the
connected component `ℝ × {0}`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5115

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5115 holds, witnessed by `ℝ × ℚ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5 :=
  ⟨RealRat.Sp, inferInstance, RealRat.admitsGroup, RealRat.not_compact, RealRat.not_slh,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5115
