/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine

/-!
# A sufficient condition for weak convergence to zero

Let `u` be a family in a real normed space. Suppose that for each
fixed vector `x` of norm at most one and each fixed `t` in the interval
`[-1,1]`, the norms of `x + t • u i` are eventually bounded by
`1 + C * t²`. Evaluating a linear form on the two perturbations of a
vector close to norming it shows that it tends to zero on `u`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology

namespace TopologyByExample.Banach

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {u : ι → E} {l : Filter ι} {C : ℝ}

/-- A uniform quadratic upper bound on perturbations of fixed vectors
implies weak convergence to zero. The threshold may depend on both
the vector and the scalar. -/
theorem tendsto_dual_zero_of_quadratic_bound (hC : 0 ≤ C)
    (h : ∀ x : E, ‖x‖ ≤ 1 → ∀ t : ℝ, |t| ≤ 1 → ∀ᶠ i in l, ‖x + t • u i‖ ≤ 1 + C * t ^ 2)
    (f : E →L[ℝ] ℝ) : Tendsto (fun i ↦ f (u i)) l (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_mul_lt (half_pos hε) (‖f‖ * C)
  let t := min δ 1
  have ht : 0 < t := lt_min hδ zero_lt_one
  have ht₁ : |t| ≤ 1 := by rw [abs_of_pos ht]; exact min_le_right _ _
  have htε : ‖f‖ * C * t < ε / 2 := lt_of_le_of_lt
    (mul_le_mul_of_nonneg_left (min_le_left _ _) (by positivity)) hδε
  obtain ⟨x, hx, hxf⟩ := exists_lt_dual_apply f (sub_lt_self _ (mul_pos ht (half_pos hε)))
  have hbound (y : E) (hy : ‖y‖ ≤ 1 + C * t ^ 2) :
      f y ≤ ‖f‖ * (1 + C * t ^ 2) := by
    calc
      _ ≤ ‖f y‖ := le_abs_self _
      _ ≤ ‖f‖ * ‖y‖ := f.le_opNorm y
      _ ≤ _ := mul_le_mul_of_nonneg_left hy (norm_nonneg _)
  filter_upwards [h x hx t ht₁, h x hx (-t) (by rwa [abs_neg])] with i hp hm
  rw [neg_sq] at hm
  have hp' := hbound _ hp
  have hm' := hbound _ hm
  rw [map_add, map_smul, smul_eq_mul] at hp' hm'
  rw [Real.dist_eq, sub_zero, abs_lt]
  have ht' := mul_lt_mul_of_pos_left htε ht
  constructor
  · apply lt_of_mul_lt_mul_left _ ht.le
    linarith only [hm', hxf, ht']
  · apply lt_of_mul_lt_mul_left _ ht.le
    linarith only [hp', hxf, ht']

end TopologyByExample.Banach
