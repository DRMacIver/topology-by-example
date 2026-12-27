/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Logarithm

@[expose] public section

/-! # Visits, Real Orbit

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## The real orbit, proof of Lemma 16.2 -/

/-- `B_ρ(y) = y(ρ - y)/(1 - ρy)`, the return in the coordinate `y = -b_0` -/
noncomputable def Bl (ρ y : ℂ) : ℂ := y * (ρ - y) / (1 - ρ * y)
/-- the same on the reals -/
noncomputable def Br (ρ y : ℝ) : ℝ := y * (ρ - y) / (1 - ρ * y)
/-- `y_* = ρ/(1 + √(1-ρ²))`, the critical point of `B_ρ` -/
noncomputable def ystar (ρ : ℝ) : ℝ := ρ / (1 + √(1 - ρ ^ 2))
/-- `Q(y) = 4y/(1+y)²` -/
noncomputable def Qf (y : ℝ) : ℝ := 4 * y / (1 + y) ^ 2

lemma Bl_ofReal (ρ y : ℝ) : Bl ρ y = Br ρ y := by simp [Bl, Br]

lemma one_sub_Qf {y : ℝ} (hy : 0 ≤ y) : 1 - Qf y = ((1 - y) / (1 + y)) ^ 2 := by
  unfold Qf; have : 1 + y ≠ 0 := by positivity
  field_simp; ring

/-- One step of the orbit in the coordinate `Q`, exactly. -/
lemma Qf_step {ρ y : ℝ} (hρ : ρ < 1) (hy : 0 ≤ y) (hy1 : y < 1) :
    Qf (Br ρ y) = ρ * Qf y - (1 - ρ) ^ 2 / 4 * (Qf y ^ 2 / (1 - Qf y)) := by
  have h1 : 1 - ρ * y ≠ 0 := by nlinarith
  have h2 : 1 + y ≠ 0 := by positivity
  have h3 : 1 - y ≠ 0 := by linarith
  have h4 : 1 + Br ρ y = (1 - y) * (1 + y) / (1 - ρ * y) := by
    unfold Br; rw [eq_div_iff h1, add_mul, div_mul_cancel₀ _ h1]; ring
  rw [one_sub_Qf hy, Qf, h4]
  unfold Br Qf
  field_simp; ring

lemma ystar_spec {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) : 0 < ystar ρ ∧ ystar ρ < ρ ∧
    1 - Qf (ystar ρ) = (1 - ρ) / (1 + ρ) := by
  have h0 : 0 < 1 - ρ ^ 2 := by nlinarith
  have hw : 0 < √(1 - ρ ^ 2) := Real.sqrt_pos.2 h0
  have hw2 : √(1 - ρ ^ 2) ^ 2 = 1 - ρ ^ 2 := Real.sq_sqrt h0.le
  set w := √(1 - ρ ^ 2) with hwd
  have h1 : 0 < ystar ρ := by unfold ystar; positivity
  refine ⟨h1, ?_, ?_⟩
  · unfold ystar; rw [← hwd, div_lt_iff₀ (by positivity)]; nlinarith
  · rw [one_sub_Qf h1.le]
    unfold ystar; rw [← hwd]
    have h2 : 1 + w ≠ 0 := by positivity
    have h3 : 1 + w + ρ ≠ 0 := by positivity
    have h5 : (1 - ρ / (1 + w)) / (1 + ρ / (1 + w)) = (1 + w - ρ) / (1 + w + ρ) := by field_simp
    rw [h5, div_pow, div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (2 * ρ) * hw2

/-- the coordinate of the visit `u_m` -/
noncomputable def orb (ρ : ℝ) (m : ℕ) : ℝ := (Br ρ)^[m] (ystar ρ)

lemma orb_mem {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) (m : ℕ) : 0 ≤ orb ρ m ∧ orb ρ m ≤ ystar ρ := by
  obtain ⟨h1, h2, -⟩ := ystar_spec hρ hρ0
  induction m with
  | zero => exact ⟨h1.le, le_rfl⟩
  | succ m ih =>
    obtain ⟨h3, h4⟩ := ih
    rw [orb, Function.iterate_succ_apply', ← orb]
    have h5 : 0 < 1 - ρ * orb ρ m := by nlinarith
    refine ⟨div_nonneg (mul_nonneg h3 (by linarith)) h5.le, le_trans ?_ h4⟩
    rw [Br, div_le_iff₀ h5]
    nlinarith [mul_nonneg h3 (by nlinarith : 0 ≤ (1 - ρ * orb ρ m) - (ρ - orb ρ m))]

lemma orb_lt {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) (m : ℕ) : orb ρ m < 1 := by
  linarith [(orb_mem hρ hρ0 m).2, (ystar_spec hρ hρ0).2.1]

lemma Qf_nonneg {y : ℝ} (hy : 0 ≤ y) : 0 ≤ Qf y := by unfold Qf; positivity

lemma Qf_lt {y : ℝ} (hy : 0 ≤ y) (hy1 : y < 1) : Qf y < 1 := by
  have h1 := one_sub_Qf hy
  have : 0 < ((1 - y) / (1 + y)) ^ 2 := by have : 0 < 1 - y := by linarith
                                           positivity
  linarith

lemma Qorb_succ {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) (m : ℕ) : Qf (orb ρ (m + 1)) =
    ρ * Qf (orb ρ m) - (1 - ρ) ^ 2 / 4 * (Qf (orb ρ m) ^ 2 / (1 - Qf (orb ρ m))) := by
  rw [orb, Function.iterate_succ_apply', ← orb]
  exact Qf_step hρ (orb_mem hρ hρ0 m).1 (orb_lt hρ hρ0 m)

lemma Qorb_le {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) (m : ℕ) : Qf (orb ρ m) ≤ ρ ^ m := by
  induction m with
  | zero => simpa using (Qf_lt (orb_mem hρ hρ0 0).1 (orb_lt hρ hρ0 0)).le
  | succ m ih =>
    have h1 := Qf_lt (orb_mem hρ hρ0 m).1 (orb_lt hρ hρ0 m)
    have h2 : 0 ≤ (1 - ρ) ^ 2 / 4 * (Qf (orb ρ m) ^ 2 / (1 - Qf (orb ρ m))) := by
      have : 0 < 1 - Qf (orb ρ m) := by linarith
      positivity
    rw [Qorb_succ hρ hρ0, pow_succ ρ m]
    nlinarith

/-- The first part of the proof of Lemma 16.2: `Q(B^m(y_*)) = ρ^m + o(1)`, with a rate. -/
lemma Qorb_ge {ρ K : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) (m : ℕ) (hm : (1 - ρ) * m ≤ K) :
    ρ ^ m - Qf (orb ρ m) ≤ 2 * (1 - ρ) + (1 - ρ) * (1 + K) * √m := by
  have hlam : 0 < 1 - ρ := by linarith
  have hstep : ∀ m : ℕ, ρ ^ (m + 1) - Qf (orb ρ (m + 1)) ≤ (ρ ^ m - Qf (orb ρ m))
      + (1 - ρ) ^ 2 / 4 * (1 / (1 - Qf (orb ρ m))) := by
    intro m
    have h1 := Qf_lt (orb_mem hρ hρ0 m).1 (orb_lt hρ hρ0 m)
    have h2 := Qf_nonneg (orb_mem hρ hρ0 m).1
    have h3 := Qorb_le hρ hρ0 m
    have h4 : 0 < 1 - Qf (orb ρ m) := by linarith
    have h5 : Qf (orb ρ m) ^ 2 / (1 - Qf (orb ρ m)) ≤ 1 / (1 - Qf (orb ρ m)) := by
      gcongr; nlinarith
    rw [Qorb_succ hρ hρ0, pow_succ ρ m]
    have h6 := mul_le_mul_of_nonneg_left h5 (by positivity : 0 ≤ (1 - ρ) ^ 2 / 4)
    nlinarith
  have h00 : ρ ^ 0 - Qf (orb ρ 0) ≤ (1 - ρ) := by
    have := (ystar_spec hρ hρ0).2.2
    rw [pow_zero]; change 1 - Qf (ystar ρ) ≤ _
    rw [this, div_le_iff₀ (by positivity)]; nlinarith
  have hK : 0 ≤ K := le_trans (by positivity) hm
  induction m with
  | zero => simp only [Nat.cast_zero, Real.sqrt_zero, mul_zero, add_zero]; linarith
  | succ m ih =>
    have h1 := hstep m
    push_cast at hm ⊢
    rcases Nat.eq_zero_or_pos m with rfl | hm0
    · have h2 : (1 - ρ) ^ 2 / 4 * (1 / (1 - Qf (orb ρ 0))) ≤ 1 - ρ := by
        have h3 : 1 - Qf (orb ρ 0) = (1 - ρ) / (1 + ρ) := (ystar_spec hρ hρ0).2.2
        rw [h3, one_div_div]
        have : (1 - ρ) ^ 2 / 4 * ((1 + ρ) / (1 - ρ)) = (1 - ρ) * ((1 + ρ) / 4) := by field_simp
        rw [this]; nlinarith
      refine h1.trans ((add_le_add h00 h2).trans ?_)
      rw [← two_mul]; exact le_add_of_nonneg_right (by positivity)
    · have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm0
      have h2 := ih (by nlinarith)
      -- `1 - ρ^m ≥ mλ/(1+mλ)`
      have h3 : ρ ^ m ≤ 1 / (1 + m * (1 - ρ)) := by
        have h5 := one_add_mul_le_pow (a := 1 - ρ) (by linarith) m
        have h6 : ρ ^ m * (1 + (1 - ρ)) ^ m ≤ 1 := by
          rw [← mul_pow]; exact pow_le_one₀ (by nlinarith) (by nlinarith [sq_nonneg (1 - ρ)])
        rw [le_div_iff₀ (by positivity)]
        exact (mul_le_mul_of_nonneg_left h5 (by positivity)).trans h6
      have h4 : m * (1 - ρ) / (1 + m * (1 - ρ)) ≤ 1 - Qf (orb ρ m) := by
        have h5 := Qorb_le hρ hρ0 m
        have h6 : m * (1 - ρ) / (1 + m * (1 - ρ)) = 1 - 1 / (1 + m * (1 - ρ)) := by field_simp; ring
        rw [h6]; linarith
      have h5 : 1 / (1 - Qf (orb ρ m)) ≤ (1 + m * (1 - ρ)) / (m * (1 - ρ)) := by
        rw [← one_div_div (m * (1 - ρ))]; exact one_div_le_one_div_of_le (by positivity) h4
      have h6 : (1 - ρ) ^ 2 / 4 * (1 / (1 - Qf (orb ρ m))) ≤ (1 - ρ) * (1 + K) * (1 / (4 * m)) := by
        calc _ ≤ (1 - ρ) ^ 2 / 4 * ((1 + m * (1 - ρ)) / (m * (1 - ρ))) := by gcongr
          _ = (1 - ρ) * (1 + m * (1 - ρ)) * (1 / (4 * m)) := by field_simp
          _ ≤ _ := by gcongr; nlinarith
      have h7 : 1 / (4 * (m : ℝ)) ≤ √((m : ℝ) + 1) - √m := by
        have a1 : √((m : ℝ) + 1) ≤ m + 1 := by
          rw [Real.sqrt_le_left (by positivity)]; nlinarith
        have a2 : √(m : ℝ) ≤ m := by rw [Real.sqrt_le_left (by positivity)]; nlinarith
        have a3 := Real.sq_sqrt (by positivity : (0 : ℝ) ≤ m + 1)
        have a4 := Real.sq_sqrt (by positivity : (0 : ℝ) ≤ (m : ℝ))
        have a5 : 0 < √((m : ℝ) + 1) := by positivity
        have a6 : 0 ≤ √(m : ℝ) := by positivity
        have a7 : √((m : ℝ) + 1) - √m = 1 / (√((m : ℝ) + 1) + √m) := by
          rw [eq_div_iff (by positivity)]; nlinarith
        rw [a7]; exact one_div_le_one_div_of_le (by positivity) (by linarith)
      have h8 := mul_le_mul_of_nonneg_left h7 (by positivity : 0 ≤ (1 - ρ) * (1 + K))
      nlinarith

/-- the inverse of `Q` on `[0,1)` -/
noncomputable def Yf (q : ℝ) : ℝ := (1 - √(1 - q)) / (1 + √(1 - q))

lemma Yf_cont : Continuous Yf := by
  unfold Yf
  have h : Continuous fun q : ℝ => √(1 - q) := by fun_prop
  exact (continuous_const.sub h).div (continuous_const.add h) (fun q => by positivity)

lemma Yf_Qf {y : ℝ} (hy : 0 ≤ y) (hy1 : y < 1) : Yf (Qf y) = y := by
  have h1 : √(1 - Qf y) = (1 - y) / (1 + y) := by
    rw [one_sub_Qf hy, Real.sqrt_sq (div_nonneg (by linarith) (by linarith))]
  have : 1 + y ≠ 0 := by positivity
  rw [Yf, h1]; field_simp; ring

lemma Yf_mem {q : ℝ} (hq : 0 ≤ q) (hq1 : q < 1) : 0 ≤ Yf q ∧ Yf q < 1 := by
  have h1 : 0 < √(1 - q) := Real.sqrt_pos.2 (by linarith)
  have h2 : √(1 - q) ≤ 1 := Real.sqrt_le_one.2 (by linarith)
  refine ⟨div_nonneg (by linarith) (by linarith), ?_⟩
  rw [Yf, div_lt_one (by positivity)]; linarith

lemma Qf_Yf {q : ℝ} (hq1 : q ≤ 1) : Qf (Yf q) = q := by
  have h1 : √(1 - q) ^ 2 = 1 - q := Real.sq_sqrt (by linarith)
  have h2 : 0 ≤ √(1 - q) := Real.sqrt_nonneg _
  set w := √(1 - q)
  have h3 : 1 + Yf q = 2 / (1 + w) := by change 1 + (1 - w) / (1 + w) = _; field_simp; ring
  rw [Qf, h3]; change 4 * ((1 - w) / (1 + w)) / _ = _
  field_simp; linarith

end MLC.Visits
