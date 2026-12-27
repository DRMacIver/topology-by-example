/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Fibers
public import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Strong convergence from almost everywhere strong convergence

For each fixed input f the square of the pointwise norm difference
is bounded by four times the integrable squared norm of f.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter MeasureTheory TopologicalSpace
open scoped InnerProductSpace

namespace TopologyByExample.Banach.RandomAction

universe u v w z

open scoped Oscillation.Strong

variable {Ω : Type u} [MeasurableSpace Ω] {μ : Measure Ω}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {A : Ω → E ≃ₗᵢ[ℂ] E}
  {B : Ω → E ≃ₗᵢ[ℂ] E} {T V : Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ}

theorem diff_bound (a b : E ≃ₗᵢ[ℂ] E) (x : E) : ‖‖a x - b x‖ ^ 2‖ ≤ 4 * ‖x‖ ^ 2 := by
  rw [Real.norm_of_nonneg (sq_nonneg _)]
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sub_le _ _) 2).trans
  rw [a.norm_map, b.norm_map]
  exact le_of_eq (by ring)

variable {ι : Type w} {l : Filter ι} [l.IsCountablyGenerated]
  {S : ι → Lp E 2 μ ≃ₗᵢ[ℂ] Lp E 2 μ} {F : ι → Ω → E ≃ₗᵢ[ℂ] E}

/-- Almost everywhere strong convergence implies strong convergence of
the corresponding operators on the square integrable functions. -/
theorem Acts.tendsto (h : Acts T A) (k : ∀ i, Acts (S i) (F i))
    (ht : ∀ᵐ t ∂μ, Tendsto (fun i ↦ F i t) l (𝓝 (A t))) : Tendsto S l (𝓝 T) := by
  apply Oscillation.Strong.tendsto_iff.mpr
  intro f
  have hp := tendsto_integral_filter_of_dominated_convergence
    (F := fun i t ↦ ‖F i t (f t) - A t (f t)‖ ^ 2) (f := fun _ ↦ (0 : ℝ))
    (l := l) (fun t ↦ 4 * ‖f t‖ ^ 2)
    (Eventually.of_forall fun i ↦ ((k i).integrable h f).aestronglyMeasurable)
    (Eventually.of_forall fun _ ↦ ae_of_all _ fun t ↦ diff_bound _ _ (f t))
    ((Lp.memLp f).norm.integrable_sq.const_mul 4) (by
      filter_upwards [ht] with t ht
      have hu := Oscillation.Strong.tendsto_iff.mp ht (f t)
      simpa using (hu.sub_const (A t (f t))).norm.pow 2)
  rw [integral_zero] at hp
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  filter_upwards [hp.eventually (gt_mem_nhds (pow_pos he 2))] with i hi
  rw [dist_eq_norm]
  exact lt_of_pow_lt_pow_left₀ 2 he.le (((k i).sq_diff h f).trans_lt hi)

end TopologyByExample.Banach.RandomAction
