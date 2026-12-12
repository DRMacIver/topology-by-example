/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# TBE-OP-5705: the homeomorphism group of the countable power of the rationals is not abelian

The space `ℕ → ℚ` does not have an abelian homeomorphism group. Swapping the coordinates `0`
and `1` does not commute with adding `1` in coordinate `0` only: applied to the zero sequence in
the two orders, they give sequences differing at coordinate `1`. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5705

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5705 fails: the homeomorphism group of `ℕ → ℚ` is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchRationalsPowerHasAbelianHomeomorphismGroup :=
  not_abelianHomeomorphismGroup_pi (ι := ℕ) (i := 0) (j := 1) (y₀ := (0 : ℚ)) (by decide)
    (Homeomorph.addRight 1) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp5705
