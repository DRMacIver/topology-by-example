/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Calculus.FDeriv.Comp

/-!
# Multipliers of periodic orbits in an expanding set

A single expanding iterate on an invariant set forces the multiplier
of every periodic orbit there to have norm greater than one. The
expanding iterate need not return the periodic point to itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {f : 𝕜 → 𝕜} {S : Set 𝕜} {x : 𝕜}

/-- If the derivative expands on an invariant set, every positive
iterate expands there. -/
theorem one_lt_norm_deriv_iterate (hf : Differentiable 𝕜 f) (hm : MapsTo f S S)
    (hd : ∀ z ∈ S, 1 < ‖deriv f z‖) (hx : x ∈ S) {p : ℕ} (hp : 0 < p) :
    1 < ‖deriv (f^[p]) x‖ := by
  induction p with
  | zero => exact (lt_irrefl _ hp).elim
  | succ n ih =>
    rcases n.eq_zero_or_pos with rfl | hn
    · simpa using hd x hx
    rw [iterate_succ', deriv_comp x (hf _) (hf.iterate n _), norm_mul]
    exact one_lt_mul_of_lt_of_le (hd _ (hm.iterate n hx)) (ih hn).le

/-- The derivative of the return map at a periodic point of an
expanding system has norm greater than one. -/
theorem one_lt_norm_deriv_of_expanding_iterate (hf : Differentiable 𝕜 f) (hm : MapsTo f S S)
    {n : ℕ} (hd : ∀ z ∈ S, 1 < ‖deriv (f^[n]) z‖)
    {p : ℕ} (hp : 0 < p) (hx : x ∈ S) (he : IsPeriodicPt f p x) :
    1 < ‖deriv (f^[p]) x‖ := by
  have h := one_lt_norm_deriv_iterate (hf.iterate n) (hm.iterate n) hd hx hp
  rw [← iterate_mul, Nat.mul_comm n p, iterate_mul,
    (HasDerivAt.iterate x ((hf.iterate p) x).hasDerivAt he n).deriv, norm_pow] at h
  exact lt_of_not_ge fun h' ↦ h.not_ge (pow_le_one₀ (norm_nonneg _) h')

end TopologyByExample
