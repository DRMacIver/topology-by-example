/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Bias
public import TopologyByExample.Theorems.FixedPointAxisMotion
import Mathlib.Tactic.Linarith

/-!
# The horizontal homeomorphism

For each vertical and transverse coordinate the signed bias changes
the horizontal coordinate by a contraction. The monotone horizontal
motion has displacement opposite in sign to the endpoint shear.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}
open ChartStrip

variable {n : ℕ} {r R s : ℝ}

/-- Correct the horizontal coordinate below the upper graph. -/
def shift (ν : ℝ → ℝ) (r R : ℝ) (p : Space n) :=
  p.1 - bias ν r R ‖p.2‖ p.2.1 p.1

theorem Gauge.shift_strict (h : Gauge ν) (r R : ℝ) (u : ℝ × (Fin n → ℝ)) :
    StrictMono fun s ↦ shift ν r R (s, u) := by
  intro s t hst
  have he := (abs_le.mp (h.bias_lipschitz r R ‖u‖ u.1 s t)).1
  rw [abs_of_neg (sub_neg.mpr hst)] at he
  change s - bias ν r R ‖u‖ u.1 s < t - bias ν r R ‖u‖ u.1 t
  linarith

theorem Gauge.shift_abs (h : Gauge ν) (r R : ℝ) (p : Space n) :
    |shift ν r R p - p.1| = min (capacity r R ‖p.2‖ p.1) (ν |p.2.1|) := by
  rw [shift, sub_right_comm, sub_self, zero_sub, abs_neg, h.bias_abs]

theorem Gauge.shift_off (h : Gauge ν) {p : Space n} (hp : p ∉ band n r R) :
    shift ν r R p = p.1 := by
  rw [shift, h.bias_off _ (roomAt_off hp), sub_zero]

theorem Gauge.shift_hit (h : Gauge ν) {p : Space n} (he : p.1 + p.2.1 / 4 = shift ν r R p) :
    p.2.1 = 0 := by
  rcases le_total 0 p.2.1 with hz | hz
  · rw [shift, h.bias_pos _ _ _ _ hz] at he
    have ht := le_min (capacity_nonneg r R ‖p.2‖ p.1) (h.nonneg hz)
    linarith
  rw [shift, h.bias_neg _ _ _ _ hz] at he
  have ht := le_min (capacity_nonneg r R ‖p.2‖ p.1) (h.nonneg (neg_nonneg.mpr hz))
  linarith

theorem Gauge.shift_realize (h : Gauge ν) (n : ℕ) (r : ℝ) (hR : 0 < R) :
    ∃ g : Space n ≃ₜ Space n, ∀ p, g p = (shift ν r R p, p.2) := by
  have hc : Continuous (shift ν r R : Space n → ℝ) := by
    have := h.continuous
    unfold shift bias capacity roomAt width
    fun_prop
  have hd (p : Space n) : |shift ν r R p - p.1| ≤ R := by
    rw [h.shift_abs]
    exact (min_le_left _ _).trans (capacity_bound _ _ hR (norm_nonneg _))
  obtain ⟨H, he, -⟩ := axis_isotopy hc (h.shift_strict _ _) hd
  exact ⟨H.map 1, he⟩

end TopologyByExample.FixedPointIndex.Cancellation
