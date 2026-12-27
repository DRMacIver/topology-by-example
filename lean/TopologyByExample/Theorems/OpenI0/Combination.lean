/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenI0.Operations

/-!
# Weighted combinations of finite trigonometric sums

The error and mass bounds for replacing each atom of a polynomial by
another polynomial follow by the triangle inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section

namespace Trig

variable {α : Type} [Fintype α]

/-- Weighted sum of a finite family of polynomials. -/
def combine (a : α → ℂ) (P : α → Trig) : Trig where
  ι := Σ i, (P i).ι
  c i := a i.1 * (P i.1).c i.2
  z i := (P i.1).z i.2

theorem eval_combine (a : α → ℂ) (P : α → Trig) (n : ℤ) :
    (combine a P).eval n = ∑ i, a i * (P i).eval n := by
  change ∑ i : Σ j, (P j).ι, a i.1 * (P i.1).c i.2 * wave ((P i.1).z i.2) n = _
  simp only [Fintype.sum_sigma, eval, Finset.mul_sum, mul_assoc]

theorem mass_combine (a : α → ℂ) (P : α → Trig) :
    (combine a P).mass = ∑ i, ‖a i‖ * (P i).mass := by
  change ∑ i : Σ j, (P j).ι, ‖a i.1 * (P i.1).c i.2‖ = _
  simp only [Fintype.sum_sigma, mass, norm_mul, Finset.mul_sum]

theorem inside_combine {P : α → Trig} (a : α → ℂ) {V : Set Circle}
    (hp : ∀ i, (P i).Inside V) : (combine a P).Inside V :=
  fun i ↦ hp i.1 i.2

theorem combine_error (a : α → ℂ) (P : α → Trig) (n : ℤ) (b : α → ℂ)
    {ε : ℝ} (he : ∀ i, ‖b i - (P i).eval n‖ ≤ ε) :
    ‖(∑ i, a i * b i) - (combine a P).eval n‖ ≤ (∑ i, ‖a i‖) * ε := by
  rw [eval_combine, ← Finset.sum_sub_distrib, Finset.sum_mul]
  apply (norm_sum_le _ _).trans
  exact Finset.sum_le_sum fun i _ ↦ by
    rw [← mul_sub, norm_mul]
    exact mul_le_mul_of_nonneg_left (he i) (norm_nonneg _)

theorem combine_bound (a : α → ℂ) {P : α → Trig} {C : ℝ} (h : ∀ i, (P i).mass ≤ C) :
    (combine a P).mass ≤ (∑ i, ‖a i‖) * C := by
  rw [mass_combine, Finset.sum_mul]
  exact Finset.sum_le_sum fun i _ ↦ mul_le_mul_of_nonneg_left (h i) (norm_nonneg _)

end Trig
end
end TopologyByExample.OpenI0
