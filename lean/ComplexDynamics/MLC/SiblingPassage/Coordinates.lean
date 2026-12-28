/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Chains
public import MLC.FirstStep
public import MLC.Koebe
public import MLC.Passage
public import MLC.SiblingAngles
public import Mathlib.Analysis.Complex.CoveringMap
public import Mathlib.Topology.Homotopy.Lifting

@[expose] public section

/-! # SiblingPassage, Coordinates

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part A -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP

/-! ## The Böttcher coordinate -/

/-- The coordinate `2^{-d} + 2πiϑ`, in the logarithm of the Böttcher coordinate, of the point of depth `d` on the
external ray of angle `ϑ`. -/
noncomputable def dp (ϑ d : ℝ) : ℂ := (((2 : ℝ) ^ (-d) : ℝ) : ℂ) + 2 * π * I * ϑ

/-- **PROVED where used** (`Sib19.bot_sib`; Böttcher; [Milnor, Dynamics in one complex variable, §9 and §18], [Douady-Hubbard]). `B` is the inverse
of the logarithm of the Böttcher coordinate of `f_c` at infinity, on the half-plane `Re ζ > G_c(0)`, and `G` is the
Green function. The point of depth `d` on the external ray of angle `ϑ` is `B (dp ϑ d)`; it is defined if
`G_c(0) < 2^{-d}`. -/
structure Bot (c : ℂ) (B : ℂ → ℂ) (G : ℂ → ℝ) : Prop where
  diff : DifferentiableOn ℂ B {ζ | G 0 < ζ.re}
  sq : ∀ ζ : ℂ, G 0 < ζ.re → f c (B ζ) = B (2 * ζ)
  per : ∀ ζ : ℂ, G 0 < ζ.re → B (ζ + 2 * π * I) = B ζ
  inj : ∀ ζ ζ' : ℂ, G 0 < ζ.re → G 0 < ζ'.re → B ζ = B ζ' → ∃ m : ℤ, ζ' = ζ + m * (2 * π * I)
  green : ∀ ζ : ℂ, G 0 < ζ.re → G (B ζ) = ζ.re
  G_f : ∀ z, G (f c z) = 2 * G z
  G_nonneg : ∀ z, 0 ≤ G z

/-- `Bot` holds for `c = 0`, with `B = exp` and `G = log⁺|z|`. -/
example : Bot 0 exp (fun z => Real.log (max 1 ‖z‖)) := by
  have h0 : Real.log (max 1 ‖(0 : ℂ)‖) = 0 := by simp
  refine ⟨Complex.differentiable_exp.differentiableOn, fun ζ _ => ?_, fun ζ _ => Complex.exp_periodic ζ,
    fun ζ ζ' _ _ h => ?_, fun ζ h => ?_, fun z => ?_, fun z => Real.log_nonneg (le_max_left _ _)⟩
  · rw [f, add_zero, ← Complex.exp_natCast_mul]; norm_num
  · obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.1 h.symm
    exact ⟨m, hm⟩
  · rw [h0] at h
    rw [Complex.norm_exp, max_eq_right (Real.one_le_exp h.le), Real.log_exp]
  · have h1 : ‖f 0 z‖ = ‖z‖ ^ 2 := by rw [f, add_zero, norm_pow]
    rw [h1]
    rcases le_total 1 ‖z‖ with h | h
    · rw [max_eq_right h, max_eq_right (one_le_pow₀ h), Real.log_pow]; norm_num
    · rw [max_eq_left h, max_eq_left (pow_le_one₀ (norm_nonneg _) h)]; simp

lemma dp_re (ϑ d : ℝ) : (dp ϑ d).re = (2 : ℝ) ^ (-d) := by simp [dp]

lemma dp_mul (ϑ d : ℝ) (N : ℕ) : (2 : ℂ) ^ N * dp ϑ d = dp (2 ^ N * ϑ) (d - N) := by
  have h : (2 : ℝ) ^ (-(d - N)) = 2 ^ N * 2 ^ (-d) := by
    rw [show -(d - N) = (N : ℝ) + -d by ring, Real.rpow_add two_pos, Real.rpow_natCast]
  rw [dp, dp, h]; push_cast; ring

lemma dp_add_int (ϑ d : ℝ) (m : ℤ) : dp (ϑ + m) d = dp ϑ d + m * (2 * π * I) := by
  rw [dp, dp]; push_cast; ring

lemma dp_cont (ϑ : ℝ) : Continuous (dp ϑ) := by
  unfold dp
  have : Continuous fun d : ℝ => (2 : ℝ) ^ (-d) :=
    continuous_const.rpow continuous_neg fun _ => Or.inl two_ne_zero
  fun_prop

namespace Bot
variable {c : ℂ} {B : ℂ → ℂ} {G : ℂ → ℝ} (T : Bot c B G)
include T

lemma dom_mul {ζ : ℂ} (h : G 0 < ζ.re) (N : ℕ) : G 0 < ((2 : ℂ) ^ N * ζ).re := by
  have h1 : ((2 : ℂ) ^ N * ζ).re = 2 ^ N * ζ.re := by
    rw [show ((2 : ℂ) ^ N) = (((2 : ℝ) ^ N : ℝ) : ℂ) by push_cast; ring, Complex.re_ofReal_mul]
  have h2 := T.G_nonneg 0
  have h3 : (1 : ℝ) ≤ 2 ^ N := one_le_pow₀ (by norm_num)
  rw [h1]; nlinarith

lemma iter {ζ : ℂ} (h : G 0 < ζ.re) (N : ℕ) : (f c)^[N] (B ζ) = B ((2 : ℂ) ^ N * ζ) := by
  induction N with
  | zero => simp
  | succ N ih => rw [Function.iterate_succ_apply', ih, T.sq _ (T.dom_mul h N)]; congr 1; ring

lemma per_nat {ζ : ℂ} (h : G 0 < ζ.re) (m : ℕ) : B (ζ + m * (2 * π * I)) = B ζ := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [← ih, ← T.per (ζ + m * (2 * π * I)) (by simpa using h)]; congr 1; push_cast; ring

lemma per_int {ζ : ℂ} (h : G 0 < ζ.re) (m : ℤ) : B (ζ + m * (2 * π * I)) = B ζ := by
  obtain ⟨m, rfl | rfl⟩ := m.eq_nat_or_neg
  · simpa using T.per_nat h m
  · have := T.per_nat (ζ := ζ + ((-(m : ℤ) : ℤ) : ℂ) * (2 * π * I)) (by simpa using h) m
    rw [← this]; congr 1; push_cast; ring

/-- `f_c` is even and the Böttcher coordinate is odd. -/
lemma odd {ζ : ℂ} (h : G 0 < ζ.re) : B (ζ + π * I) = -B ζ := by
  have h' : G 0 < (ζ + π * I).re := by simpa using h
  have h1 := T.sq _ h'
  rw [show 2 * (ζ + π * I) = 2 * ζ + 2 * π * I by ring,
    T.per _ (by simpa using T.dom_mul h 1), ← T.sq _ h, f, f] at h1
  have h2 : (B (ζ + π * I) - B ζ) * (B (ζ + π * I) + B ζ) = 0 := by linear_combination h1
  rcases mul_eq_zero.1 h2 with h3 | h3
  · obtain ⟨m, hm⟩ := T.inj _ _ h h' (sub_eq_zero.1 h3).symm
    have h4 : ((2 * m - 1 : ℤ) : ℂ) * (π * I) = 0 := by push_cast; linear_combination -hm
    have h5 : (π * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
    have h6 : (2 * m - 1 : ℤ) = 0 := by exact_mod_cast (mul_eq_zero.1 h4).resolve_right h5
    omega
  · exact eq_neg_of_add_eq_zero_left h3

lemma G_iter (z : ℂ) (N : ℕ) : G ((f c)^[N] z) = 2 ^ N * G z := by
  induction N with
  | zero => simp
  | succ N ih => rw [Function.iterate_succ_apply', T.G_f, ih]; ring

/-- **Koebe's theorems for the inverse Böttcher coordinate.** A disk of radius half the height about the coordinate `ω`
of a point omits every point `P` of at most half the height, so `B` moves points near `ω` by a small multiple of the
distance to `P`. -/
lemma koebe_pt {ω ζ P : ℂ} (hω : 0 < ω.re) (hω2 : ω.re ≤ 2) (hG : G 0 ≤ ω.re / 2) (hP : G P ≤ ω.re / 2)
    (hζ : ‖ζ - ω‖ ≤ ω.re / 4) : ‖B ζ - B ω‖ ≤ 32 * ‖B ω - P‖ * (‖ζ - ω‖ / ω.re) := by
  set R := ω.re / 2 with hR
  have hR0 : 0 < R := by positivity
  have hdom : ∀ z ∈ ball ω R, R < z.re := fun z hz => by
    have h1 := (Complex.abs_re_le_norm (z - ω)).trans_lt (mem_ball_iff_norm.1 hz)
    rw [Complex.sub_re] at h1
    linarith [(abs_lt.1 h1).1]
  have hd : DifferentiableOn ℂ B (ball ω R) := T.diff.mono fun z hz => hG.trans_lt (hdom z hz)
  have hi : InjOn B (ball ω R) := by
    intro z hz z' hz' h
    obtain ⟨m, hm⟩ := T.inj _ _ (hG.trans_lt (hdom z hz)) (hG.trans_lt (hdom z' hz')) h
    have h1 : ‖z' - z‖ < 2 := by
      have := dist_triangle_right z' z ω
      rw [dist_eq_norm] at this
      have h2 := mem_ball.1 hz; have h3 := mem_ball.1 hz'
      linarith
    have h2 : z' - z = m * (2 * π * I) := by rw [hm]; ring
    rw [h2, norm_mul, Passage.norm_tpi, Complex.norm_intCast] at h1
    have h3 : |(m : ℝ)| < 1 := by
      by_contra h4; push Not at h4; nlinarith [Real.pi_gt_three]
    have h4 : m = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h3)
    rw [hm, h4]; simp
  have hq := koebe.quarter hR0 hd hi
  have h1 : R * ‖deriv B ω‖ / 4 ≤ ‖B ω - P‖ := by
    by_contra h2
    push Not at h2
    obtain ⟨z, hz, hz'⟩ := hq (show P ∈ ball (B ω) (R * ‖deriv B ω‖ / 4) by
      rwa [mem_ball, dist_comm, dist_eq_norm])
    have := T.green z (hG.trans_lt (hdom z hz))
    rw [hz'] at this
    linarith [hdom z hz]
  set x : ℂ := (ζ - ω) / R with hx
  have hRne : (R : ℂ) ≠ 0 := by exact_mod_cast hR0.ne'
  have hxn : ‖x‖ = ‖ζ - ω‖ / R := by rw [hx, norm_div, Complex.norm_real, Real.norm_of_nonneg hR0.le]
  have hx2 : ‖x‖ ≤ 1 / 2 := by rw [hxn, div_le_iff₀ hR0]; linarith
  have h2 := (koebe _ (Chart.scale_diff hR0 hd) (Chart.scale_inj hR0 hi) x (by linarith)).1
  rw [Chart.scale_deriv hR0 hd (mem_ball_self one_pos)] at h2
  have e1 : ω + R * x = ζ := by rw [hx]; field_simp; ring
  simp only [mul_zero, add_zero, e1, norm_mul, Complex.norm_real, Real.norm_of_nonneg hR0.le] at h2
  have h3 : (1 : ℝ) / 4 ≤ (1 - ‖x‖) ^ 2 := by nlinarith
  have h4 : R * ‖deriv B ω‖ * ‖x‖ / (1 - ‖x‖) ^ 2 ≤ 4 * (R * ‖deriv B ω‖ * ‖x‖) := by
    rw [div_le_iff₀ (by linarith)]
    have : 0 ≤ R * ‖deriv B ω‖ * ‖x‖ := by positivity
    nlinarith
  have h5 : 4 * (R * ‖deriv B ω‖ * ‖x‖) ≤ 16 * ‖B ω - P‖ * ‖x‖ := by
    have := norm_nonneg x; nlinarith
  have h6 : ‖x‖ = 2 * (‖ζ - ω‖ / ω.re) := by rw [hxn, hR]; field_simp
  calc _ ≤ _ := h2
    _ ≤ _ := h4
    _ ≤ _ := h5
    _ = _ := by rw [h6]; ring

end Bot

end MLC.SibP
