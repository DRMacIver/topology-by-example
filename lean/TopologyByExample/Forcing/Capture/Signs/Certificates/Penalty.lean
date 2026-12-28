/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Couple
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Spectral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Penalties for failure of a finite set of tests

Divide the sum of the squared residuals by the square of the common
tolerance. A violation costs at least one, while each coefficient of the
penalty is small when the original coefficients are uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {ι γ α : Type*} [Fintype γ] [Fintype α] (m : Mass α)
  {F : γ → (ι → Bool) → ℝ} {d : ℕ} {C D δ : ℝ}

/-- Total cost at tolerance `δ`. -/
def penalty (F : γ → (ι → Bool) → ℝ) (δ : ℝ) (z : ι → Bool) : ℝ :=
  (δ ^ 2)⁻¹ * ∑ i, (F i z) ^ 2

theorem payment (hδ : 0 < δ) (z : ι → Bool) :
    bit (¬∀ i, |F i z| < δ) ≤ penalty F δ z := by
  rw [penalty]
  by_cases h : ∀ i, |F i z| < δ
  · rw [bit_false (not_not.mpr h)]
    positivity
  rw [bit_true h, ← div_eq_inv_mul, one_le_div (by positivity)]
  obtain ⟨i, hi⟩ := not_forall.mp h
  have hh := pow_le_pow_left₀ hδ.le (not_lt.mp hi) 2
  rw [sq_abs] at hh
  exact hh.trans (Finset.single_le_sum (f := fun j ↦ (F j z) ^ 2)
    (fun j _ ↦ sq_nonneg _) (Finset.mem_univ i))

variable [DecidableEq ι] [Fintype ι]

theorem Limited.sum (h : ∀ i, Limited (F i) d C) :
    Limited (fun z ↦ ∑ i, F i z) d (Fintype.card γ * C) := by
  have he (a) : coeff (fun z ↦ ∑ i, F i z) a = ∑ i, coeff (F i) a := by
    simp only [coeff, Finset.sum_mul, Mass.avg_sum]
  refine ⟨fun a ha ↦ by rw [he]; exact Finset.sum_eq_zero fun i _ ↦ (h i).degree a ha, ?_⟩
  simp_rw [he]
  refine le_trans (Finset.sum_le_sum fun _ _ ↦ Finset.abs_sum_le_sum_abs _ _) ?_
  rw [Finset.sum_comm]
  simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦ (h i).cost)

theorem limited_penalty (h : ∀ i, Limited (F i) d C) (δ : ℝ) :
    Limited (penalty F δ) (d + d) ((δ ^ 2)⁻¹ * (Fintype.card γ * (C * C))) := by
  have hh := (Limited.sum (F := fun i z ↦ F i z * F i z)
    (fun i ↦ (h i).mul (h i))).scale ((δ ^ 2)⁻¹)
  rw [abs_of_nonneg (by positivity : 0 ≤ (δ ^ 2)⁻¹)] at hh
  unfold penalty
  simpa only [sq] using hh

theorem coeff_penalty (h : ∀ i, Limited (F i) d C)
    (hD : 0 ≤ D) (hd : ∀ i a, |coeff (F i) a| ≤ D) (δ : ℝ) (a : Finset ι) :
    |coeff (penalty F δ) a| ≤ (δ ^ 2)⁻¹ * (Fintype.card γ * (C * D)) := by
  have ht (z : ι → Bool) : 0 ≤ penalty F δ z := by unfold penalty; positivity
  refine (abs_coeff_le _ _).trans ?_
  simp_rw [abs_of_nonneg (ht _), penalty, Mass.mul_avg, Mass.avg_sum]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  simpa using Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ (h i).sq_le hD (hd i)

theorem coeff_avg_bound {G : α → (ι → Bool) → ℝ}
    (h : ∀ a i, |coeff (G a) i| ≤ C) (i : Finset ι) :
    |coeff (fun z ↦ m.avg fun a ↦ G a z) i| ≤ C := by
  rw [coeff_avg]
  exact (abs_avg_le _ _).trans ((m.mono fun a _ ↦ h a i).trans (m.avg_const _).le)

end Walsh

end TopologyByExample.Forcing.CaptureSmall
