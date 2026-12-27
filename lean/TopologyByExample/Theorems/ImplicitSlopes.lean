/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.Deriv.Basic

/-!
# Implicit differentiation by divided differences

A factorisation of the variation of a known function as the
variation of an unknown one times a continuous nonzero factor
suffices to differentiate the latter. In particular a continuous
branch of simple zeros can be differentiated by factoring just
in the variable being solved for.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {a d : 𝕜} {u f c : 𝕜 → 𝕜}

/-- Remove a continuous factor from a first-order difference. -/
theorem hasDerivAt_of_sub_eq_mul_sub (hf : HasDerivAt f d a)
    (hc : ContinuousAt c a) (hn : c a ≠ 0)
    (he : ∀ᶠ b in 𝓝 a, f b - f a = c b * (u b - u a)) :
    HasDerivAt u (d / c a) a := by
  rw [hasDerivAt_iff_tendsto_slope]
  apply (hf.tendsto_slope.div (hc.tendsto.mono_left nhdsWithin_le_nhds) hn).congr'
  filter_upwards [he.filter_mono nhdsWithin_le_nhds,
    (hc.eventually_ne hn).filter_mono nhdsWithin_le_nhds] with b hb hb'
  rw [Pi.div_apply, slope_def_field, slope_def_field, hb, mul_div_assoc,
    mul_div_cancel_left₀ _ hb']

/-- A branch of zeros is differentiable when the variation in
the second variable has a continuous nonzero divided difference.
Only the first partial derivative at the original point is needed. -/
theorem hasDerivAt_of_zero_branch {F : 𝕜 → 𝕜 → 𝕜}
    (hf : HasDerivAt (fun b ↦ F b (u a)) d a)
    (hc : ContinuousAt c a) (hn : c a ≠ 0) (hz : ∀ᶠ b in 𝓝 a, F b (u b) = 0)
    (he : ∀ b, F b (u b) - F b (u a) = c b * (u b - u a)) :
    HasDerivAt u (-d / c a) a := by
  refine hasDerivAt_of_sub_eq_mul_sub hf.neg hc hn ?_
  filter_upwards [hz] with b hb
  simpa only [Pi.neg_apply, hz.self_of_nhds, neg_zero, sub_zero, hb, zero_sub] using he b

end TopologyByExample
