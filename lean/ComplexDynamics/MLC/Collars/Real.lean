/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Arcs

@[expose] public section

/-! # Collars, Real parameters

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a c b : ℝ}

/-! ## Real multipliers -/

/-- `s = log (μ - 1)` at `μ = e^{-1/J}`, with the labels continued from the center along `(0, 1)`: `arg (μ - 1) = π` -/
noncomputable def sJ (J : ℝ) : ℂ := Real.log (1 - Real.exp (-1 / J)) + π * I

lemma kap_pos {J : ℝ} (hJ : 0 < J) : 0 < 1 - Real.exp (-1 / J) := by
  have : Real.exp (-1 / J) < 1 := by rw [Real.exp_lt_one_iff, neg_div]; have := one_div_pos.2 hJ; linarith
  linarith

lemma exp_sJ {J : ℝ} (hJ : 0 < J) : exp (sJ J) = -((1 - Real.exp (-1 / J) : ℝ) : ℂ) := by
  rw [sJ, exp_add, exp_pi_mul_I, ← ofReal_exp, Real.exp_log (kap_pos hJ)]; ring

lemma sJ_re (J : ℝ) : (sJ J).re = Real.log (1 - Real.exp (-1 / J)) := by simp [sJ]

/-- `J (1 - e^{-1/J}) → 1`, with bounds -/
lemma kap_bounds {J : ℝ} (hJ : 1 ≤ J) : 1 / J - 1 / J ^ 2 ≤ 1 - Real.exp (-1 / J) ∧ 1 - Real.exp (-1 / J) ≤ 1 / J := by
  have hJ0 : 0 < J := by linarith
  have h1 := Real.add_one_le_exp (-1 / J)
  have h2 := Real.abs_exp_sub_one_sub_id_le (x := -1 / J) (by rw [abs_div, abs_neg, abs_one, abs_of_pos hJ0, div_le_one hJ0]; exact hJ)
  have h3 := (abs_le.1 h2).2
  have e : (-1 / J) ^ 2 = 1 / J ^ 2 := by rw [div_pow]; norm_num
  have e2 : -1 / J = -(1 / J) := by ring
  rw [e] at h3; rw [e2] at h1 h3 ⊢
  constructor <;> linarith

/-- statements for large `k` and `J`, uniform in the component -/
lemma real_cutoff {p : Cyc C Λ × ℂ × ℤ → Prop} (h : ∀ᶠ x in lim C Λ, p x) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ i, p (Z, sJ J, i) := by
  obtain ⟨N, r, H⟩ := eventually_lim.1 h
  refine ⟨N, max 1 (Real.exp (-r) + 1), le_max_left _ _, fun Z hk J hJ i => H Z _ i hk ?_⟩
  have hJ1 : 1 ≤ J := (le_max_left _ _).trans hJ
  have hJ2 : Real.exp (-r) < J := by linarith [(le_max_right 1 (Real.exp (-r) + 1)).trans hJ]
  have hJ0 : 0 < J := by linarith
  rw [sJ_re, Real.log_lt_iff_lt_exp (kap_pos hJ0)]
  refine (kap_bounds hJ1).2.trans_lt ?_
  rw [div_lt_iff₀ hJ0]
  calc 1 = Real.exp r * Real.exp (-r) := by rw [← Real.exp_add]; simp
    _ < _ := by gcongr

/-- the return `F = f^n` at the parameter with multiplier `e^{-1/J}` -/
noncomputable def ret1 (Z : Cyc C Λ) (J : ℝ) (z : ℂ) : ℂ := (f (Z.c (sJ J)))^[Z.n] z

end Cyc
end MLC.Near
