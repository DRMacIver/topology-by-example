/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitTime.Sum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exact increments in a neighbourhood of an escaping set

Backward sums of the cutoff weights give a bounded continuous
real function which increases by exactly one at each step
starting near the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.OrbitTime

variable {X : Type*} [TopologicalSpace X] {K : Set X} {n : ℕ} {f : X ≃ₜ X}

private theorem bound {b : X → ℝ} (hb : ∀ x, b x ∈ Icc (0 : ℝ) 1)
    (f : X ≃ₜ X) (n : ℕ) (x : X) : along f b 1 n x ∈ Icc (0 : ℝ) n := by
  induction n generalizing x with
  | zero => simp [along]
  | succ n ih =>
    obtain ⟨h₀, h₁⟩ := ih (f x)
    have h : 0 ≤ 1 + along f b 1 n (f x) := add_nonneg zero_le_one h₀
    change b x * (1 + along f b 1 n (f x)) ∈ Icc (0 : ℝ) ↑(n + 1)
    refine ⟨mul_nonneg (hb x).1 h, (mul_le_of_le_one_left h (hb x).2).trans ?_⟩
    rw [Nat.cast_succ, add_comm]
    exact add_le_add_left h₁ _

theorem Breaks.time {b : C(X, ℝ)} (hb : Breaks f b n) (h : ∀ x, b x ∈ Icc (0 : ℝ) 1) :
    ∃ r : C(X, ℝ), (∀ x, r x ∈ Icc (0 : ℝ) n) ∧
      ∀ x, b x = 1 → r (f x) = r x + 1 := by
  have hc : Continuous (1 : X → ℝ) := continuous_const
  refine ⟨⟨fun x ↦ along f.symm b 1 n (f.symm x),
    (continuous_along f.symm b.continuous hc n).comp f.symm.continuous⟩,
    fun x ↦ bound h _ _ _, fun x hx ↦ ?_⟩
  change along f.symm b 1 n (f.symm (f x)) = along f.symm b 1 n (f.symm x) + 1
  rw [f.symm_apply_apply, hb.symm.sum 1 x, hx, one_mul, add_comm]
  rfl

/-- An exact step of one near the whole set, with a bound on the total range. -/
theorem Leaves.time [T4Space X] (h : Leaves f K n) (hk : IsClosed K) :
    ∃ (U : Set X) (r : C(X, ℝ)), IsOpen U ∧ K ⊆ U ∧
      (∀ x, r x ∈ Icc (0 : ℝ) n) ∧ ∀ x ∈ U, r (f x) = r x + 1 := by
  obtain ⟨U, b, hu, hU, h', hb, hb'⟩ := h.cutoff hk
  obtain ⟨r, hr, hr'⟩ := hb'.time h'
  exact ⟨U, r, hu, hU, hr, fun x hx ↦ hr' x (hb x hx)⟩

assert_standard_axioms Leaves.time

end TopologyByExample.FixedPointIndex.OrbitTime
