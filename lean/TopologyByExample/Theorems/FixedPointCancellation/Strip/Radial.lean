/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Radius
public import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# Changing radii with a varying cutoff

A continuous cutoff on the parameter space gives a jointly continuous
family of radial homeomorphisms. At a vanishing radius this follows
from the formula for the image norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}

variable {E Y : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace Y]

/-- Radial expansion with cutoff a. -/
def Gauge.expand (h : Gauge ν) (a : ℝ) : E ≃ₜ E :=
  BrownMonotone.radialHomeomorph (h.order a) (h.order_zero a)

theorem Gauge.expand_norm (h : Gauge ν) (a : ℝ) (x : E) :
    ‖h.expand a x‖ = radius ν a ‖x‖ :=
  BrownMonotone.norm_radialMap (h.order a) (h.order_zero a) x

theorem Gauge.expand_zero (h : Gauge ν) (a : ℝ) : h.expand a (0 : E) = 0 :=
  BrownMonotone.radialMap_zero (h.order a)

theorem Gauge.expand_off (h : Gauge ν) {a : ℝ} {x : E} (hx : a ≤ ‖x‖) :
    h.expand a x = x :=
  BrownMonotone.radialHomeomorph_eq_self (h.order a) (h.order_zero a) (radius_off _ hx)

theorem Gauge.expand_continuous (h : Gauge ν) {a : Y → ℝ} {w : Y → E}
    (ha : Continuous a) (hw : Continuous w) : Continuous fun p ↦ h.expand (a p) (w p) := by
  have ht : Continuous fun p ↦ radius ν (a p) ‖w p‖ := by
    have := h.continuous
    unfold radius
    fun_prop
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases hp : w p = 0
  · rw [ContinuousAt, hp, h.expand_zero, tendsto_zero_iff_norm_tendsto_zero]
    simp_rw [h.expand_norm]
    simpa only [hp, norm_zero, h.radius_nonpos le_rfl] using ht.tendsto p
  exact (ht.continuousAt.div hw.norm.continuousAt (norm_ne_zero_iff.mpr hp)).smul
    hw.continuousAt

end TopologyByExample.FixedPointIndex.Cancellation
