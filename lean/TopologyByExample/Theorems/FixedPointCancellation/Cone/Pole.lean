/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Cone.Compare
import TopologyByExample.Theorems.FixedPointCancellation.Perturb
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# A comparison that takes the centre of the ball to a pole

A translation with a conical cutoff takes each radial segment
to the chord joining the corresponding boundary point to the
pole. Shortening the translation yields homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex.Cancellation.Cone

variable {V X : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {a : V} {e : V → X} {f : X → X}

/-- The limiting translation, parametrised by its value at the centre. -/
def tip (a x : V) : V := x + max 0 (1 - ‖x‖) • a

theorem continuous_tip (a : V) : Continuous (tip a) := by
  unfold tip
  fun_prop

theorem approximable_tip [CompleteSpace V] (ha : ‖a‖ = 1) : Approximable (tip a) := by
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := exists_between (lt_min hε one_pos)
  obtain ⟨hδε, hδ'⟩ := lt_min_iff.mp hd
  let v := (1 - δ) • a
  have hv : ‖v‖ < 1 := by
    unfold v
    rw [norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr hδ'.le), ha, mul_one]
    exact sub_lt_self 1 hδ
  let r (x : V) := max 0 (1 - ‖x‖)
  obtain ⟨H, hh⟩ := perturb (fun x ↦ r x • v) (norm_nonneg _) hv fun x y ↦ by
    have h : |r x - r y| ≤ ‖x - y‖ := by
      unfold r
      rw [max_comm 0, max_comm 0]
      refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left, abs_sub_comm]
      exact abs_norm_sub_norm_le x y
    rw [← sub_smul, norm_smul, Real.norm_eq_abs, mul_comm]
    exact mul_le_mul_of_nonneg_left h (norm_nonneg _)
  refine ⟨H, fun x hx ↦ ?_, fun x _ ↦ ?_⟩
  · have h := le_of_not_gt (mt mem_ball_zero_iff.mpr hx)
    rw [hh, show r x = 0 from max_eq_left (sub_nonpos.mpr h), zero_smul, add_zero]
  · have hle : r x ≤ 1 := max_le zero_le_one (sub_le_self _ (norm_nonneg _))
    have hu : a - v = δ • a := by
      unfold v
      rw [sub_smul, one_smul, sub_sub_cancel]
    rw [hh, tip, dist_add_left, dist_eq_norm]
    change ‖r x • a - r x • v‖ < ε
    rw [← smul_sub, hu, norm_smul,
      Real.norm_of_nonneg (le_max_left _ _), norm_smul, Real.norm_of_nonneg hδ.le, ha, mul_one]
    exact (mul_le_of_le_one_left hδ.le hle).trans_lt hδε

private theorem unit_of_smul {x : V} {r : ℝ} (hx : ‖x‖ ≤ 1)
    (hr : r ∈ Icc (0 : ℝ) 1) (he : ‖r • x‖ = 1) : r = 1 := by
  rw [norm_smul, Real.norm_of_nonneg hr.1] at he
  exact hr.2.antisymm (he ▸ mul_le_of_le_one_right hr.1 hx)

private theorem tip_eq_zero {x : V} (ha : ‖a‖ = 1) (hx : ‖x‖ = 1)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (he : tip a (t • x) = 0) : x = -a := by
  rw [tip, norm_smul, Real.norm_of_nonneg ht.1, hx, mul_one,
    max_eq_right (sub_nonneg.mpr ht.2), add_eq_zero_iff_eq_neg] at he
  have hn := congrArg norm he
  rw [norm_smul, Real.norm_of_nonneg ht.1, hx, norm_neg, norm_smul,
    Real.norm_of_nonneg (sub_nonneg.mpr ht.2), ha, mul_one, mul_one] at hn
  rw [← hn, ← smul_neg] at he
  exact smul_right_injective V (by linarith : t ≠ 0) he

/-- The meridian condition tests only boundary returns once the
pole and its antipode satisfy their two escape conditions. -/
theorem separates_tip (ha : ‖a‖ = 1)
    (hi : ∀ x : V, ‖x‖ ≤ 1 → f (e x) ≠ e a)
    (ho : ∀ y : V, ‖y‖ ≤ 1 → f (e (-a)) ≠ e y)
    (hm : ∀ x y : V, ‖x‖ = 1 → ‖y‖ = 1 → f (e x) = e y →
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ s ∈ Ioc (0 : ℝ) 1, t • x + (1 - t) • a ≠ s • y) :
    Separates e f (tip a) := by
  intro x y hx hy h t ht s hs ht' hs' he
  have ht₀ : t ≠ 0 := by
    intro h₀
    rw [h₀, zero_smul, tip, norm_zero, sub_zero, max_eq_right zero_le_one,
      one_smul, zero_add] at he
    have h₁ := unit_of_smul hy hs (he ▸ ha)
    rw [h₁, one_smul] at he
    exact hi x hx (he.symm ▸ h)
  have hx' : ‖x‖ = 1 := (sub_eq_zero.mp ((mul_eq_zero.mp ht').resolve_right ht₀)).symm
  have hs₀ : s ≠ 0 := by
    intro h₀
    rw [h₀, zero_smul] at he
    exact ho y hy (tip_eq_zero ha hx' ht he ▸ h)
  have hy' : ‖y‖ = 1 := (sub_eq_zero.mp ((mul_eq_zero.mp hs').resolve_right hs₀)).symm
  rw [tip, norm_smul, Real.norm_of_nonneg ht.1, hx', mul_one,
    max_eq_right (sub_nonneg.mpr ht.2)] at he
  exact hm x y hx' hy' h t ht s ⟨lt_of_le_of_ne hs.1 (Ne.symm hs₀), hs.2⟩ he

assert_standard_axioms separates_tip

end TopologyByExample.FixedPointIndex.Cancellation.Cone
