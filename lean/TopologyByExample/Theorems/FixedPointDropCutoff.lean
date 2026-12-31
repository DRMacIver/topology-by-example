/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPairRegion
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Localising a vertical shift to a neighbourhood of the strip

Extend the height by clamping the first coordinate to the unit
interval. The weight tapers in the remaining directions. Clamping
the height coordinate as well then gives a nearby point of the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {c : ℝ → ℝ} {δ : ℝ}

/-- Height and weight functions for a vertical drop in the closed
δ-neighbourhood of the strip. -/
theorem drop_cutoff (n : ℕ) (hc : Continuous c) (hn : ∀ s ∈ Icc 0 1, 0 ≤ c s) (hδ : 0 < δ) :
    ∃ (A θ : ℝ × (Fin n → ℝ) → ℝ) (M : ℝ), Continuous A ∧ (∀ y, A y ∈ Icc 0 M) ∧
      Continuous θ ∧ (∀ y, θ y ∈ Icc 0 1) ∧
      (∀ s ∈ Icc 0 1, A (s, 0) = c s ∧ θ (s, 0) = 1) ∧
      ∀ (s z : ℝ) w, 0 < θ (s, w) → -δ < z → z < A (s, w) + δ →
        (s, z, w) ∈ cthickening δ (stripSet n c) := by
  let p (s : ℝ) := min 1 (max 0 s)
  have hp (s) : p s ∈ Icc (0 : ℝ) 1 :=
    ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (s := Icc 0 1) hc.continuousOn
  let A (y : ℝ × (Fin n → ℝ)) := c (p y.1)
  let r (y : ℝ × (Fin n → ℝ)) := max |y.1 - p y.1| ‖y.2‖
  let θ (y : ℝ × (Fin n → ℝ)) := max 0 (1 - r y / δ)
  refine ⟨A, θ, M, by unfold A p; fun_prop, fun y ↦ ⟨hn _ (hp y.1),
    (le_abs_self _).trans (hM _ (hp y.1))⟩, by unfold θ r p; fun_prop, fun y ↦ ?_,
    fun s hs ↦ ?_, fun s z w h hlo hhi ↦ ?_⟩
  · have h₀ : 0 ≤ r y := (norm_nonneg _).trans (le_max_right _ _)
    exact ⟨le_max_left _ _, max_le zero_le_one (sub_le_self _ (div_nonneg h₀ hδ.le))⟩
  · have he : p s = s := by unfold p; rw [max_eq_right hs.1, min_eq_right hs.2]
    simp [A, θ, r, he]
  have hr : r (s, w) < δ := by
    have h' : 0 < 1 - r (s, w) / δ := (lt_max_iff.mp h).resolve_left (lt_irrefl _)
    exact (div_lt_one hδ).mp (by linarith)
  let u := min (c (p s)) (max 0 z)
  have hu : u ∈ Icc 0 (c (p s)) :=
    ⟨le_min (hn _ (hp s)) (le_max_left _ _), min_le_left _ _⟩
  refine mem_cthickening_of_dist_le _ _ _ _
    (show (p s, u, 0) ∈ stripSet n c from ⟨hp s, hu, rfl⟩) ?_
  rw [Prod.dist_eq, Prod.dist_eq, max_le_iff, max_le_iff, dist_zero_right, Real.dist_eq,
    Real.dist_eq]
  refine ⟨(max_lt_iff.mp hr).1.le, ?_, (max_lt_iff.mp hr).2.le⟩
  change z < c (p s) + δ at hhi
  have h₁ : u ≤ z + δ := (min_le_right _ _).trans
    (max_le (by linarith only [hlo]) (le_add_of_nonneg_right hδ.le))
  have h₂ : z - δ ≤ u := le_min (by linarith only [hhi])
    ((sub_le_self _ hδ.le).trans (le_max_right _ _))
  exact abs_le.mpr ⟨by linarith only [h₁], by linarith only [h₂]⟩

end TopologyByExample.FixedPointIndex.ChartStrip
