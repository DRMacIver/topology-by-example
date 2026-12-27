/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Delay
public import MLC.LemmaA2.NormalFamilies
public import MLC.MultBound
public import MLC.RootCycle
public import MLC.Vertex

@[expose] public section

/-! # AreaMap, Blaschke

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 1. The Blaschke product of Lemma 5.1(a) -/

/-- The Blaschke product `B(b) = κ b (b - a) / (1 - ā b)` of Lemma 5.1(a) with `|κ| = 1`, `κ a = -μ`, `B(1) = 1`. These conditions give
`κ = (1 - μ) / (1 - μ̄)` and `a = -μ / κ`; the fraction is written without `κ` and `a`. See `Bl_eq`. -/
noncomputable def Bl (μ b : ℂ) : ℂ := b * ((1 - μ) * b + μ * (1 - conj μ)) / ((1 - conj μ) + conj μ * (1 - μ) * b)

lemma one_sub_ne {μ : ℂ} (h : ‖μ‖ < 1) : 1 - μ ≠ 0 := norm_pos_iff.1 (ne_one h)

lemma one_sub_conj_ne {μ : ℂ} (h : ‖μ‖ < 1) : 1 - conj μ ≠ 0 := one_sub_ne (by rwa [RCLike.norm_conj])

/-- **Lemma 5.1(a)**: the Blaschke product is unique. -/
lemma Bl_eq {κ a μ : ℂ} (hκ : ‖κ‖ = 1) (hμ : ‖μ‖ < 1) (ha : κ * a = -μ)
    (h1 : κ * 1 * (1 - a) / (1 - conj a * 1) = 1) (b : ℂ) : κ * b * (b - a) / (1 - conj a * b) = Bl μ b := by
  have hs := one_sub_conj_ne hμ
  have hκ0 : κ ≠ 0 := norm_pos_iff.1 (by rw [hκ]; exact one_pos)
  have hκc : κ * conj κ = 1 := by rw [mul_conj, normSq_eq_norm_sq, hκ]; simp
  have hac : conj a = -(κ * conj μ) := by
    have := congrArg conj ha
    simp only [map_mul, map_neg] at this
    linear_combination κ * this - conj a * hκc
  have hd : 1 - conj a * 1 ≠ 0 := fun h => by rw [h, div_zero] at h1; exact zero_ne_one h1
  have h2 : κ * (1 - conj μ) = 1 - μ := by
    rw [div_eq_one_iff_eq hd] at h1
    rw [hac] at h1; linear_combination h1 + ha
  have e1 : (1 - μ) * b + μ * (1 - conj μ) = (1 - conj μ) * (κ * (b - a)) := by
    linear_combination -b * h2 + (1 - conj μ) * ha
  have e2 : (1 - conj μ) + conj μ * (1 - μ) * b = (1 - conj μ) * (1 - conj a * b) := by
    rw [hac]; linear_combination -(conj μ * b) * h2
  rw [Bl, e1, e2, mul_left_comm b, mul_div_mul_left _ _ hs]
  congr 1; ring

lemma Bl_norm_id (μ b : ℂ) : ‖(1 - conj μ) + conj μ * (1 - μ) * b‖ ^ 2 - ‖(1 - μ) * b + μ * (1 - conj μ)‖ ^ 2 =
    ‖1 - μ‖ ^ 2 * (1 - ‖μ‖ ^ 2) * (1 - ‖b‖ ^ 2) := by
  simp only [Complex.sq_norm, normSq_apply]; simp; ring

lemma Bl_den_ne {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ ≤ 1) : (1 - conj μ) + conj μ * (1 - μ) * b ≠ 0 := fun h => by
  have h1 : 1 - conj μ = -(conj μ * (1 - μ) * b) := by linear_combination h
  have h2 := congrArg norm h1
  have h3 : ‖1 - conj μ‖ = ‖1 - μ‖ := by rw [← RCLike.norm_conj (1 - μ)]; simp
  rw [norm_neg, norm_mul, norm_mul, h3, RCLike.norm_conj] at h2
  have h4 := ne_one hμ
  have h5 : ‖μ‖ * ‖1 - μ‖ * ‖b‖ ≤ ‖μ‖ * ‖1 - μ‖ * 1 := by gcongr
  nlinarith

lemma Bl_zero (μ : ℂ) : Bl μ 0 = 0 := by simp [Bl]

lemma Bl_one {μ : ℂ} (hμ : ‖μ‖ < 1) : Bl μ 1 = 1 := by
  rw [Bl, div_eq_one_iff_eq (Bl_den_ne hμ (by simp))]; ring

lemma norm_Bl_eq {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ = 1) : ‖Bl μ b‖ = 1 := by
  have h := Bl_norm_id μ b
  rw [hb, one_pow, sub_self, mul_zero, sub_eq_zero] at h
  have h2 := (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 h
  rw [Bl, norm_div, norm_mul, hb, one_mul, ← h2, div_self (norm_ne_zero_iff.2 (Bl_den_ne hμ hb.le))]

/-- A uniform contraction on smaller disks. -/
lemma norm_Bl_le {μ b : ℂ} {r : ℝ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ ≤ r) (hr : r < 1) :
    ‖Bl μ b‖ ≤ √(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) * ‖b‖ := by
  have hb0 := norm_nonneg b
  have h := Bl_norm_id μ b
  have hD := norm_pos_iff.2 (Bl_den_ne hμ (hb.trans hr.le))
  have hs := ne_one hμ
  have hμ2 := one_sub_pos hμ
  have h3 : ‖1 - conj μ‖ = ‖1 - μ‖ := by rw [← RCLike.norm_conj (1 - μ)]; simp
  have hD2 : ‖(1 - conj μ) + conj μ * (1 - μ) * b‖ ≤ 2 * ‖1 - μ‖ := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul, h3, RCLike.norm_conj]
    have : ‖μ‖ * ‖1 - μ‖ * ‖b‖ ≤ 1 * ‖1 - μ‖ * 1 := by gcongr; exact hb.trans hr.le
    linarith
  set N := ‖(1 - μ) * b + μ * (1 - conj μ)‖
  set D := ‖(1 - conj μ) + conj μ * (1 - μ) * b‖
  set s := ‖1 - μ‖
  have h60 : 0 ≤ (1 - ‖μ‖ ^ 2) * (1 - ‖b‖ ^ 2) := mul_nonneg hμ2.le (by nlinarith)
  have h4 : N ^ 2 ≤ (1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) * D ^ 2 := by
    have h5 : D ^ 2 ≤ 4 * s ^ 2 := by nlinarith
    have h6 : 1 - r ^ 2 ≤ 1 - ‖b‖ ^ 2 := by gcongr
    have h7 : 0 ≤ 1 - r ^ 2 := by nlinarith
    have h8 : (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) * D ^ 2 ≤ (1 - ‖μ‖ ^ 2) * (1 - ‖b‖ ^ 2) * (4 * s ^ 2) := by gcongr
    linarith
  have h9 : N ≤ √(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) * D := by
    have h10 := Real.sqrt_le_sqrt h4
    rwa [Real.sqrt_sq (norm_nonneg _), Real.sqrt_mul' _ (sq_nonneg _), Real.sqrt_sq hD.le] at h10
  rw [Bl, norm_div, norm_mul, div_le_iff₀ hD]
  calc _ ≤ ‖b‖ * (√(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) * D) := by gcongr
    _ = _ := by ring

lemma sqrt_lt_one {μ : ℂ} {r : ℝ} (hμ : ‖μ‖ < 1) (h0 : 0 ≤ r) (hr : r < 1) :
    √(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) < 1 := by
  rw [Real.sqrt_lt' one_pos]
  have h1 := one_sub_pos hμ
  have h2 : 0 < 1 - r ^ 2 := by nlinarith
  have := mul_pos h1 h2
  linarith

lemma norm_Bl_le' {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ < 1) : ‖Bl μ b‖ ≤ ‖b‖ :=
  (norm_Bl_le hμ le_rfl hb).trans (mul_le_of_le_one_left (norm_nonneg _) (sqrt_lt_one hμ (norm_nonneg _) hb).le)

lemma Bl_mem {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : b ∈ ball (0 : ℂ) 1) : Bl μ b ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff] at hb ⊢; exact (norm_Bl_le' hμ hb).trans_lt hb

lemma Bl_fix {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ < 1) (h : Bl μ b = b) : b = 0 := by
  by_contra h0
  have h1 := norm_Bl_le hμ le_rfl hb
  rw [h] at h1
  have := sqrt_lt_one hμ (norm_nonneg _) hb
  nlinarith [norm_pos_iff.2 h0]

lemma norm_Bl_iter {μ b : ℂ} {r : ℝ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ ≤ r) (hr : r < 1) (j : ℕ) :
    ‖(Bl μ)^[j] b‖ ≤ √(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4) ^ j * ‖b‖ := by
  have hq := (sqrt_lt_one hμ ((norm_nonneg b).trans hb) hr).le
  have hq0 := Real.sqrt_nonneg (1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4)
  set q := √(1 - (1 - ‖μ‖ ^ 2) * (1 - r ^ 2) / 4)
  induction j with
  | zero => simp
  | succ j ih =>
    rw [iterate_succ_apply']
    have h1 : ‖(Bl μ)^[j] b‖ ≤ r := ih.trans ((mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hq0 hq)).trans hb)
    calc _ ≤ q * ‖(Bl μ)^[j] b‖ := norm_Bl_le hμ h1 hr
      _ ≤ q * (q ^ j * ‖b‖) := by gcongr
      _ = _ := by ring

lemma Bl_iter_mem {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : b ∈ ball (0 : ℂ) 1) (j : ℕ) : (Bl μ)^[j] b ∈ ball (0 : ℂ) 1 := by
  induction j with
  | zero => exact hb
  | succ j ih => rw [iterate_succ_apply']; exact Bl_mem hμ ih

lemma Bl_iter_tendsto {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ < 1) : Tendsto (fun j => (Bl μ)^[j] b) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  refine squeeze_zero (fun j => norm_nonneg _) (norm_Bl_iter hμ le_rfl hb) ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (Real.sqrt_nonneg _) (sqrt_lt_one hμ (norm_nonneg _) hb)).mul_const ‖b‖

lemma hasDerivAt_Bl {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ ≤ 1) : HasDerivAt (Bl μ)
    ((conj μ * (1 - μ) ^ 2 * b ^ 2 + 2 * ((1 - μ) * (1 - conj μ)) * b + μ * (1 - conj μ) ^ 2) /
      ((1 - conj μ) + conj μ * (1 - μ) * b) ^ 2) b := by
  have h1 := ((hasDerivAt_id' b).fun_mul (((hasDerivAt_id' b).const_mul (1 - μ)).add_const (μ * (1 - conj μ)))).fun_div
    (((hasDerivAt_id' b).const_mul (conj μ * (1 - μ))).const_add (1 - conj μ)) (Bl_den_ne hμ hb)
  refine h1.congr_deriv ?_
  congr 1; ring

lemma hasDerivAt_Bl_zero {μ : ℂ} (hμ : ‖μ‖ < 1) : HasDerivAt (Bl μ) μ 0 := by
  refine (hasDerivAt_Bl hμ (by simp)).congr_deriv ?_
  have := one_sub_conj_ne hμ
  simp only [mul_zero, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add]
  field_simp

/-- the multiplier (5.1) -/
noncomputable def bet (μ : ℂ) : ℝ := 1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2)

/-- (5.1) -/
lemma hasDerivAt_Bl_one {μ : ℂ} (hμ : ‖μ‖ < 1) : HasDerivAt (Bl μ) (bet μ) 1 := by
  refine (hasDerivAt_Bl hμ (by simp)).congr_deriv ?_
  have hn : ∀ z : ℂ, ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := fun z => by rw [mul_conj, normSq_eq_norm_sq]
  have hpos : (1 : ℂ) - μ * conj μ ≠ 0 := by
    rw [← hn, ← ofReal_one, ← ofReal_sub]; exact ofReal_ne_zero.2 (one_sub_pos hμ).ne'
  have e : ((bet μ : ℝ) : ℂ) = 1 + (1 - μ) * (1 - conj μ) / (1 - μ * conj μ) := by
    rw [bet, ofReal_add, ofReal_one, ofReal_div, ofReal_sub, ofReal_one, hn, hn]; simp
  have hd : (1 - conj μ) + conj μ * (1 - μ) * 1 ≠ 0 := Bl_den_ne hμ (by simp)
  have hd' : (1 - conj μ) + conj μ * (1 - μ) * 1 = 1 - μ * conj μ := by ring
  rw [e, hd', div_eq_iff (pow_ne_zero 2 hpos)]
  have e2 : (1 + (1 - μ) * (1 - conj μ) / (1 - μ * conj μ)) * (1 - μ * conj μ) ^ 2 =
      (1 - μ * conj μ) ^ 2 + (1 - μ) * (1 - conj μ) * (1 - μ * conj μ) := by
    generalize 1 - μ * conj μ = Y at hpos ⊢
    field_simp
  rw [e2]; ring

lemma continuousAt_Bl {μ b : ℂ} (hμ : ‖μ‖ < 1) (hb : ‖b‖ ≤ 1) : ContinuousAt (fun p : ℂ × ℂ => Bl p.1 p.2) (μ, b) := by
  have h1 : Continuous fun p : ℂ × ℂ => p.2 * ((1 - p.1) * p.2 + p.1 * (1 - conj p.1)) := by fun_prop
  have h2 : Continuous fun p : ℂ × ℂ => (1 - conj p.1) + conj p.1 * (1 - p.1) * p.2 := by fun_prop
  exact h1.continuousAt.div h2.continuousAt (Bl_den_ne hμ hb)

/-- The critical points of `B`. -/
def Crit (μ p : ℂ) : Prop := conj μ * (1 - μ) ^ 2 * p ^ 2 + 2 * ((1 - μ) * (1 - conj μ)) * p + μ * (1 - conj μ) ^ 2 = 0

lemma Crit.unique {μ p q : ℂ} (hμ : ‖μ‖ < 1) (hp : ‖p‖ < 1) (hq : ‖q‖ < 1) (h1 : Crit μ p) (h2 : Crit μ q) : p = q := by
  have hs := one_sub_ne hμ
  have hs' := one_sub_conj_ne hμ
  unfold Crit at h1 h2
  have h3 : (1 - μ) * ((p - q) * (conj μ * (1 - μ) * (p + q) + 2 * (1 - conj μ))) = 0 := by linear_combination h1 - h2
  have h4 := (mul_eq_zero.1 h3).resolve_left hs
  rcases mul_eq_zero.1 h4 with h | h
  · exact sub_eq_zero.1 h
  · exfalso
    have h5 : 2 * (1 - conj μ) = -(conj μ * (1 - μ) * (p + q)) := by linear_combination h
    have h6 := congrArg norm h5
    have h7 : ‖1 - conj μ‖ = ‖1 - μ‖ := by rw [← RCLike.norm_conj (1 - μ)]; simp
    rw [norm_neg, norm_mul, norm_mul, norm_mul, h7, RCLike.norm_conj, Complex.norm_ofNat] at h6
    have h8 : ‖p + q‖ ≤ 2 := (norm_add_le _ _).trans (by linarith)
    have h9 := ne_one hμ
    have : ‖μ‖ * ‖1 - μ‖ * ‖p + q‖ ≤ ‖μ‖ * ‖1 - μ‖ * 2 := by gcongr
    nlinarith

lemma Crit.norm_le {μ p : ℂ} (hμ : ‖μ‖ < 1) (hp : ‖p‖ < 1) (h : Crit μ p) : ‖p‖ ≤ ‖μ‖ := by
  have h7 : ‖1 - conj μ‖ = ‖1 - μ‖ := by rw [← RCLike.norm_conj (1 - μ)]; simp
  have h1 : 2 * ((1 - μ) * (1 - conj μ)) * p = -(conj μ * (1 - μ) ^ 2 * p ^ 2 + μ * (1 - conj μ) ^ 2) := by
    unfold Crit at h; linear_combination h
  have h2 := congrArg norm h1
  have h3 := norm_add_le (conj μ * (1 - μ) ^ 2 * p ^ 2) (μ * (1 - conj μ) ^ 2)
  rw [norm_neg] at h2
  rw [← h2] at h3
  simp only [norm_mul, norm_pow, h7, RCLike.norm_conj, Complex.norm_ofNat] at h3
  have h9 := ne_one hμ
  have h10 : 2 * ‖p‖ ≤ ‖μ‖ * (1 + ‖p‖ ^ 2) := by
    have : ‖1 - μ‖ ^ 2 * (2 * ‖p‖) ≤ ‖1 - μ‖ ^ 2 * (‖μ‖ * (1 + ‖p‖ ^ 2)) := by linarith
    exact le_of_mul_le_mul_left this (by positivity)
  by_contra hc
  push Not at hc
  nlinarith [norm_nonneg μ, norm_nonneg p]

end MLC.AMap
