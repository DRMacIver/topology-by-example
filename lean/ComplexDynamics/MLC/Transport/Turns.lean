/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Cusps
public import MLC.Delay
public import MLC.FiniteOrbit
public import MLC.LoopLength

@[expose] public section

/-! # Transport, Turns

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 16. The number of turns -/

lemma ceil_le' {t : ℝ} (ht : 0 ≤ t) : (⌈t⌉₊ : ℝ) ≤ t + 1 := (Nat.ceil_lt_add_one ht).le

/-- the constant `C_k` for small `k`, from `C₁₇`, `ρ₀` (Lemma 6.9(d)), the exponent `E` of (2.8) and `c₈` -/
noncomputable def Ck (C₁₇ ρ₀ E c₈ : ℝ) : ℝ :=
  C₁₇ + C₁₇ * (Real.log (64 / ρ₀) / Real.log 2 + E / 3) + 1 + 2 * E / (3 * c₈) + 2 / c₈

lemma Ck_nonneg {C₁₇ ρ₀ E c₈ : ℝ} (hC : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 0 ≤ E) (hc₈ : 0 < c₈) :
    0 ≤ Ck C₁₇ ρ₀ E c₈ := by
  have : 0 ≤ Real.log (64 / ρ₀) := Real.log_nonneg (by rw [le_div_iff₀ hρ₀]; linarith)
  have : 0 < Real.log 2 := Real.log_pos (by norm_num)
  unfold Ck; positivity

lemma ell_facts {x : ℝ} (hx0 : 0 < x) (hx1 : x ≤ 1) :
    0 ≤ Real.log (1 / x) ∧ Real.log (2 / (1 * x ^ 3)) = Real.log 2 + 3 * Real.log (1 / x) ∧ 0 < Real.log 2 ∧
      1 / 2 < Real.log 2 := by
  refine ⟨Real.log_nonneg (by rw [le_div_iff₀ hx0]; linarith), ?_, Real.log_pos (by norm_num),
    by have := Real.log_two_gt_d9; linarith⟩
  rw [one_mul, Real.log_div (by norm_num) (by positivity), Real.log_pow, one_div, Real.log_inv]; push_cast; ring

lemma Ck_ge {C₁₇ ρ₀ E c₈ : ℝ} (hC : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 0 ≤ E) (hc₈ : 0 < c₈) :
    C₁₇ ≤ Ck C₁₇ ρ₀ E c₈ ∧ C₁₇ * (Real.log (64 / ρ₀) / Real.log 2 + E / 3) + 1 ≤ Ck C₁₇ ρ₀ E c₈ ∧
      2 * E / (3 * c₈) ≤ Ck C₁₇ ρ₀ E c₈ ∧ 2 / c₈ ≤ Ck C₁₇ ρ₀ E c₈ := by
  have h1 : 0 ≤ Real.log (64 / ρ₀) := Real.log_nonneg (by rw [le_div_iff₀ hρ₀]; linarith)
  have h2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have h3 : 0 ≤ C₁₇ * (Real.log (64 / ρ₀) / Real.log 2 + E / 3) := by positivity
  have h4 : 0 ≤ 2 * E / (3 * c₈) := by positivity
  have h5 : 0 ≤ 2 / c₈ := by positivity
  unfold Ck
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

lemma sb_center {C₁₇ ρ₀ E c₈ k L x : ℝ} (hC₁₇ : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 1 ≤ E) (hc₈ : 0 < c₈)
    (hk : 2 ≤ k) (_hL : 0 ≤ L) (hx0 : 0 < x) (hx1 : x ≤ 1) :
    0 ≤ 2 * L ^ 2 + C₁₇ * √L + C₁₇ * k * Real.log (2 / (ρ₀ * x ^ E / 32)) ∧
    2 * L ^ 2 + C₁₇ * √L + C₁₇ * k * Real.log (2 / (ρ₀ * x ^ E / 32)) + 1 ≤
      2 * L ^ 2 + Ck C₁₇ ρ₀ E c₈ * √L + Ck C₁₇ ρ₀ E c₈ * k * Real.log (2 / (1 * x ^ 3)) := by
  obtain ⟨hlx0, hℓe, hl2, hl2'⟩ := ell_facts hx0 hx1
  obtain ⟨hK2, hK1, -, -⟩ := Ck_ge (E := E) hC₁₇ hρ₀ hρ₁ (by linarith) hc₈
  have h64 : 0 ≤ Real.log (64 / ρ₀) := Real.log_nonneg (by rw [le_div_iff₀ hρ₀]; linarith)
  have hc1 : Real.log (2 / (ρ₀ * x ^ E / 32)) = Real.log (64 / ρ₀) + E * Real.log (1 / x) := by
    have : 2 / (ρ₀ * x ^ E / 32) = 64 / ρ₀ * (1 / x) ^ E := by
      rw [Real.div_rpow zero_le_one hx0.le, Real.one_rpow]; field_simp; ring
    rw [this, Real.log_mul (by positivity) (by positivity), Real.log_rpow (by positivity)]
  rw [hc1, hℓe]
  set lx := Real.log (1 / x)
  set A := Real.log (64 / ρ₀) / Real.log 2 with hA
  set K := Ck C₁₇ ρ₀ E c₈
  have hA0 : 0 ≤ A := div_nonneg h64 hl2.le
  have hAe : Real.log (64 / ρ₀) = A * Real.log 2 := by rw [hA]; field_simp
  have hk0 : 0 < k := by linarith
  refine ⟨by positivity, ?_⟩
  have h1 : Real.log (64 / ρ₀) + E * lx ≤ (A + E / 3) * (Real.log 2 + 3 * lx) := by
    rw [hAe]; nlinarith
  have hkℓ : 1 ≤ k * (Real.log 2 + 3 * lx) := by nlinarith
  have e1 : C₁₇ * k * (Real.log (64 / ρ₀) + E * lx) ≤ C₁₇ * (A + E / 3) * (k * (Real.log 2 + 3 * lx)) := by
    have := mul_le_mul_of_nonneg_left h1 (mul_nonneg hC₁₇ hk0.le)
    linarith [show C₁₇ * k * ((A + E / 3) * (Real.log 2 + 3 * lx)) = C₁₇ * (A + E / 3) * (k * (Real.log 2 + 3 * lx)) by ring]
  have hkℓ0 : 0 ≤ k * (Real.log 2 + 3 * lx) := by positivity
  have e2 : C₁₇ * (A + E / 3) * (k * (Real.log 2 + 3 * lx)) + 1 ≤ K * (k * (Real.log 2 + 3 * lx)) := by
    have := mul_le_mul_of_nonneg_right hK1 hkℓ0
    nlinarith
  have e3 : C₁₇ * √L ≤ K * √L := mul_le_mul_of_nonneg_right hK2 (Real.sqrt_nonneg _)
  have e4 : K * (k * (Real.log 2 + 3 * lx)) = K * k * (Real.log 2 + 3 * lx) := by ring
  linarith

lemma sb_step {C₁₇ ρ₀ E c₈ k δ x : ℝ} (hC₁₇ : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 1 ≤ E) (hc₈ : 0 < c₈)
    (hk : 0 < k) (hδ : 0 < δ) (hx0 : 0 < x) (hx1 : x ≤ 1) (_hx : x = c₈ * δ ^ 2 / (8 * k)) :
    0 ≤ (E - 1) * Real.log (1 / x) / (c₈ * δ ^ 2 / (2 * k)) ∧
    (E - 1) * Real.log (1 / x) / (c₈ * δ ^ 2 / (2 * k)) ≤ Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * Real.log (2 / (1 * x ^ 3)) := by
  obtain ⟨hlx0, hℓe, hl2, -⟩ := ell_facts hx0 hx1
  obtain ⟨-, -, hK3, -⟩ := Ck_ge (E := E) hC₁₇ hρ₀ hρ₁ (by linarith) hc₈
  rw [hℓe]
  set lx := Real.log (1 / x)
  set K := Ck C₁₇ ρ₀ E c₈
  have hE1 : 0 ≤ E - 1 := by linarith
  refine ⟨by positivity, ?_⟩
  have e : (E - 1) * lx / (c₈ * δ ^ 2 / (2 * k)) = 2 / c₈ * ((E - 1) * lx) * (k * (1 / δ) ^ 2) := by field_simp
  rw [e]
  have h1 : (E - 1) * lx ≤ E * ((Real.log 2 + 3 * lx) / 3) := mul_le_mul (by linarith) (by linarith) hlx0 (by linarith)
  have h2 : 2 / c₈ * ((E - 1) * lx) ≤ 2 / c₈ * (E * ((Real.log 2 + 3 * lx) / 3)) :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  have h3 : 2 / c₈ * (E * ((Real.log 2 + 3 * lx) / 3)) ≤ K * (Real.log 2 + 3 * lx) := by
    have : 2 / c₈ * (E * ((Real.log 2 + 3 * lx) / 3)) = 2 * E / (3 * c₈) * (Real.log 2 + 3 * lx) := by field_simp
    rw [this]; exact mul_le_mul_of_nonneg_right hK3 (by positivity)
  have hkd : 0 ≤ k * (1 / δ) ^ 2 := by positivity
  calc 2 / c₈ * ((E - 1) * lx) * (k * (1 / δ) ^ 2) ≤ (K * (Real.log 2 + 3 * lx)) * (k * (1 / δ) ^ 2) :=
        mul_le_mul_of_nonneg_right (h2.trans h3) hkd
    _ = _ := by ring

lemma sb_last {C₁₇ ρ₀ E c₈ Cm k δ x ϵ : ℝ} (hC₁₇ : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 1 ≤ E) (hc₈ : 0 < c₈)
    (hk : 0 < k) (hδ : 0 < δ) (hx0 : 0 < x) (hx1 : x ≤ 1) (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hCm : 0 ≤ Cm) :
    0 ≤ Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * k)) ∧
    Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * k)) ≤
      Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * (Real.log (2 / (1 * x ^ 3)) + Cm * Real.log (2 / ϵ)) := by
  obtain ⟨hlx0, hℓe, hl2, -⟩ := ell_facts hx0 hx1
  obtain ⟨-, -, -, hK4⟩ := Ck_ge (E := E) hC₁₇ hρ₀ hρ₁ (by linarith) hc₈
  have hle : Real.log (1 / ϵ) ≤ Real.log (2 / ϵ) := Real.log_le_log (by positivity) (by gcongr; norm_num)
  have hle0 : 0 ≤ Real.log (1 / ϵ) := Real.log_nonneg (by rw [le_div_iff₀ hϵ]; linarith)
  have hℓ0 : 0 ≤ Real.log (2 / (1 * x ^ 3)) := by rw [hℓe]; positivity
  refine ⟨by positivity, ?_⟩
  have e : Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * k)) = 2 / c₈ * (Cm * Real.log (1 / ϵ)) * (k * (1 / δ) ^ 2) := by
    field_simp
  rw [e]
  have hkd : 0 ≤ k * (1 / δ) ^ 2 := by positivity
  have h0 : 0 ≤ Cm * Real.log (1 / ϵ) := by positivity
  have h1 : Cm * Real.log (1 / ϵ) ≤ Real.log (2 / (1 * x ^ 3)) + Cm * Real.log (2 / ϵ) := by
    have := mul_le_mul_of_nonneg_left hle hCm; linarith
  have h2 : 2 / c₈ * (Cm * Real.log (1 / ϵ)) ≤ Ck C₁₇ ρ₀ E c₈ * (Real.log (2 / (1 * x ^ 3)) + Cm * Real.log (2 / ϵ)) :=
    mul_le_mul hK4 h1 h0 ((by positivity : (0 : ℝ) ≤ 2 / c₈).trans hK4)
  calc 2 / c₈ * (Cm * Real.log (1 / ϵ)) * (k * (1 / δ) ^ 2) ≤
        (Ck C₁₇ ρ₀ E c₈ * (Real.log (2 / (1 * x ^ 3)) + Cm * Real.log (2 / ϵ))) * (k * (1 / δ) ^ 2) :=
        mul_le_mul_of_nonneg_right h2 hkd
    _ = _ := by ring

/-- the turns for small `k` (`capture_small`) against the form of `turn_count`, with `c₁₀ = 1` -/
lemma small_bound {C₁₇ ρ₀ E c₈ Cm k δ L ϵ : ℝ} (hC₁₇ : 0 ≤ C₁₇) (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hE : 1 ≤ E)
    (hc₈ : 0 < c₈) (hc₈1 : c₈ ≤ 1) (hk : 2 ≤ k) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hL : 0 ≤ L) (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1)
    (hCm : 0 ≤ Cm) (m : ℕ) :
    ((⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * k * Real.log (2 / (ρ₀ * (c₈ * δ ^ 2 / (8 * k)) ^ E / 32))⌉₊ +
        (m + 1) * ⌈(E - 1) * Real.log (1 / (c₈ * δ ^ 2 / (8 * k))) / (c₈ * δ ^ 2 / (2 * k))⌉₊ +
        ⌈Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * k))⌉₊ : ℕ) : ℝ) ≤
      (2 * L ^ 2 + Ck C₁₇ ρ₀ E c₈ * √L + Ck C₁₇ ρ₀ E c₈ * k * Real.log (2 / (1 * (c₈ * δ ^ 2 / (8 * k)) ^ 3))) +
        ((m + 1 : ℕ) : ℝ) * (1 + Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * Real.log (2 / (1 * (c₈ * δ ^ 2 / (8 * k)) ^ 3))) +
        (1 + Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * (Real.log (2 / (1 * (c₈ * δ ^ 2 / (8 * k)) ^ 3)) +
          Cm * Real.log (2 / ϵ))) := by
  have hk0 : 0 < k := by linarith
  have hx0 : 0 < c₈ * δ ^ 2 / (8 * k) := by positivity
  have hδ2 : δ ^ 2 ≤ 1 := by nlinarith
  have hx1 : c₈ * δ ^ 2 / (8 * k) ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
  obtain ⟨hc0, hcen⟩ := sb_center (c₈ := c₈) hC₁₇ hρ₀ hρ₁ hE hc₈ hk hL hx0 hx1
  obtain ⟨hms0, hms⟩ := sb_step hC₁₇ hρ₀ hρ₁ hE hc₈ hk0 hδ hx0 hx1 rfl
  obtain ⟨hml0, hml⟩ := sb_last (C₁₇ := C₁₇) (ρ₀ := ρ₀) (E := E) hC₁₇ hρ₀ hρ₁ hE hc₈ hk0 hδ hx0 hx1 hϵ hϵ1 hCm
  have h1 := (ceil_le' hc0).trans hcen
  have h2 := ceil_le' hms0
  have h3 := ceil_le' hml0
  replace h2 : (⌈(E - 1) * Real.log (1 / (c₈ * δ ^ 2 / (8 * k))) / (c₈ * δ ^ 2 / (2 * k))⌉₊ : ℝ) ≤ Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * Real.log (2 / (1 * (c₈ * δ ^ 2 / (8 * k)) ^ 3)) + 1 := by linarith
  replace h3 : (⌈Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * k))⌉₊ : ℝ) ≤ Ck C₁₇ ρ₀ E c₈ * k * (1 / δ) ^ 2 * (Real.log (2 / (1 * (c₈ * δ ^ 2 / (8 * k)) ^ 3)) +
    Cm * Real.log (2 / ϵ)) + 1 := by linarith
  have hm0 : (0 : ℝ) ≤ ((m + 1 : ℕ) : ℝ) := Nat.cast_nonneg _
  have h4 := mul_le_mul_of_nonneg_left h2 hm0
  push_cast at h4 ⊢
  linarith

/-- the turns for large `k` (`capture_large`) against the form of `turn_count`, with `C_c = 4/c₈` -/
lemma large_bound {C₁₇ c₈ δ L a₁' aL'' : ℝ} (hC₁₇ : 0 ≤ C₁₇) (hc₈ : 0 < c₈) (hδ : 0 < δ) (_hL : 0 ≤ L) (ha₁ : 1 ≤ a₁')
    (haL : 0 ≤ aL'') (m : ℕ) :
    ((⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * a₁'⌉₊ + (m + 1) * ⌈4 * a₁' / (c₈ * δ ^ 2)⌉₊ + ⌈4 * aL'' / (c₈ * δ ^ 2)⌉₊ : ℕ) : ℝ) ≤
      (2 * L ^ 2 + C₁₇ * √L + C₁₇ * a₁' + 1) + ((m + 1 : ℕ) : ℝ) * (1 + 4 / c₈ * (1 / δ) ^ 2 * a₁') +
        (1 + 4 / c₈ * (1 / δ) ^ 2 * aL'') := by
  have e1 : ∀ a : ℝ, 4 * a / (c₈ * δ ^ 2) = 4 / c₈ * (1 / δ) ^ 2 * a := fun a => by field_simp
  rw [e1, e1]
  have h1 := ceil_le' (show 0 ≤ 2 * L ^ 2 + C₁₇ * √L + C₁₇ * a₁' by positivity)
  have h2 := ceil_le' (show 0 ≤ 4 / c₈ * (1 / δ) ^ 2 * a₁' by positivity)
  have h3 := ceil_le' (show 0 ≤ 4 / c₈ * (1 / δ) ^ 2 * aL'' by positivity)
  push_cast
  have hm0 : (0 : ℝ) ≤ m + 1 := by positivity
  have h4 := mul_le_mul_of_nonneg_left h2 hm0
  linarith

end MLC.Transport
