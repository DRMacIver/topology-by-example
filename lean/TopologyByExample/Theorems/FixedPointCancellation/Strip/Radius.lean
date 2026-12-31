/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Gauge
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Tapering an increasing change of radius

Take the lesser of the intended expansion and the midpoint between
the current radius and a prescribed cutoff. Taking the greater of
that value and the original radius switches off all motion beyond
the cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}

/-- An expansion limited to radii smaller than a. -/
def radius (ν : ℝ → ℝ) (a t : ℝ) : ℝ := max t (min (ν t) ((t + a) / 2))

theorem Gauge.radius_strict (h : Gauge ν) (a : ℝ) : StrictMono (radius ν a) :=
  fun _ _ hlt ↦ max_lt_max hlt (min_lt_min (h.strict hlt) (by linarith))

theorem Gauge.radius_continuous (h : Gauge ν) (a : ℝ) : Continuous (radius ν a) := by
  have := h.continuous
  unfold radius
  fun_prop

theorem radius_le (ν : ℝ → ℝ) (a t : ℝ) : t ≤ radius ν a t := le_max_left _ _

theorem radius_off (ν : ℝ → ℝ) {a t : ℝ} (ht : a ≤ t) : radius ν a t = t :=
  max_eq_left ((min_le_right _ _).trans (by linarith))

theorem Gauge.radius_nonpos (h : Gauge ν) {a t : ℝ} (ht : t ≤ 0) : radius ν a t = t :=
  max_eq_left ((min_le_left _ _).trans_eq (h.nonpos _ ht))

theorem Gauge.radius_full (h : Gauge ν) {a t : ℝ} (ht : ν t ≤ (t + a) / 2) :
    radius ν a t = ν t := by
  rw [radius, min_eq_left ht, max_eq_right (h.le _)]

theorem Gauge.radius_onto (h : Gauge ν) (a : ℝ) : Function.Surjective (radius ν a) := by
  intro t
  have ht : t ∈ Icc (radius ν a (min t 0)) (radius ν a (max t a)) := by
    rw [h.radius_nonpos (min_le_right _ _), radius_off _ (le_max_right _ _)]
    exact ⟨min_le_left _ _, le_max_left _ _⟩
  obtain ⟨u, -, hu⟩ := intermediate_value_Icc
    ((min_le_left t 0).trans (le_max_left t a)) (h.radius_continuous a).continuousOn ht
  exact ⟨u, hu⟩

/-- The scalar order isomorphism used for radial expansion. -/
def Gauge.order (h : Gauge ν) (a : ℝ) : ℝ ≃o ℝ :=
  (h.radius_strict a).orderIsoOfSurjective _ (h.radius_onto a)

theorem Gauge.order_apply (h : Gauge ν) (a t : ℝ) : h.order a t = radius ν a t := rfl

theorem Gauge.order_zero (h : Gauge ν) (a : ℝ) : h.order a 0 = 0 := h.radius_nonpos le_rfl

end TopologyByExample.FixedPointIndex.Cancellation
