/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Shift
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Inflate
import Mathlib.Tactic.Linarith

/-!
# Exact formulas near the middle of the axis

On the open middle interval both cutoffs are positive at the axis.
In a neighbourhood of each such point both changes therefore deliver
the full prescribed correction.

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

theorem Gauge.full_inflate (h : Gauge ν) (n : ℕ) (hR : 0 < R) (hs : s ∈ Ioo r (1 - r)) :
    ∀ᶠ p in 𝓝 ((s, 0, 0) : Space n), ‖(h.inflate r R p).2.2‖ = ν ‖p.2.2‖ := by
  let U := {p : Space n | ν ‖p.2.2‖ < (‖p.2.2‖ + roomAt r R p.1 |p.2.1|) / 2}
  have hU : IsOpen U := by
    have := h.continuous
    unfold U roomAt width
    exact isOpen_lt (by fun_prop) (by fun_prop)
  have hx : (s, 0, 0) ∈ U := by
    change ν ‖(0 : Fin n → ℝ)‖ < (‖(0 : Fin n → ℝ)‖ + roomAt r R s |0|) / 2
    rw [norm_zero, abs_zero, h.zero, zero_add]
    exact half_pos (roomAt_pos hR hs)
  filter_upwards [hU.mem_nhds hx] with p hp
  exact (h.inflate_norm _ _ _).trans (h.radius_full (le_of_lt hp))

theorem Gauge.full_shift (h : Gauge ν) (n : ℕ) (hR : 0 < R) (hs : s ∈ Ioo r (1 - r)) :
    ∀ᶠ p in 𝓝 ((s, 0, 0) : Space n), |shift ν r R p - p.1| = ν |p.2.1| := by
  let U := {p : Space n | ν |p.2.1| < capacity r R ‖p.2‖ p.1}
  have hU : IsOpen U := by
    have := h.continuous
    unfold U capacity roomAt width
    exact isOpen_lt (by fun_prop) (by fun_prop)
  have hx : (s, 0, 0) ∈ U := by
    change ν |0| < capacity r R ‖(0 : ℝ × (Fin n → ℝ))‖ s
    rw [abs_zero, h.zero, norm_zero]
    exact half_pos ((roomAt_pos hR hs).trans_le (le_max_left _ _))
  filter_upwards [hU.mem_nhds hx] with p hp
  exact (h.shift_abs _ _ _).trans (min_eq_right (le_of_lt hp))

theorem Gauge.full (h : Gauge ν) (n : ℕ) (hR : 0 < R) (hs : s ∈ Ioo r (1 - r)) :
    ∀ᶠ p in 𝓝 ((s, 0, 0) : Space n),
      ν ‖p.2‖ = max |shift ν r R (h.inflate r R p) - p.1| ‖(h.inflate r R p).2.2‖ := by
  have ht := (h.inflate_continuous n r R).tendsto (s, 0, 0)
  rw [h.inflate_axis] at ht
  filter_upwards [h.full_inflate n hR hs, ht.eventually (h.full_shift n hR hs)] with p hw hz
  change |shift ν r R (h.inflate r R p) - p.1| = ν |p.2.1| at hz
  rw [hw, hz, Prod.norm_def, Real.norm_eq_abs, h.strict.monotone.map_max]

end TopologyByExample.FixedPointIndex.Cancellation
