/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FineLayers
public import TopologyByExample.Theorems.PlanarLipschitz.Summation
public import TopologyByExample.Theorems.PlanarLipschitz.Discs
import Mathlib.Tactic.Linarith

/-!
# A lower area bound using scales in one dyadic interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {δ a : ℝ} {n j : ℕ}

private theorem excluded_fine (p : ℕ → ℂ) (hδ : 0 < δ) (hj : j < n)
    (hn : 64 * n * δ ≤ a) :
    volume.real (excluded p (fun _ ↦ 8 * δ) j) ≤ a / 2 := by
  refine (measureReal_biUnion_finset_le (μ := volume) (Finset.range j)
    (fun i ↦ ball (dist (p i) (p j)) (2 * (8 * δ)))).trans ?_
  simp only [Real.volume_real_ball (show 0 ≤ 2 * (8 * δ) by linarith), Finset.sum_const,
    Finset.card_range, nsmul_eq_mul]
  linarith [mul_lt_mul_of_pos_right (Nat.cast_lt.mpr hj) hδ]

/-- Several scales can be counted in one dyadic interval. Each next
radius exceeds half the image distances at an input scale slightly
larger than twice the preceding radius. -/
theorem Displacement.fine_area (D : Displacement K f) (hδ : 0 < δ)
    (hR : 4 * δ ≤ D.R) (hn : 64 * n * δ ≤ D.a)
    (r t : ℕ → ℝ) (hr : Monotone r) (hr' : 2 * δ ≤ r 0) (hr'' : r n ≤ 4 * δ)
    (ht : ∀ i < n, r i < t i ∧ t i ≤ r (i + 1))
    (h : ∀ i < n, ∀ x ∈ K, ∀ y ∈ K, dist x y < 2 * t i →
      dist (f x) (f y) < 2 * r (i + 1)) :
    n * (Real.pi * D.a * δ / 8) ≤ volume.real (shell K δ) := by
  obtain ⟨B⟩ := D.at_scale hδ (by linarith)
  choose! p g hb using fun i (hi : i < n) ↦ D.fine_test B hδ
    (hr'.trans (hr (Nat.zero_le i))) (ht i hi).1 (ht i hi).2 ((hr hi).trans hr'') hR (h i hi)
  have hs : MeasurableSet (shell K δ) :=
    MeasurableSet.diff isOpen_thickening.measurableSet isOpen_thickening.measurableSet
  have hfin : volume (shell K δ) ≠ ∞ :=
    measure_ne_top_of_subset sdiff_subset D.compact.isBounded.thickening.measure_lt_top.ne
  refine add_layers hs hfin (fun i hi ↦ (hb i hi).cont) ?_
  intro j hj
  refine radial_area (p := p j) D.pos hδ (Scales.excluded_finite p (fun _ ↦ 8 * δ) j)
    (excluded_fine p hδ hj hn) (measure_ne_top_of_subset layer_subset hfin) ?_
  exact fun _ hρ ↦ fine_disc hδ (by linarith [D.radius_small]) hr
    (hr'.trans (hr (Nat.zero_le _))) ((hr hj.le).trans (hr''.trans (hR.trans D.radius_unit)))
    (fun _ hi ↦ hb _ (lt_of_le_of_lt hi hj)) hρ

end TopologyByExample.PlanarLipschitz
