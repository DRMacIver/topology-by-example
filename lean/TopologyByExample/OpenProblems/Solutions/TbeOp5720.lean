/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# TBE-OP-5720: the homeomorphism group of the continuum power of the real line is not abelian

The space `unitInterval → ℝ` (the power of the real line indexed by the unit interval) does not
have an abelian homeomorphism group. Swapping the coordinates `0` and `1` does not commute with
adding `1` in coordinate `0` only: applied to the zero function in the two orders, they give
functions differing at coordinate `1`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5720

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5720 fails: the homeomorphism group of the continuum power of `ℝ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealsContinuumPowerHasAbelianHomeomorphismGroup :=
  not_abelianHomeomorphismGroup_pi (ι := unitInterval) (i := 0) (j := 1) (y₀ := (0 : ℝ))
    (by simp) (Homeomorph.addRight 1) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp5720
