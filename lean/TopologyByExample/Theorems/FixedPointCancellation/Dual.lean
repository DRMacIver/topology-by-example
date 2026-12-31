/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Prod
public import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Choosing a functional for an eigenline

Normalize on the chosen axis, impose a strict sign on one other
vector and require a nonzero value on a third. Two candidate values
for the positive test suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

private theorem dual_pair {x y : E} (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ ψ : E →ₗ[ℝ] ℝ, ψ x ≠ 0 ∧ ψ y ≠ 0 := by
  obtain ⟨f, hf⟩ := Module.Projective.exists_dual_ne_zero ℝ hx
  obtain ⟨g, hg⟩ := Module.Projective.exists_dual_ne_zero ℝ hy
  by_cases h : f y = 0
  · by_cases h' : g x = 0
    · exact ⟨f + g, by simpa only [LinearMap.add_apply, h', add_zero] using hf,
        by simpa only [LinearMap.add_apply, h, zero_add] using hg⟩
    exact ⟨g, h', hg⟩
  exact ⟨f, hf, h⟩

private theorem two_trials (a b : ℝ) {u v : ℝ} (hu : u ≠ 0) (hv : v ≠ 0) :
    ∃ c : ℝ, 0 < a + c * u ∧ b + c * v ≠ 0 := by
  let c (t : ℝ) := (t - a) / u
  have he (t) : a + c t * u = t := by
    unfold c
    rw [div_mul_cancel₀ _ hu, add_sub_cancel]
  by_cases h : b + c 1 * v = 0
  · refine ⟨c 2, (he _).symm ▸ (show (0:ℝ) < 2 by norm_num), fun h' ↦ ?_⟩
    have h'' : c 1 = c 2 := mul_right_cancel₀ hv (add_left_cancel (h.trans h'.symm))
    have h₁ := he 1
    rw [h'', he] at h₁
    linarith
  exact ⟨c 1, (he _).symm ▸ zero_lt_one, h⟩

/-- The chosen functional reads the last coordinate on the axis. -/
theorem axis_functional {u v : E × ℝ} (hu : u.1 ≠ 0) (hv : v.1 ≠ 0) :
    ∃ φ : (E × ℝ) →ₗ[ℝ] ℝ, φ (0, 1) = 1 ∧ 0 < φ u ∧ φ v ≠ 0 := by
  obtain ⟨ψ, hψ, hψ'⟩ := dual_pair hu hv
  obtain ⟨c, hc, hc'⟩ := two_trials u.2 v.2 hψ hψ'
  refine ⟨LinearMap.snd ℝ E ℝ + c • ψ.comp (LinearMap.fst ℝ E ℝ), ?_, hc, hc'⟩
  change 1 + c * ψ 0 = 1
  rw [map_zero, mul_zero, add_zero]

end TopologyByExample.FixedPointIndex.Cancellation
