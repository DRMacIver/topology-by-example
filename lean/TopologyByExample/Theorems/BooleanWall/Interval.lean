/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Integrating metric interval identities

On the probability interval, almost everywhere metric interval
identities imply the corresponding identities in L¹. In particular,
choosing either of two values pointwise gives a point of their
metric interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

open MeasureTheory
open scoped ENNReal

namespace Algebra

/-- A probability measure used to represent the measure algebra. -/
abbrev μ : Measure ℝ := volume.restrict (Ioc 0 1)

variable {E : Type} [NormedAddCommGroup E]

theorem integrable_dist (x y : Lp E 1 μ) :
    Integrable (fun t ↦ dist (x t) (y t)) μ := by
  simp_rw [dist_eq_norm]
  exact ((L1.integrable_coeFn x).sub (L1.integrable_coeFn y)).norm

theorem sum_dist (x m y : Lp E 1 μ) : dist x m + dist m y =
    ∫ t, dist (x t) (m t) + dist (m t) (y t) ∂μ := by
  rw [integral_add (integrable_dist x m) (integrable_dist m y),
    L1.dist_eq_integral_dist x, L1.dist_eq_integral_dist m]

theorem between_of_choice (x m y : Lp E 1 μ)
    (h : ∀ᵐ t ∂μ, m t = x t ∨ m t = y t) :
    dist x m + dist m y = dist x y := by
  rw [sum_dist, L1.dist_eq_integral_dist]
  apply integral_congr_ae
  filter_upwards [h] with t ht
  rcases ht with h | h <;> simp [h]

end Algebra

end TopologyByExample.BooleanWall
