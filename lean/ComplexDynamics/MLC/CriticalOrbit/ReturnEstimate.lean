/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.ReturnBranches

@[expose] public section

/-! # CriticalOrbit, Return Estimate

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (Uniformization Moduli orb spacing)

namespace Big
variable {T : ℝ} {c : ℂ} {p : ℕ} {b : ℕ → ℂ}

/-- The algebra behind (c) for `1 ≤ i < p`. -/
lemma model_algebra {μ β ωp ω v e₁ e₂ e₃ V w ret : ℂ} (h1 : 2 * β * ωp = μ) (hω : ω ≠ 0)
    (hV : V = 2 * β * (ωp * v + e₂) + (ωp * v + e₂) ^ 2) (hw : w = ω * v + e₁) (hret : ret = e₃ + ω * V) :
    ret - (μ * w + ωp ^ 2 / ω * w ^ 2) = e₃ + ω * (2 * β * e₂ + 2 * (ωp * v) * e₂ + e₂ ^ 2) - μ * e₁ -
      ωp ^ 2 / ω * (2 * (ω * v) * e₁ + e₁ ^ 2) := by
  subst hV hw hret h1
  field_simp
  ring

set_option maxHeartbeats 800000 in
/-- **(c)**, quantitative: on `|w| ≤ S` the return at every point of the cycle, in the units `l_i`, is `O(1/T)`-close to
`μ w + κ w²` with `|κ| = |μ|/2` or `|μ|²/4`. -/
theorem return_model {S : ℝ} (hS : 0 < S) : ∃ A T₀ : ℝ, 0 < A ∧ 1 ≤ T₀ ∧ ∀ (T : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ), T₀ ≤ T →
    Big T c p b → ∀ i, 1 ≤ i → i ≤ p → ∃ κ : ℂ, (‖κ‖ = ‖Cusp.mult p b‖ / 2 ∨ ‖κ‖ = ‖Cusp.mult p b‖ ^ 2 / 4) ∧
      ∀ w : ℂ, ‖w‖ ≤ S → ‖((fun z => z ^ 2 + c)^[p] (b i + ell c p b i * w) - b i) / ell c p b i -
        (Cusp.mult p b * w + κ * w ^ 2)‖ ≤ A / T := by
  set R := 4 * (S + 1) with hR
  have hR0 : 0 < R := by positivity
  set R₂ := R ^ 2 + 4 * R + 3 with hR₂
  have hR₂0 : 0 < R₂ := by positivity
  refine ⟨10 * R₂ ^ 2 + 10 * R ^ 2 * (6 + 4 * R), 1 + 2 * R + 3 * R₂ + 10 * R ^ 2, by positivity, by nlinarith [sq_nonneg R],
    fun T c p b hT H i hi1 hi => ?_⟩
  have hr := H.r_pos
  have hr' : (‖b 0‖ : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hT0 := H.T_pos
  have hsq : 0 ≤ R ^ 2 := sq_nonneg R
  have hβ : ‖b 0 / (‖b 0‖ : ℂ)‖ = 1 := by rw [norm_div, Complex.norm_real, norm_norm, div_self hr.ne']
  have hωp : ‖Dg c b p / (‖b 0‖ : ℂ)‖ = ‖Cusp.mult p b‖ / 2 := by
    rw [norm_div, Complex.norm_real, norm_norm, H.norm_Dg_p]; field_simp
  have hμ := H.mu_le
  have h2 : 2 * (b 0 / (‖b 0‖ : ℂ)) * (Dg c b p / (‖b 0‖ : ℂ)) = Cusp.mult p b := by
    have := H.Dg_p; field_simp; linear_combination this
  have hbp : b p = b 0 := by have := H.cyc.per 0; rwa [zero_add] at this
  have hp1 : 1 ≤ p := by have := H.two; omega
  set β := b 0 / (‖b 0‖ : ℂ) with hβd
  set ωp := Dg c b p / (‖b 0‖ : ℂ) with hωpd
  set μ := Cusp.mult p b
  have hb0 : b 0 = ‖b 0‖ * β := by rw [hβd]; field_simp
  have hDp : Dg c b p = ‖b 0‖ * ωp := by rw [hωpd]; field_simp
  have hDpn : ‖Dg c b p‖ ≤ ‖b 0‖ := by rw [H.norm_Dg_p]; nlinarith only [hr, hμ]
  rcases hi.eq_or_lt with rfl | hip
  · -- the point `b_0`
    refine ⟨ωp, Or.inl hωp, fun w hw => ?_⟩
    rw [ell_p (c := c) (b := b), hbp, H.return_zero]
    have hV : (2 * b 0 * ((‖b 0‖ : ℂ) * w) + ((‖b 0‖ : ℂ) * w) ^ 2) / (‖b 0‖ : ℂ) ^ 2 = 2 * β * w + w ^ 2 := by
      rw [hβd]; field_simp
    rw [hV]
    have hVn : ‖2 * β * w + w ^ 2‖ ≤ R₂ := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_mul, norm_pow, hβ, Complex.norm_ofNat]
      nlinarith only [hw, norm_nonneg w]
    have h3 := H.taylor hi1 le_rfl (v := 2 * β * w + w ^ 2) (by linarith)
    rw [hbp] at h3
    have h4 : (gg' c b i (2 * β * w + w ^ 2) - b 0) / (‖b 0‖ : ℂ) - (μ * w + ωp * w ^ 2) =
        (gg' c b i (2 * β * w + w ^ 2) - b 0 - Dg c b i * (2 * β * w + w ^ 2)) / (‖b 0‖ : ℂ) := by
      rw [hDp, ← h2]; field_simp
    rw [h4, norm_div, Complex.norm_real, norm_norm, div_le_iff₀ hr]
    calc _ ≤ 10 * ‖Dg c b i‖ * ‖2 * β * w + w ^ 2‖ ^ 2 / T := h3
      _ ≤ 10 * ‖b 0‖ * R₂ ^ 2 / T := by gcongr
      _ = 10 * R₂ ^ 2 / T * ‖b 0‖ := by ring
      _ ≤ _ := by gcongr; linarith [show 0 ≤ 10 * R ^ 2 * (6 + 4 * R) by positivity]
  · -- the other points
    have hl := H.ell_pos hi1 hi
    have hle := ell_lt (c := c) (b := b) hip.ne
    set l := ell c p b i with hld
    have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
    set ω := Dg c b i / (l : ℂ) with hω
    have hωn : ‖ω‖ = 1 := by rw [hω, norm_div, Complex.norm_real, Real.norm_of_nonneg hl.le, hle, div_self (hle ▸ hl.ne')]
    have hω0 : ω ≠ 0 := norm_pos_iff.1 (by rw [hωn]; exact one_pos)
    have hD : Dg c b i = l * ω := by rw [hω]; field_simp
    have hκ : ‖ωp ^ 2 / ω‖ = ‖μ‖ ^ 2 / 4 := by rw [norm_div, hωn, norm_pow, hωp]; ring
    refine ⟨ωp ^ 2 / ω, Or.inr hκ, fun w hw => ?_⟩
    obtain ⟨v, hv, hgv⟩ := H.quarter hi1 hi hR0 (by linarith) (show b i + l * w ∈ ball (b i) (R * ‖Dg c b i‖ / 4) by
      rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg hl.le, ← hle, hR]
      nlinarith only [hl, hw])
    have hv' := mem_ball_zero_iff.1 hv
    have hv2 : ‖v‖ ^ 2 ≤ R ^ 2 := by gcongr
    set e : ℝ := 10 * R ^ 2 / T with he
    have he0 : 0 ≤ e := by positivity
    have he1 : e ≤ 1 := by rw [he, div_le_one hT0]; linarith
    -- the first error
    have t1 := H.taylor hi1 hi (v := v) (by linarith)
    rw [hgv] at t1
    set e₁ := w - ω * v with he₁
    have n1 : ‖e₁‖ ≤ e := by
      have h3 : b i + l * w - b i - Dg c b i * v = l * e₁ := by rw [hD, he₁]; ring
      rw [h3, norm_mul, Complex.norm_real, Real.norm_of_nonneg hl.le, ← hle] at t1
      refine le_of_mul_le_mul_left (t1.trans ?_) hl
      calc _ ≤ 10 * l * R ^ 2 / T := by gcongr
        _ = _ := by rw [he]; ring
    -- the second error
    have t2 := H.taylor hp1 le_rfl (v := v) (by linarith)
    rw [hbp] at t2
    set e₂ := (gg' c b p v - b 0 - Dg c b p * v) / (‖b 0‖ : ℂ) with he₂
    have n2 : ‖e₂‖ ≤ e := by
      rw [he₂, norm_div, Complex.norm_real, norm_norm, div_le_iff₀ hr]
      refine t2.trans ?_
      calc _ ≤ 10 * ‖b 0‖ * R ^ 2 / T := by gcongr
        _ = _ := by rw [he]; ring
    have hy : gg' c b p v - b 0 = ‖b 0‖ * (ωp * v + e₂) := by rw [he₂, hDp]; field_simp; ring
    -- the return
    rw [← hgv, H.return_eq (i := i)]
    set V := (2 * b 0 * (gg' c b p v - b 0) + (gg' c b p v - b 0) ^ 2) / (‖b 0‖ : ℂ) ^ 2 with hVd
    have hV : V = 2 * β * (ωp * v + e₂) + (ωp * v + e₂) ^ 2 := by
      rw [hVd, hy, hβd]; field_simp
    have hωp1 : ‖ωp‖ ≤ 1 := by rw [hωp]; linarith
    have n3 : ‖ωp * v + e₂‖ ≤ R + 1 := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]
      have : ‖ωp‖ * ‖v‖ ≤ 1 * R := by gcongr
      linarith
    have hVn : ‖V‖ ≤ R₂ := by
      rw [hV]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_mul, norm_pow, hβ, Complex.norm_ofNat]
      have : ‖ωp * v + e₂‖ ^ 2 ≤ (R + 1) ^ 2 := by gcongr
      linarith only [n3, this]
    have t3 := H.taylor hi1 hi (v := V) (by linarith)
    set e₃ := (gg' c b i V - b i - Dg c b i * V) / (l : ℂ) with he₃
    have n4 : ‖e₃‖ ≤ 10 * R₂ ^ 2 / T := by
      rw [he₃, norm_div, Complex.norm_real, Real.norm_of_nonneg hl.le, div_le_iff₀ hl]
      refine t3.trans ?_
      rw [← hle]
      calc _ ≤ 10 * l * R₂ ^ 2 / T := by gcongr
        _ = _ := by ring
    have hret : (gg' c b i V - b i) / (l : ℂ) = e₃ + ω * V := by rw [he₃, hD]; field_simp; ring
    rw [model_algebra h2 hω0 hV (show w = ω * v + e₁ by rw [he₁]; ring) hret]
    have hκ1 : ‖ωp ^ 2 / ω‖ ≤ 1 := by rw [hκ]; nlinarith only [hμ, norm_nonneg μ]
    have hωv : ‖ω * v‖ ≤ R := by rw [norm_mul, hωn, one_mul]; exact hv'.le
    have hωpv : ‖ωp * v‖ ≤ R := by
      rw [norm_mul]
      calc _ ≤ 1 * R := by gcongr
        _ = R := one_mul _
    have m1 : ‖2 * β * e₂ + 2 * (ωp * v) * e₂ + e₂ ^ 2‖ ≤ (3 + 2 * R) * e := by
      refine (norm_add₃_le).trans ?_
      rw [norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, hβ, Complex.norm_ofNat]
      have q1 : 2 * ‖ωp * v‖ * ‖e₂‖ ≤ 2 * R * e := by gcongr
      have q2 : ‖e₂‖ ^ 2 ≤ e := by
        calc _ ≤ e ^ 2 := by gcongr
          _ ≤ e := by nlinarith only [he0, he1]
      linarith
    have m2 : ‖μ * e₁‖ ≤ 2 * e := by rw [norm_mul]; gcongr
    have m3 : ‖2 * (ω * v) * e₁ + e₁ ^ 2‖ ≤ (2 * R + 1) * e := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_mul, norm_pow, Complex.norm_ofNat]
      have q1 : 2 * ‖ω * v‖ * ‖e₁‖ ≤ 2 * R * e := by gcongr
      have q2 : ‖e₁‖ ^ 2 ≤ e := by
        calc _ ≤ e ^ 2 := by gcongr
          _ ≤ e := by nlinarith only [he0, he1]
      linarith
    have m4 : ‖ωp ^ 2 / ω * (2 * (ω * v) * e₁ + e₁ ^ 2)‖ ≤ (2 * R + 1) * e := by
      rw [norm_mul]
      calc _ ≤ 1 * ((2 * R + 1) * e) := by gcongr
        _ = _ := one_mul _
    have m5 : ‖ω * (2 * β * e₂ + 2 * (ωp * v) * e₂ + e₂ ^ 2)‖ ≤ (3 + 2 * R) * e := by rw [norm_mul, hωn, one_mul]; exact m1
    refine (norm_sub_le _ _).trans ((add_le_add ((norm_sub_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)) le_rfl).trans ?_)
    calc _ ≤ 10 * R₂ ^ 2 / T + (3 + 2 * R) * e + 2 * e + (2 * R + 1) * e := by linarith
      _ = _ := by rw [he]; ring

end Big

end MLC.Crit

end
