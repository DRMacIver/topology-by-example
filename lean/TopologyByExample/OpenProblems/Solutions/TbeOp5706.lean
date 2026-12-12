/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-!
# TBE-OP-5706: the countable power of the rationals is strongly locally homogeneous

The space `ℕ → ℚ` is strongly locally homogeneous. It is Hausdorff and zero-dimensional (a
product of zero-dimensional spaces), and its homeomorphism group acts transitively (by
translations). In such a space, for `a ≠ b` in an open set `W` and a homeomorphism `τ` with
`τ a = b`, a small clopen set `A ∋ a` in `W` is disjoint from `τ '' A ⊆ W`, and the map equal
to `τ` on `A`, to `τ⁻¹` on `τ '' A` and to the identity elsewhere is a homeomorphism supported
in `W` sending `a` to `b`. A short standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5706

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5706 holds: `ℕ → ℚ` is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchRationalsPowerHasStronglyLocallyHomogeneous := by
  have : ZeroDimensionalSpace (ℕ → ℚ) := zeroDimensionalSpace_pi
  exact stronglyLocallyHomogeneousSpace_of_zeroDimensional
    (pi_transitive fun _ a b ↦ ⟨Homeomorph.addRight (b - a), by simp⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp5706
