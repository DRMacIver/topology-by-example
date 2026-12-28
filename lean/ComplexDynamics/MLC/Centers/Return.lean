/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Order
public import MLC.Centers.Landing

@[expose] public section

/-! # Centers, Return

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The return in the half-plane coordinate: Lemma 10.2(a) -/

/-- `b` as a function of `v = i(1-b)/(q(1+b))` -/
noncomputable def bt (q : ℝ) (v : ℂ) : ℂ := (1 + Complex.I * q * v) / (1 - Complex.I * q * v)

/-- `v = i(1-b)/(q(1+b))` -/
noncomputable def vt (q : ℝ) (b : ℂ) : ℂ := Complex.I * (1 - b) / (q * (1 + b))

/-- `g(v) = v - 1/v` -/
noncomputable def gg (v : ℂ) : ℂ := v - 1 / v

lemma vt_bt {q : ℝ} (hq : q ≠ 0) {v : ℂ} (h : 1 - Complex.I * q * v ≠ 0) : vt q (bt q v) = v := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  have e1 : 1 - bt q v = -(2 * Complex.I * q * v) / (1 - Complex.I * q * v) := by rw [bt]; field_simp; ring
  have e2 : 1 + bt q v = 2 / (1 - Complex.I * q * v) := by rw [bt]; field_simp; ring
  rw [vt, e1, e2]
  field_simp
  linear_combination (-v) * I_sq

lemma bt_vt {q : ℝ} (hq : q ≠ 0) {b : ℂ} (h : 1 + b ≠ 0) : bt q (vt q b) = b := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  have e : Complex.I * q * vt q b = -((1 - b) / (1 + b)) := by
    rw [vt]; field_simp; linear_combination (1 - b) * I_sq
  rw [bt, e]
  have e1 : 1 + -((1 - b) / (1 + b)) = 2 * b / (1 + b) := by field_simp; ring
  have e2 : 1 - -((1 - b) / (1 + b)) = 2 / (1 + b) := by field_simp; ring
  rw [e1, e2, div_div_div_cancel_right₀ h]; ring

lemma den_ne {q : ℝ} (hq : 0 ≤ q) {v : ℂ} (hv : 0 ≤ v.im) : 1 - Complex.I * q * v ≠ 0 := fun h => by
  have := congrArg re h
  simp at this
  nlinarith [mul_nonneg hq hv]

/-- the coordinate `chi` of the earlier sections -/
lemma chi_cay {q : ℝ} (hq : 0 ≤ q) {v : ℂ} (hv : 0 ≤ v.im) : chi q (cay v) = bt q v := by
  have h1 := add_I_ne hv
  have h2 := den_ne hq hv
  have h3 : (Complex.I + q * v) ≠ 0 := fun h => h2 (by linear_combination (-Complex.I) * h + (1 : ℂ) * I_sq)
  have e1 : 1 - cay v = 2 * Complex.I / (v + Complex.I) := by rw [cay]; field_simp; ring
  have e2 : 1 + cay v = 2 * v / (v + Complex.I) := by rw [cay]; field_simp; ring
  have e3 : (1 - cay v) - q * (1 + cay v) = 2 * (Complex.I - q * v) / (v + Complex.I) := by rw [e1, e2]; ring
  have e4 : (1 - cay v) + q * (1 + cay v) = 2 * (Complex.I + q * v) / (v + Complex.I) := by rw [e1, e2]; ring
  rw [chi, e3, e4, div_div_div_cancel_right₀ h1, mul_div_mul_left _ _ two_ne_zero, bt, div_eq_div_iff h3 h2]
  linear_combination (-2 * q * v) * I_sq

lemma normSq_bt {q : ℝ} {v : ℂ} (h : 1 - Complex.I * q * v ≠ 0) : ‖1 - Complex.I * q * v‖ ^ 2 * (1 - ‖bt q v‖ ^ 2) = 4 * q * v.im := by
  have h1 : ‖1 - Complex.I * q * v‖ ^ 2 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.2 h)
  rw [bt, norm_div, div_pow, mul_sub, mul_div_cancel₀ _ h1, mul_one, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
  simp; ring

lemma bt_lt {q : ℝ} (hq : 0 < q) {v : ℂ} (hv : 0 < v.im) : ‖bt q v‖ < 1 := by
  have h := den_ne hq.le hv.le
  have h1 := normSq_bt h
  have h2 : 0 < ‖1 - Complex.I * q * v‖ ^ 2 := by have := norm_pos_iff.2 h; positivity
  have h3 : 0 < 4 * q * v.im := by positivity
  have h4 : 0 < 1 - ‖bt q v‖ ^ 2 := by by_contra! h5; nlinarith
  nlinarith [norm_nonneg (bt q v)]

lemma bt_real {q : ℝ} (hq : 0 < q) {v : ℂ} (hv : v.im = 0) : ‖bt q v‖ = 1 := by
  have h := den_ne hq.le hv.ge
  have h1 := normSq_bt h
  have h2 : ‖1 - Complex.I * q * v‖ ^ 2 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.2 h)
  rw [hv, mul_zero] at h1
  have h4 := (mul_eq_zero.1 h1).resolve_left h2
  have h5 : ‖bt q v‖ ^ 2 = 1 := by linarith
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h5

lemma vt_im {q : ℝ} (hq : 0 < q) {b : ℂ} (h : 1 + b ≠ 0) : (vt q b).im = (1 - ‖b‖ ^ 2) / (q * ‖1 + b‖ ^ 2) := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have e : 1 - Complex.I * q * vt q b = 2 / (1 + b) := by rw [vt]; field_simp; linear_combination (-(1 - b)) * I_sq
  have h1 : 1 - Complex.I * q * vt q b ≠ 0 := by rw [e]; exact div_ne_zero two_ne_zero h
  have h2 := normSq_bt h1
  rw [bt_vt hq.ne' h, e, norm_div, Complex.norm_two] at h2
  have h3 : 0 < ‖1 + b‖ := norm_pos_iff.2 h
  rw [eq_div_iff (by positivity)]
  field_simp at h2
  linarith

lemma rs_sub (q : ℝ) : 1 - rs q = 2 * q ^ 2 / (1 + q ^ 2) := by rw [rs]; field_simp; ring

lemma fr1 {R S N D : ℂ} (hS : S ≠ 0) (hD : D ≠ 0) : 1 - R / S * (N / D) = (S * D - R * N) / (S * D) := by field_simp
lemma fr2 {R S N D : ℂ} (hS : S ≠ 0) (hD : D ≠ 0) : R / S - N / D = (R * D - N * S) / (S * D) := by field_simp

/-- the denominator of `Q_r` in the coordinate `v` -/
lemma Qr_den {q : ℝ} {v : ℂ} (h : 1 - Complex.I * q * v ≠ 0) :
    1 - rs q * bt q v = -(2 * Complex.I * q * (v + Complex.I * q)) / ((1 + q ^ 2) * (1 - Complex.I * q * v)) := by
  have h1 : (1 + (q : ℂ) ^ 2) ≠ 0 := by exact_mod_cast (show (1 + q ^ 2 : ℝ) ≠ 0 by positivity)
  rw [rs, bt]; push_cast
  rw [fr1 h1 h]; congr 1; linear_combination (2 * (q : ℂ) ^ 2) * I_sq

/-- "In the coordinate `v` the map `Q_r` becomes `(v - 1/v)/(1 + s²)`" -/
lemma Qr_bt {q : ℝ} (hq : 0 < q) {v : ℂ} (hv : v ≠ 0) (h : 1 - Complex.I * q * v ≠ 0) (h2 : v + Complex.I * q ≠ 0) :
    Qr (rs q) (bt q v) = bt q (gg v / (1 + q ^ 2)) := by
  have h1 : (1 + (q : ℂ) ^ 2) ≠ 0 := by exact_mod_cast (show (1 + q ^ 2 : ℝ) ≠ 0 by positivity)
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have e1 : (rs q : ℂ) - bt q v = -(2 * q * (q + Complex.I * v)) / ((1 + q ^ 2) * (1 - Complex.I * q * v)) := by
    rw [rs, bt]; push_cast
    rw [fr2 h1 h]; congr 1; ring
  have h3 : (2 * Complex.I * q * (v + Complex.I * q)) ≠ 0 := mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero I_ne_zero) hq') h2
  have e2 : ((rs q : ℂ) - bt q v) / (1 - rs q * bt q v) = (v - Complex.I * q) / (v + Complex.I * q) := by
    rw [e1, Qr_den h, div_div_div_cancel_right₀ (mul_ne_zero h1 h), neg_div_neg_eq, div_eq_div_iff h3 h2]
    linear_combination (2 * (q : ℂ) * (v + Complex.I * q) * q) * I_sq
  have e3 : (1 + q ^ 2) * v * (1 - Complex.I * q * (gg v / (1 + q ^ 2))) = (1 - Complex.I * q * v) * (v + Complex.I * q) := by
    rw [gg]; field_simp; linear_combination ((q : ℂ) ^ 2 * v) * I_sq
  have e4 : (1 + q ^ 2) * v * (1 + Complex.I * q * (gg v / (1 + q ^ 2))) = (1 + Complex.I * q * v) * (v - Complex.I * q) := by
    rw [gg]; field_simp; linear_combination ((q : ℂ) ^ 2 * v) * I_sq
  have h4 : (1 + q ^ 2) * v ≠ 0 := mul_ne_zero h1 hv
  rw [Qr, mul_div_assoc, e2, bt, bt, div_mul_div_comm, ← e3, ← e4, mul_div_mul_left _ _ h4]

/-- one return of `H⁻` in the disk coordinate -/
noncomputable def Rx (ξ : ℂ) (q : ℝ) (b : ℂ) : ℂ := ξ * Qr (rs q) b

lemma Qr_diff {r : ℝ} {b : ℂ} (h : 1 - r * b ≠ 0) : DifferentiableAt ℂ (Qr r) b := by
  unfold Qr
  exact (differentiableAt_id.mul (differentiableAt_id.const_sub (r : ℂ))).div ((differentiableAt_id.const_mul (r : ℂ)).const_sub 1) h

lemma bt_sub_one {q A : ℝ} (hq : 0 ≤ q) {v : ℂ} (hA : ‖v‖ ≤ A) (h : q * A ≤ 1 / 2) : 1 / 2 ≤ ‖1 - Complex.I * q * v‖ ∧ ‖bt q v - 1‖ ≤ 4 * A * q := by
  have h1 : ‖Complex.I * q * v‖ ≤ q * A := by
    rw [norm_mul, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg hq]; gcongr
  have h2 : 1 / 2 ≤ ‖1 - Complex.I * q * v‖ := by
    have := norm_sub_norm_le 1 (Complex.I * q * v); rw [norm_one] at this; linarith
  refine ⟨h2, ?_⟩
  have h3 : 1 - Complex.I * q * v ≠ 0 := norm_pos_iff.1 (by linarith)
  rw [show bt q v - 1 = 2 * (Complex.I * q * v) / (1 - Complex.I * q * v) by rw [bt]; field_simp; ring, norm_div, norm_mul, Complex.norm_two,
    div_le_iff₀ (by linarith)]
  have : 0 ≤ q * A := (norm_nonneg _).trans h1
  nlinarith

/-- "after the `k - 1` further rotations the error in `v` is `O_k(|s|)`": near the points `ξ^j`, `0 < j < k`, `Q_r` is close to the identity -/
lemma near_orbit {k : ℕ} (hk : 2 ≤ k) {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) {A : ℝ} (hA : 0 ≤ A) {q : ℝ} (h0 : 0 < q)
    (hq : q * (k * (6 * k + 4 + 4 * A)) ≤ 1) {v : ℂ} (hv : ‖v‖ ≤ A) : ∀ j : ℕ, 1 ≤ j → j ≤ k →
      ‖(Rx ξ q)^[j - 1] (ξ * bt q v) - ξ ^ j * bt q v‖ ≤ ((j - 1 : ℕ) : ℝ) * (6 * k * q ^ 2) ∧
      (j < k → 2 / k ≤ ‖1 - rs q * (Rx ξ q)^[j - 1] (ξ * bt q v)‖) := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hA' : q * A ≤ 1 / 8 := by nlinarith [mul_nonneg h0.le hA, mul_pos h0 (show (0 : ℝ) < k by linarith)]
  have hqk : q * k ≤ 1 / 10 := by nlinarith [mul_nonneg h0.le hA, mul_pos h0 (show (0 : ℝ) < k by linarith)]
  have hq1 : q ≤ 1 / 20 := by nlinarith
  have hb := (bt_sub_one h0.le hv (by linarith)).2
  have hbn : ‖bt q v‖ ≤ 3 / 2 := by have := norm_add_le (bt q v - 1) 1; rw [sub_add_cancel, norm_one] at this; linarith
  have hr : 1 - rs q ≤ 2 * q ^ 2 := by rw [rs_sub]; exact div_le_self (by positivity) (by nlinarith)
  have hr0 : 0 ≤ 1 - rs q := by rw [rs_sub]; positivity
  -- from the first estimate to the second
  have key : ∀ j : ℕ, 1 ≤ j → j < k → ∀ b : ℂ, ‖b - ξ ^ j * bt q v‖ ≤ ((j - 1 : ℕ) : ℝ) * (6 * k * q ^ 2) → ‖b‖ ≤ 2 ∧ 2 / k ≤ ‖1 - rs q * b‖ := by
    intro j hj hjk b h1
    have hjk' : ((j - 1 : ℕ) : ℝ) ≤ k := by exact_mod_cast (by omega : j - 1 ≤ k)
    have h2 : ((j - 1 : ℕ) : ℝ) * (6 * k * q ^ 2) ≤ k * (6 * k * q ^ 2) := by gcongr
    have h20 : k * (6 * k * q ^ 2) ≤ 6 / 100 := by nlinarith [mul_pos h0 (show (0 : ℝ) < k by linarith)]
    have hbj : ‖ξ ^ j * bt q v‖ = ‖bt q v‖ := by rw [norm_mul, norm_pow, hξ1, one_pow, one_mul]
    have h3 : ‖b‖ ≤ 2 := by have := norm_add_le (b - ξ ^ j * bt q v) (ξ ^ j * bt q v); rw [sub_add_cancel, hbj] at this; linarith
    refine ⟨h3, ?_⟩
    have h4 := root_dist hξ (by omega : 0 < j) hjk
    have h5 : 1 - ξ ^ j = (1 - rs q * b) + ((b - ξ ^ j * bt q v) + (ξ ^ j * (bt q v - 1) + -(((1 - rs q : ℝ) : ℂ) * b))) := by push_cast; ring
    have h6 : ‖1 - ξ ^ j‖ ≤ ‖1 - rs q * b‖ + (k * (6 * k * q ^ 2) + (4 * A * q + 2 * q ^ 2 * 2)) := by
      rw [h5]
      refine (norm_add_le _ _).trans (add_le_add_right ((norm_add_le _ _).trans (add_le_add (h1.trans h2) ((norm_add_le _ _).trans (add_le_add ?_ ?_)))) _)
      · rw [norm_mul, norm_pow, hξ1, one_pow, one_mul]; exact hb
      · rw [norm_neg, norm_mul, norm_real, Real.norm_of_nonneg hr0]; gcongr
    have h7 : k * (6 * k * q ^ 2) + (4 * A * q + 2 * q ^ 2 * 2) ≤ 2 / k := by
      rw [le_div_iff₀ (by linarith)]
      have e : (k * (6 * k * q ^ 2) + (4 * A * q + 2 * q ^ 2 * 2)) * k = q * k * (6 * k * (q * k) + 4 * A + 4 * q) := by ring
      rw [e]
      have h8 : 6 * k * (q * k) ≤ 6 * k := mul_le_of_le_one_right (by linarith) (by linarith)
      have h9 : 0 ≤ q * k := by positivity
      have : q * k * (6 * k * (q * k) + 4 * A + 4 * q) ≤ q * k * (6 * k + 4 + 4 * A) := mul_le_mul_of_nonneg_left (by linarith) h9
      nlinarith
    have : 4 / (k : ℝ) = 2 / k + 2 / k := by ring
    linarith
  intro j hj
  induction j, hj using Nat.le_induction with
  | base =>
    intro _
    have h1 : ‖(Rx ξ q)^[1 - 1] (ξ * bt q v) - ξ ^ 1 * bt q v‖ ≤ ((1 - 1 : ℕ) : ℝ) * (6 * k * q ^ 2) := by simp
    exact ⟨h1, fun h => (key 1 le_rfl h _ h1).2⟩
  | succ j hj ih =>
    intro hjk
    obtain ⟨h1, -⟩ := ih (by omega)
    obtain ⟨h2, h3⟩ := key j hj (by omega) _ h1
    set b := (Rx ξ q)^[j - 1] (ξ * bt q v) with hbd
    have e : (Rx ξ q)^[j + 1 - 1] (ξ * bt q v) = ξ * Qr (rs q) b := by
      rw [show j + 1 - 1 = (j - 1) + 1 by omega, Function.iterate_succ_apply', ← hbd]; rfl
    have hne : 1 - (rs q : ℂ) * b ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h3)
    have h4 : ‖Qr (rs q) b - b‖ ≤ 6 * k * q ^ 2 := by
      have h5 : ‖1 + b‖ ≤ 3 := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
      rw [Qr_sub hne, add_sub_cancel_left, norm_neg, norm_div, norm_mul, norm_mul, norm_real, Real.norm_of_nonneg hr0, div_le_iff₀ (norm_pos_iff.2 hne)]
      calc ‖b‖ * (1 - rs q) * ‖1 + b‖ ≤ 2 * (2 * q ^ 2) * 3 := by gcongr
        _ = 6 * k * q ^ 2 * (2 / k) := by field_simp; ring
        _ ≤ _ := by gcongr
    have h6 : ‖(Rx ξ q)^[j + 1 - 1] (ξ * bt q v) - ξ ^ (j + 1) * bt q v‖ ≤ ((j + 1 - 1 : ℕ) : ℝ) * (6 * k * q ^ 2) := by
      rw [e, show ξ * Qr (rs q) b - ξ ^ (j + 1) * bt q v = ξ * ((Qr (rs q) b - b) + (b - ξ ^ j * bt q v)) by ring, norm_mul, hξ1, one_mul]
      refine (norm_add_le _ _).trans ((add_le_add h4 h1).trans (le_of_eq ?_))
      rw [show j + 1 - 1 = (j - 1) + 1 by omega]; push_cast; ring
    exact ⟨h6, fun h => (key (j + 1) (by omega) h _ h6).2⟩

/-- the return `g_s` in the coordinate `v`; at `s = 0` it is `g(v) = v - 1/v` -/
noncomputable def Gs (ξ : ℂ) (k : ℕ) (s : ℝ) (v : ℂ) : ℂ := if s < 0 then vt (-s) ((Rx ξ (-s))^[k] (bt (-s) v)) else gg v / (1 + s ^ 2)

lemma Gs_zero (ξ : ℂ) (k : ℕ) : Gs ξ k 0 = gg := by funext v; simp [Gs]

lemma vt_sub {q : ℝ} (hq : q ≠ 0) {b b' : ℂ} (h : 1 + b ≠ 0) (h' : 1 + b' ≠ 0) :
    vt q b - vt q b' = 2 * Complex.I * (b' - b) / (q * ((1 + b) * (1 + b'))) := by
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  rw [vt, vt]; field_simp; ring

lemma sub_gg {q A : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {z : ℂ} (hz : ‖z‖ ≤ A) : ‖z / (1 + q ^ 2) - z‖ ≤ A * q := by
  have hq2 : ‖(1 + (q : ℂ) ^ 2)‖ = 1 + q ^ 2 := by
    rw [show (1 + (q : ℂ) ^ 2) = ((1 + q ^ 2 : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_of_nonneg (by positivity)]
  have h2 : (1 + (q : ℂ) ^ 2) ≠ 0 := norm_pos_iff.1 (by rw [hq2]; positivity)
  have e2 : z / (1 + q ^ 2) - z = -(z * (q ^ 2 / (1 + q ^ 2))) := by field_simp; ring
  rw [e2, norm_neg, norm_mul, norm_div, hq2, norm_pow, norm_real, Real.norm_of_nonneg h0.le]
  have h3 : q ^ 2 / (1 + q ^ 2) ≤ q := by rw [div_le_iff₀ (by positivity)]; nlinarith [pow_pos h0 3]
  exact mul_le_mul hz h3 (by positivity) ((norm_nonneg _).trans hz)

lemma vt_close {q E : ℝ} (h0 : 0 < q) {b b' : ℂ} (h1 : 1 / 2 ≤ ‖1 + b‖) (h2 : 1 ≤ ‖1 + b'‖) (h : ‖b - b'‖ ≤ E * q ^ 2) : ‖vt q b - vt q b'‖ ≤ 4 * E * q := by
  have n1 : 1 + b ≠ 0 := norm_pos_iff.1 (by linarith)
  have n2 : 1 + b' ≠ 0 := norm_pos_iff.1 (by linarith)
  have hE : 0 ≤ E * q ^ 2 := (norm_nonneg _).trans h
  rw [vt_sub h0.ne' n1 n2, norm_div, norm_mul, norm_mul, norm_mul, norm_mul, Complex.norm_two, norm_I, norm_real, Real.norm_of_nonneg h0.le, norm_sub_rev,
    div_le_iff₀ (mul_pos h0 (mul_pos (by linarith) (by linarith)))]
  have h9 : (1 / 2 : ℝ) ≤ ‖1 + b‖ * ‖1 + b'‖ := by nlinarith
  calc 2 * 1 * ‖b - b'‖ ≤ 2 * 1 * (E * q ^ 2) := by gcongr
    _ = 4 * (E * q ^ 2) * (1 / 2) := by ring
    _ ≤ 4 * (E * q ^ 2) * (‖1 + b‖ * ‖1 + b'‖) := by gcongr
    _ = _ := by ring

set_option maxHeartbeats 1000000 in
/-- everything about the return for `s < 0`, on the annulus `a ≤ |v| ≤ A` -/
lemma Gs_neg {k : ℕ} (hk : 2 ≤ k) {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) {a A : ℝ} (ha : 0 < a) (hA : a ≤ A) : ∃ q₀ > 0, q₀ < a ∧ q₀ < 1 ∧ ∃ C : ℝ, 0 ≤ C ∧
    ∀ q : ℝ, 0 < q → q < q₀ → ∀ v : ℂ, a ≤ ‖v‖ → ‖v‖ ≤ A →
      1 - Complex.I * q * v ≠ 0 ∧ (∀ j < k, 1 - rs q * (Rx ξ q)^[j] (bt q v) ≠ 0) ∧ 1 / 2 ≤ ‖1 + (Rx ξ q)^[k] (bt q v)‖ ∧
      ‖vt q ((Rx ξ q)^[k] (bt q v)) - gg v‖ ≤ C * q := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  set A' : ℝ := A + 1 / a with hA'
  have hA0 : 0 < A := ha.trans_le hA
  have hA'0 : 0 < A' := by positivity
  set M : ℝ := k * (6 * k + 4 + 4 * A') with hM
  have hM0 : 0 < M := by positivity
  refine ⟨min (1 / M) (min (a / 2) (1 / 2)), by positivity, ((min_le_right _ _).trans (min_le_left _ _)).trans_lt (by linarith),
    ((min_le_right _ _).trans (min_le_right _ _)).trans_lt (by norm_num), 24 * k ^ 2 + A', by positivity, fun q h0 hq v h1 h2 => ?_⟩
  have hqM : q * M ≤ 1 := by have := hq.le.trans (min_le_left _ _); rwa [le_div_iff₀ hM0] at this
  have hqa : q < a := by have := hq.le.trans ((min_le_right _ _).trans (min_le_left _ _)); linarith
  have hqA' : q * A' ≤ 1 / 8 := by nlinarith [mul_pos h0 hA'0, mul_pos h0 (show (0 : ℝ) < k by linarith)]
  have hqk : q * k ≤ 1 / 10 := by nlinarith [mul_pos h0 hA'0, mul_pos h0 (show (0 : ℝ) < k by linarith)]
  have hq20 : q ≤ 1 / 20 := by nlinarith
  have hv0 : v ≠ 0 := norm_pos_iff.1 (ha.trans_le h1)
  have hAA' : A ≤ A' := by have : 0 < 1 / a := by positivity
                           linarith
  have hd : 1 - Complex.I * q * v ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by norm_num) (bt_sub_one h0.le h2 (by nlinarith)).1)
  have hd2 : v + Complex.I * q ≠ 0 := fun h => by
    have : ‖v‖ = q := by rw [eq_neg_of_add_eq_zero_left h, norm_neg, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg h0.le]
    linarith
  set v₁ : ℂ := gg v / (1 + q ^ 2) with hv₁
  have hq2 : ‖(1 + (q : ℂ) ^ 2)‖ = 1 + q ^ 2 := by
    rw [show (1 + (q : ℂ) ^ 2) = ((1 + q ^ 2 : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_of_nonneg (by positivity)]
  have hq20' : (1 + (q : ℂ) ^ 2) ≠ 0 := norm_pos_iff.1 (by rw [hq2]; positivity)
  have hgg : ‖gg v‖ ≤ A' := by
    refine (norm_sub_le _ _).trans (add_le_add h2 ?_)
    rw [norm_div, norm_one]; exact one_div_le_one_div_of_le ha h1
  have hv₁A : ‖v₁‖ ≤ A' := by rw [hv₁, norm_div, hq2]; exact (div_le_self (norm_nonneg _) (by nlinarith)).trans hgg
  have hQ : Qr (rs q) (bt q v) = bt q v₁ := Qr_bt h0 hv0 hd hd2
  have hfirst : ∀ j : ℕ, (Rx ξ q)^[j + 1] (bt q v) = (Rx ξ q)^[j] (ξ * bt q v₁) := fun j => by rw [Function.iterate_succ_apply, Rx, hQ]
  have h3 := near_orbit hk hξ hA'0.le h0 hqM hv₁A
  have hb := bt_sub_one h0.le hv₁A (by linarith)
  have hden₁ : 1 - Complex.I * q * v₁ ≠ 0 := norm_pos_iff.1 (lt_of_lt_of_le (by norm_num) hb.1)
  obtain ⟨h4, -⟩ := h3 k (by omega) le_rfl
  rw [← hfirst, Nat.sub_add_cancel (by omega : 1 ≤ k), hξ.pow_eq_one, one_mul] at h4
  set b := (Rx ξ q)^[k] (bt q v) with hbd
  have hk1 : ((k - 1 : ℕ) : ℝ) ≤ k := by exact_mod_cast Nat.sub_le k 1
  have h5 : ‖b - bt q v₁‖ ≤ 6 * k ^ 2 * q ^ 2 := h4.trans (by
    calc _ ≤ (k : ℝ) * (6 * k * q ^ 2) := by gcongr
      _ = _ := by ring)
  have h50 : 6 * k ^ 2 * q ^ 2 ≤ 6 / 100 := by
    have h51 : (q * k) ^ 2 ≤ (1 / 10) ^ 2 := pow_le_pow_left₀ (by positivity) hqk 2
    linarith [show 6 * (k : ℝ) ^ 2 * q ^ 2 = 6 * (q * k) ^ 2 by ring]
  have h6 : 1 ≤ ‖1 + bt q v₁‖ := by
    have := norm_sub_norm_le (2 : ℂ) (-(bt q v₁ - 1)); rw [Complex.norm_two, norm_neg, show (2 : ℂ) - -(bt q v₁ - 1) = 1 + bt q v₁ by ring] at this
    linarith [hb.2]
  have h7 : 1 / 2 ≤ ‖1 + b‖ := by
    have := norm_sub_norm_le (1 + bt q v₁) (-(b - bt q v₁)); rw [norm_neg, show 1 + bt q v₁ - -(b - bt q v₁) = 1 + b by ring] at this
    linarith
  refine ⟨hd, fun j hj => ?_, h7, ?_⟩
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [Function.iterate_zero, id, Qr_den hd]
      have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
      exact div_ne_zero (neg_ne_zero.2 (mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero I_ne_zero) hq') hd2)) (mul_ne_zero hq20' hd)
    · have h8 := (h3 j hj0 hj.le).2 hj
      rw [← hfirst, Nat.sub_add_cancel hj0] at h8
      exact norm_pos_iff.1 (lt_of_lt_of_le (by positivity) h8)
  · have h8 := vt_close h0 h7 h6 h5
    rw [vt_bt h0.ne' hden₁] at h8
    have h9 : ‖v₁ - gg v‖ ≤ A' * q := sub_gg h0 (by linarith) hgg
    have := norm_add_le (vt q b - v₁) (v₁ - gg v)
    rw [sub_add_sub_cancel] at this
    linarith [show (24 * (k : ℝ) ^ 2 + A') * q = 4 * (6 * k ^ 2) * q + A' * q by ring]

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-- a family of maps near `v`, holomorphic, jointly continuous with the parameter `s` near `0` -/
def Nice (P : ℝ → ℂ → ℂ) (v : ℂ) : Prop := ∃ ρ > 0, ∃ δ > 0, ContinuousOn (fun q : ℝ × ℂ => P q.1 q.2) (Ioo (-δ) δ ×ˢ ball v ρ) ∧
  ∀ s ∈ Ioo (-δ) δ, DifferentiableOn ℂ (P s) (ball v ρ)

lemma Nice.comp {P Q : ℝ → ℂ → ℂ} {v : ℂ} (hQ : Nice Q (P 0 v)) (hP : Nice P v) : Nice (fun s => Q s ∘ P s) v := by
  obtain ⟨ρ, hρ, δ, hδ, h1, h2⟩ := hP
  obtain ⟨ρ', hρ', δ', hδ', h3, h4⟩ := hQ
  have h0 : ((0 : ℝ), v) ∈ Ioo (-δ) δ ×ˢ ball v ρ := ⟨⟨by linarith, hδ⟩, mem_ball_self hρ⟩
  have hop : IsOpen (Ioo (-δ) δ ×ˢ ball v ρ) := isOpen_Ioo.prod isOpen_ball
  have h5 := ((h1 _ h0).continuousAt (hop.mem_nhds h0)).preimage_mem_nhds (isOpen_ball.mem_nhds (mem_ball_self (x := P 0 v) hρ'))
  obtain ⟨r, hr, h6⟩ := Metric.mem_nhds_iff.1 h5
  have hmap : ∀ s w, |s| < r → w ∈ ball v r → P s w ∈ ball (P 0 v) ρ' := fun s w hs hw => h6 (show ((s, w) : ℝ × ℂ) ∈ ball ((0 : ℝ), v) r by
    rw [mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, sub_zero]; exact ⟨hs, hw⟩)
  set d := min r (min δ δ') with hd
  have hd0 : 0 < d := by positivity
  have hdr : d ≤ r := min_le_left _ _
  have hdδ : d ≤ δ := (min_le_right _ _).trans (min_le_left _ _)
  have hdδ' : d ≤ δ' := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨min r ρ, by positivity, d, hd0, ?_, fun s hs => ?_⟩
  · refine ContinuousOn.comp (g := fun q : ℝ × ℂ => Q q.1 q.2) (f := fun q : ℝ × ℂ => (q.1, P q.1 q.2)) h3
      (continuousOn_fst.prodMk (h1.mono (prod_mono (Ioo_subset_Ioo (by linarith) hdδ) (ball_subset_ball (min_le_right _ _))))) fun q hq => ?_
    have h7 := hq.1
    exact ⟨Ioo_subset_Ioo (by linarith) hdδ' h7, hmap _ _ (abs_lt.2 ⟨by linarith [h7.1], by linarith [h7.2]⟩) (ball_subset_ball (min_le_left _ _) hq.2)⟩
  · refine (h4 s (Ioo_subset_Ioo (by linarith) hdδ' hs)).comp ((h2 s (Ioo_subset_Ioo (by linarith) hdδ hs)).mono (ball_subset_ball (min_le_right _ _)))
      fun w hw => hmap _ _ (abs_lt.2 ⟨by linarith [hs.1], by linarith [hs.2]⟩) (ball_subset_ball (min_le_left _ _) hw)

section
variable {k : ℕ} {ξ : ℂ}

lemma continuous_bt {q₀ : ℝ} {K : Set ℂ} (h : ∀ q : ℝ, 0 < q → q < q₀ → ∀ v ∈ K, 1 - Complex.I * q * v ≠ 0) :
    ContinuousOn (fun p : ℝ × ℂ => bt p.1 p.2) (Ioo 0 q₀ ×ˢ K) := by
  unfold bt
  have h1 : Continuous fun p : ℝ × ℂ => 1 + Complex.I * (p.1 : ℂ) * p.2 := by fun_prop
  have h2 : Continuous fun p : ℝ × ℂ => 1 - Complex.I * (p.1 : ℂ) * p.2 := by fun_prop
  exact h1.continuousOn.div h2.continuousOn fun p hp => h p.1 hp.1.1 hp.1.2 p.2 hp.2

lemma cont_step {S : Set (ℝ × ℂ)} {b r : ℝ × ℂ → ℂ} (hb : ContinuousOn b S) (hr : ContinuousOn r S) (h : ∀ p ∈ S, 1 - r p * b p ≠ 0) (ξ : ℂ) :
    ContinuousOn (fun p => ξ * (b p * (r p - b p) / (1 - r p * b p))) S :=
  continuousOn_const.mul ((hb.mul (hr.sub hb)).div (continuousOn_const.sub (hr.mul hb)) h)

lemma cont_vt {S : Set (ℝ × ℂ)} {b : ℝ × ℂ → ℂ} (hb : ContinuousOn b S) (h0 : ∀ p ∈ S, p.1 ≠ 0) (h : ∀ p ∈ S, 1 + b p ≠ 0) :
    ContinuousOn (fun p => vt p.1 (b p)) S := by
  unfold vt
  exact (continuousOn_const.mul (continuousOn_const.sub hb)).div
    ((continuous_ofReal.comp continuous_fst).continuousOn.mul (continuousOn_const.add hb)) fun p hp => mul_ne_zero (by exact_mod_cast h0 p hp) (h p hp)

lemma diff_vt {q : ℝ} (hq : q ≠ 0) {b : ℂ → ℂ} {v : ℂ} (hb : DifferentiableAt ℂ b v) (h : 1 + b v ≠ 0) : DifferentiableAt ℂ (fun v => vt q (b v)) v := by
  unfold vt
  exact ((hb.const_sub 1).const_mul _).div ((hb.const_add 1).const_mul _) (mul_ne_zero (by exact_mod_cast hq) h)

lemma cont_Rx {q₀ : ℝ} {K : Set ℂ} (h : ∀ q : ℝ, 0 < q → q < q₀ → ∀ v ∈ K, 1 - Complex.I * q * v ≠ 0) (ξ : ℂ) :
    ∀ j : ℕ, (∀ q : ℝ, 0 < q → q < q₀ → ∀ v ∈ K, ∀ i < j, 1 - rs q * (Rx ξ q)^[i] (bt q v) ≠ 0) →
      ContinuousOn (fun p : ℝ × ℂ => (Rx ξ p.1)^[j] (bt p.1 p.2)) (Ioo 0 q₀ ×ˢ K) := by
  intro j
  induction j with
  | zero => intro _; exact continuous_bt h
  | succ j ih =>
    intro hj
    have h1 := ih fun q h0 h1 v hv i hi => hj q h0 h1 v hv i (by omega)
    have h2 : ContinuousOn (fun p : ℝ × ℂ => ((rs p.1 : ℝ) : ℂ)) (Ioo 0 q₀ ×ˢ K) :=
      (continuous_ofReal.comp (continuous_rs.comp continuous_fst)).continuousOn
    refine (cont_step h1 h2 (fun p hp => hj p.1 hp.1.1 hp.1.2 p.2 hp.2 j (by omega)) ξ).congr fun p _ => ?_
    simp only [Function.iterate_succ_apply']; rfl

lemma diff_Rx {q : ℝ} {v : ℂ} (h : 1 - Complex.I * q * v ≠ 0) (ξ : ℂ) : ∀ j : ℕ, (∀ i < j, 1 - rs q * (Rx ξ q)^[i] (bt q v) ≠ 0) →
    DifferentiableAt ℂ (fun v => (Rx ξ q)^[j] (bt q v)) v := by
  intro j
  induction j with
  | zero =>
    intro _
    change DifferentiableAt ℂ (fun v => bt q v) v
    unfold bt
    have h1 : DifferentiableAt ℂ (fun v : ℂ => 1 + Complex.I * (q : ℂ) * v) v := by fun_prop
    have h2 : DifferentiableAt ℂ (fun v : ℂ => 1 - Complex.I * (q : ℂ) * v) v := by fun_prop
    exact h1.div h2 h
  | succ j ih =>
    intro hj
    have h1 := ih fun i hi => hj i (by omega)
    have h2 := (DifferentiableAt.comp v (g := Qr (rs q)) (f := fun v => (Rx ξ q)^[j] (bt q v)) (Qr_diff (hj j (by omega))) h1).const_mul ξ
    refine h2.congr_of_eventuallyEq (Eventually.of_forall fun w => ?_)
    simp only [Function.iterate_succ_apply']; rfl

lemma gg_diff {v : ℂ} (h : v ≠ 0) : HasDerivAt gg (1 + 1 / v ^ 2) v := by
  have h1 := (hasDerivAt_id v).sub (hasDerivAt_inv h)
  have e : gg = fun v => id v - v⁻¹ := by funext w; rw [gg, id, one_div]
  rw [e]; convert h1 using 1; rw [one_div]; ring

lemma gg_joint {v : ℂ} (hv : v ≠ 0) : ContinuousAt (fun p : ℝ × ℂ => gg p.2) ((0 : ℝ), v) ∧ ∀ s : ℝ, ContinuousAt (fun p : ℝ × ℂ => gg p.2 / (1 + (p.1 : ℂ) ^ 2)) (s, v) := by
  have h2 : ContinuousAt gg v := (gg_diff hv).continuousAt
  have h3 : ∀ s : ℝ, ContinuousAt (fun p : ℝ × ℂ => gg p.2) (s, v) := fun s => ContinuousAt.comp (g := gg) (f := Prod.snd) h2 continuousAt_snd
  refine ⟨h3 0, fun s => (h3 s).div ?_ ?_⟩
  · have : Continuous fun p : ℝ × ℂ => 1 + (p.1 : ℂ) ^ 2 := by fun_prop
    exact this.continuousAt
  · exact_mod_cast (show (1 + s ^ 2 : ℝ) ≠ 0 by positivity)

/-- the case `s = 0` -/
lemma joint_zero {G : ℝ → ℂ → ℂ} {v : ℂ} {C' : ℝ} (hv : v ≠ 0) (h0 : G 0 v = gg v) (h : ∀ᶠ p : ℝ × ℂ in 𝓝 (0, v), ‖G p.1 p.2 - gg p.2‖ ≤ C' * |p.1|) :
    ContinuousAt (fun p : ℝ × ℂ => G p.1 p.2) (0, v) := by
  have h1 : Tendsto (fun p : ℝ × ℂ => G p.1 p.2 - gg p.2) (𝓝 (0, v)) (𝓝 0) := by
    refine squeeze_zero_norm' h ?_
    have h2 : Continuous fun p : ℝ × ℂ => C' * |p.1| := by fun_prop
    have := h2.tendsto (0, v); simpa using this
  have h2 := h1.add (gg_joint hv).1.tendsto
  rw [ContinuousAt, h0]
  simpa using h2

lemma Gs_neg_cont {q₀ : ℝ} {K : Set ℂ} (hK : IsOpen K)
    (H : ∀ q : ℝ, 0 < q → q < q₀ → ∀ v ∈ K, 1 - Complex.I * q * v ≠ 0 ∧ (∀ j < k, 1 - rs q * (Rx ξ q)^[j] (bt q v) ≠ 0) ∧ 1 + (Rx ξ q)^[k] (bt q v) ≠ 0)
    {s : ℝ} (h0 : s < 0) (hs : -q₀ < s) {v : ℂ} (hv : v ∈ K) : ContinuousAt (fun p : ℝ × ℂ => Gs ξ k p.1 p.2) (s, v) ∧ DifferentiableAt ℂ (Gs ξ k s) v := by
  constructor
  · have h1 := cont_Rx (q₀ := q₀) (K := K) (fun q h1 h2 w hw => (H q h1 h2 w hw).1) ξ k fun q h1 h2 w hw i hi => (H q h1 h2 w hw).2.1 i hi
    have h2 := cont_vt h1 (fun p hp => hp.1.1.ne') fun p hp => (H p.1 hp.1.1 hp.1.2 p.2 hp.2).2.2
    have h3 : ContinuousAt (fun p : ℝ × ℂ => vt (-p.1) ((Rx ξ (-p.1))^[k] (bt (-p.1) p.2))) (s, v) := by
      refine ContinuousAt.comp (g := fun p : ℝ × ℂ => vt p.1 ((Rx ξ p.1)^[k] (bt p.1 p.2))) (f := fun p : ℝ × ℂ => (-p.1, p.2)) ?_ (by fun_prop)
      exact h2.continuousAt ((isOpen_Ioo.prod hK).mem_nhds ⟨⟨by simpa using h0, by simp only; linarith⟩, hv⟩)
    refine h3.congr ?_
    have h4 : ∀ᶠ p : ℝ × ℂ in 𝓝 (s, v), p.1 < 0 := continuousAt_fst.eventually (gt_mem_nhds h0)
    filter_upwards [h4] with p hp
    rw [Gs, ite_eq_left hp]
  · have e : Gs ξ k s = fun v => vt (-s) ((Rx ξ (-s))^[k] (bt (-s) v)) := by funext v; rw [Gs, ite_eq_left h0]
    obtain ⟨h1, h2, h3⟩ := H (-s) (by linarith) (by linarith) v hv
    rw [e]; exact diff_vt (by linarith) (diff_Rx h1 ξ k h2) h3

/-- **[Jas26b, Lemma 10.2(a)]**: `g_s → g` as `s → 0`, locally uniformly on `ℂ \ {0}`; here with joint continuity in `(s, v)` -/
theorem lemma_10_2_a (hk : 2 ≤ k) (hξ : IsPrimitiveRoot ξ k) {v₀ : ℂ} (hv₀ : v₀ ≠ 0) : Nice (Gs ξ k) v₀ := by
  have hn := norm_pos_iff.2 hv₀
  obtain ⟨q₀, hq₀, -, hq1, C, hC, H⟩ := Gs_neg hk hξ (a := ‖v₀‖ / 2) (A := 2 * ‖v₀‖) (by positivity) (by linarith)
  have hball : ∀ w ∈ ball v₀ (‖v₀‖ / 2), ‖v₀‖ / 2 ≤ ‖w‖ ∧ ‖w‖ ≤ 2 * ‖v₀‖ := fun w hw => by
    rw [mem_ball_iff_norm] at hw
    have h1 := norm_sub_norm_le v₀ w; have h2 := norm_sub_norm_le w v₀
    rw [norm_sub_rev] at h1
    constructor <;> linarith
  have H' : ∀ q : ℝ, 0 < q → q < q₀ → ∀ v ∈ ball v₀ (‖v₀‖ / 2), 1 - Complex.I * q * v ≠ 0 ∧ (∀ j < k, 1 - rs q * (Rx ξ q)^[j] (bt q v) ≠ 0) ∧
      1 + (Rx ξ q)^[k] (bt q v) ≠ 0 := fun q h1 h2 w hw => by
    obtain ⟨h3, h4, h5, -⟩ := H q h1 h2 w (hball w hw).1 (hball w hw).2
    exact ⟨h3, h4, norm_pos_iff.1 (lt_of_lt_of_le (by norm_num) h5)⟩
  have hw0 : ∀ w ∈ ball v₀ (‖v₀‖ / 2), w ≠ 0 := fun w hw => norm_pos_iff.1 (by linarith [(hball w hw).1])
  have hs2 : ∀ s : ℝ, (1 + (s : ℂ) ^ 2) ≠ 0 := fun s => by exact_mod_cast (show (1 + s ^ 2 : ℝ) ≠ 0 by positivity)
  have hgg : ∀ w ∈ ball v₀ (‖v₀‖ / 2), ‖gg w‖ ≤ 2 * ‖v₀‖ + 1 / (‖v₀‖ / 2) := fun w hw => by
    refine (norm_sub_le _ _).trans (add_le_add (hball w hw).2 ?_)
    rw [norm_div, norm_one]; exact one_div_le_one_div_of_le (by positivity) (hball w hw).1
  set C' := max C (2 * ‖v₀‖ + 1 / (‖v₀‖ / 2)) with hC'
  have hest : ∀ s ∈ Ioo (-q₀) q₀, ∀ w ∈ ball v₀ (‖v₀‖ / 2), ‖Gs ξ k s w - gg w‖ ≤ C' * |s| := fun s hs w hw => by
    unfold Gs
    split_ifs with h
    · rw [abs_of_neg h]
      refine (H (-s) (by linarith) (by linarith [hs.1]) w (hball w hw).1 (hball w hw).2).2.2.2.trans ?_
      exact mul_le_mul_of_nonneg_right (le_max_left _ _) (by linarith)
    · rcases (not_lt.1 h).eq_or_lt with h0 | h0
      · subst h0; simp
      · rw [abs_of_pos h0]
        refine (sub_gg h0 (by linarith [hs.2]) (hgg w hw)).trans ?_
        exact mul_le_mul_of_nonneg_right (le_max_right _ _) h0.le
  refine ⟨‖v₀‖ / 2, by positivity, q₀, hq₀, ?_, fun s hs => ?_⟩
  · rintro ⟨s, v⟩ ⟨hs, hv⟩
    refine ContinuousAt.continuousWithinAt ?_
    have hmem : Ioo (-q₀) q₀ ×ˢ ball v₀ (‖v₀‖ / 2) ∈ 𝓝 (s, v) := (isOpen_Ioo.prod isOpen_ball).mem_nhds ⟨hs, hv⟩
    rcases lt_trichotomy s 0 with h0 | h0 | h0
    · exact (Gs_neg_cont isOpen_ball H' h0 hs.1 hv).1
    · subst h0
      refine joint_zero (C' := C') (hw0 v hv) (by rw [Gs_zero]) ?_
      filter_upwards [hmem] with p hp using hest p.1 hp.1 p.2 hp.2
    · have h3 := (gg_joint (hw0 v hv)).2 s
      refine h3.congr ?_
      have h4 : ∀ᶠ p : ℝ × ℂ in 𝓝 (s, v), 0 < p.1 := continuousAt_fst.eventually (lt_mem_nhds h0)
      filter_upwards [h4] with p hp
      rw [Gs, ite_eq_right (not_lt.2 hp.le)]
  · intro w hw
    refine DifferentiableAt.differentiableWithinAt ?_
    by_cases h0 : s < 0
    · exact (Gs_neg_cont isOpen_ball H' h0 hs.1 hw).2
    · have e : Gs ξ k s = fun v => gg v / (1 + s ^ 2) := by funext v; rw [Gs, ite_eq_right h0]
      rw [e]; exact (gg_diff (hw0 w hw)).differentiableAt.div_const _

lemma nice_iter (hk : 2 ≤ k) (hξ : IsPrimitiveRoot ξ k) {v : ℂ} : ∀ l : ℕ, (∀ i < l, gg^[i] v ≠ 0) → Nice (fun s => (Gs ξ k s)^[l]) v := by
  intro l
  induction l with
  | zero => intro _; exact ⟨1, one_pos, 1, one_pos, continuous_snd.continuousOn, fun s _ => differentiableOn_id⟩
  | succ l ih =>
    intro h
    have h1 := ih fun i hi => h i (by omega)
    have h2 : Nice (Gs ξ k) (gg^[l] v) := lemma_10_2_a hk hξ (h l (by omega))
    have e0 : (Gs ξ k 0)^[l] v = gg^[l] v := by rw [Gs_zero]
    rw [← e0] at h2
    have h3 : Nice (fun s => Gs ξ k s ∘ (Gs ξ k s)^[l]) v := Nice.comp (P := fun s => (Gs ξ k s)^[l]) (Q := Gs ξ k) h2 h1
    have e : (fun s => (Gs ξ k s)^[l + 1]) = fun s => Gs ξ k s ∘ (Gs ξ k s)^[l] := by funext s; exact Function.iterate_succ' _ _
    rw [e]; exact h3

/-- the return is real on the real line -/
lemma Gs_real (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : -1 < s) {v : ℂ} (hv : v.im = 0) : (Gs ξ k s v).im = 0 := by
  unfold Gs
  split_ifs with h
  · have h0 : 0 < -s := by linarith
    obtain ⟨hr0, hr1⟩ := rs_mem h0 (by linarith)
    have h1 : ∀ j : ℕ, ‖(Rx ξ (-s))^[j] (bt (-s) v)‖ = 1 := fun j => by
      induction j with
      | zero => exact bt_real h0 hv
      | succ j ih => rw [Function.iterate_succ_apply', Rx, norm_mul, hξ, one_mul]; exact norm_Qr_one hr1 hr0.le ih
    by_cases h2 : 1 + (Rx ξ (-s))^[k] (bt (-s) v) = 0
    · rw [vt, h2, mul_zero, div_zero, zero_im]
    · rw [vt_im h0 h2, h1, one_pow, sub_self, zero_div]
  · obtain ⟨x, rfl⟩ : ∃ x : ℝ, v = x := ⟨v.re, by apply Complex.ext <;> simp [hv]⟩
    rw [gg, show ((x : ℂ) - 1 / x) / (1 + s ^ 2) = (((x - 1 / x) / (1 + s ^ 2) : ℝ) : ℂ) by push_cast; ring, ofReal_im]

lemma Gs_iter_real (hξ : ‖ξ‖ = 1) {s : ℝ} (hs : -1 < s) {v : ℂ} (hv : v.im = 0) (l : ℕ) : ((Gs ξ k s)^[l] v).im = 0 := by
  induction l with
  | zero => exact hv
  | succ l ih => rw [Function.iterate_succ_apply']; exact Gs_real hξ hs ih

/-- "`g'(v) = 1 + 1/v²` on the real orbit of `v_*`": the multiplier is real and larger than `1` -/
lemma gg_mult {v : ℂ} (hv : v.im = 0) : ∀ l : ℕ, (∀ i < l, gg^[i] v ≠ 0) → (gg^[l] v).im = 0 ∧ ∃ M : ℝ, 1 ≤ M ∧ (0 < l → 1 < M) ∧ HasDerivAt gg^[l] (M : ℂ) v := by
  intro l
  induction l with
  | zero => intro _; exact ⟨hv, 1, le_rfl, by omega, by simpa using hasDerivAt_id v⟩
  | succ l ih =>
    intro h
    obtain ⟨h1, M, h2, -, h3⟩ := ih fun i hi => h i (by omega)
    obtain ⟨x, hx⟩ : ∃ x : ℝ, gg^[l] v = x := ⟨(gg^[l] v).re, by apply Complex.ext <;> simp [h1]⟩
    have hx0 : x ≠ 0 := fun h4 => h l (by omega) (by rw [hx, h4, ofReal_zero])
    have h4 := gg_diff (h l (by omega))
    have h5 := h4.comp v h3
    have hx2 : 0 < 1 / x ^ 2 := by positivity
    refine ⟨?_, (1 + 1 / x ^ 2) * M, by nlinarith, fun _ => by nlinarith, ?_⟩
    · rw [Function.iterate_succ_apply', hx, gg, show (x : ℂ) - 1 / x = ((x - 1 / x : ℝ) : ℂ) by push_cast; ring, ofReal_im]
    · rw [Function.iterate_succ']; convert h5 using 1; rw [hx]; push_cast; ring
end

end MLC.Centers
end
