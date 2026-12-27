/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Puncture
import Mathlib.Tactic.Linarith

/-!
# The punctured closed unit ball of c₀

The triangular homeomorphism from punctured c₀ onto c₀ preserves
membership in the open and closed unit balls. Thus it identifies
the punctured closed ball with the full closed ball and matches
their outer spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach.Puncture

open BanachCK

variable (e : {x : C₀(ℕ, ℝ) // x ≠ 0} ≃ₜ C₀(ℕ, ℝ))
  (he : ∀ x n, e x n = forward x.val n)

include he

/-- The triangular map preserves the closed ball in both directions. -/
theorem norm_le_one_iff (x : {x : C₀(ℕ, ℝ) // x ≠ 0}) :
    ‖e x‖ ≤ 1 ↔ ‖x.val‖ ≤ 1 := by
  rw [C0.norm_le zero_le_one, C0.norm_le zero_le_one]
  refine forall_congr' fun n ↦ ?_
  rw [he, forward, Real.norm_eq_abs, Real.norm_eq_abs]
  exact abs_shift_le_one_iff (offset_mem _ (mass_nonneg _ _)) _

/-- Strict membership of the open unit ball is also preserved.
Uniform control at the endpoints avoids any norm attainment argument. -/
theorem norm_lt_one_iff (x : {x : C₀(ℕ, ℝ) // x ≠ 0}) :
    ‖e x‖ < 1 ↔ ‖x.val‖ < 1 := by
  have h (n : ℕ) : |x.val n| ≤ ‖x.val‖ := C0.norm_apply_le x.val n
  constructor
  · intro hx
    have hx' := (norm_le_one_iff e he x).mp hx.le
    have hb : ‖x.val‖ ≤ (2 * ‖e x‖ + 1) / 3 := by
      refine (C0.norm_le (by positivity)).mpr fun n ↦ ?_
      have ht := le_abs_shift (offset_mem n (mass_nonneg x.val n)) ((h n).trans hx')
      have hy : |e x n| ≤ ‖e x‖ := C0.norm_apply_le (e x) n
      rw [he, forward] at hy
      rw [Real.norm_eq_abs]
      linarith
    linarith
  intro hx
  have hb : ‖e x‖ ≤ (1 + ‖x.val‖) / 2 := by
    refine (C0.norm_le (by positivity)).mpr fun n ↦ ?_
    rw [he, forward, Real.norm_eq_abs]
    exact (abs_shift_le (offset_mem n (mass_nonneg x.val n)) ((h n).trans hx.le)).trans
      (by linarith [h n])
  linarith

omit he

/-- Removing the centre of the closed ball leaves the pair consisting of
the closed ball and its outer sphere unchanged up to homeomorphism. -/
theorem exists_closedBall_homeomorph :
    ∃ e : ↥(closedBall (0 : C₀(ℕ, ℝ)) 1) ≃ₜ
      {x : {x : C₀(ℕ, ℝ) // x ≠ 0} // ‖x.val‖ ≤ 1},
      ∀ x, ‖(e x).val.val‖ = 1 ↔ ‖x.val‖ = 1 := by
  obtain ⟨f, hf⟩ := exists_homeomorph
  have h (x : C₀(ℕ, ℝ)) : x ∈ closedBall 0 1 ↔ ‖(f.symm x).val‖ ≤ 1 := by
    rw [← norm_le_one_iff f hf, f.apply_symm_apply, mem_closedBall, dist_zero_right]
  refine ⟨f.symm.subtype h, fun x ↦ ?_⟩
  have h' := norm_lt_one_iff f hf (f.symm x)
  rw [f.apply_symm_apply] at h'
  have hx : ‖x.val‖ ≤ 1 := by simpa only [mem_closedBall, dist_zero_right] using x.property
  exact ⟨fun h₁ ↦ hx.eq_or_lt.resolve_right (fun hl ↦ (h'.mp hl).ne h₁),
    fun h₂ ↦ ((h _).mp x.property).eq_or_lt.resolve_right (fun hl ↦ (h'.mpr hl).ne h₂)⟩

end TopologyByExample.Banach.Puncture
