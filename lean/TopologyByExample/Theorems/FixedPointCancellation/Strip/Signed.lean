/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Full
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A signed shear and a transverse expansion

Expand the last n coordinates radially and then correct the first
coordinate. The shear has the opposite sign from the affine model's
horizontal displacement wherever the support tapers.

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

/-- Properties of the coordinate change used to control projected
coincidences along the lower edge. -/
structure Adjusts (ν : ℝ → ℝ) (r R : ℝ) (K : Space n ≃ₜ Space n) : Prop where
  /-- Compact support in a prescribed cylinder. -/
  off : ∀ p ∉ band n r R, K p = p
  /-- Fix the entire horizontal line. -/
  axis : ∀ s, K (s, 0, 0) = (s, 0, 0)
  /-- No decrease in transverse norm, even on the taper. -/
  gain : ∀ p, ‖p.2.2‖ ≤ ‖(K p).2.2‖
  /-- No horizontal coincidence with an endpoint model off the plane z=0. -/
  opposing : ∀ p, p.1 + p.2.1 / 4 = (K p).1 → p.2.1 = 0
  /-- Over the open middle interval the two corrections achieve their
  full magnitudes on a neighbourhood of the axis. -/
  full : ∀ s ∈ Ioo r (1 - r), ∀ᶠ p in 𝓝 (s, 0, 0),
    ν ‖p.2‖ = max |(K p).1 - p.1| ‖(K p).2.2‖

/-- A compactly supported change of coordinates with both sign and
magnitude control. -/
theorem Gauge.signed (h : Gauge ν) (n : ℕ) (r : ℝ) (hR : 0 < R) :
    ∃ K : Space n ≃ₜ Space n, Adjusts ν r R K := by
  obtain ⟨g, hg⟩ := h.shift_realize n r hR
  let K := (h.inflate_homeo n r R).homeomorph.trans g
  have he (p) : K p = (shift ν r R (h.inflate r R p), (h.inflate r R p).2) := hg _
  refine ⟨K, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · intro p hp
    rw [he, h.inflate_off hp, h.shift_off hp]
  · intro s
    rw [he, h.inflate_axis]
    change (s - bias ν r R _ 0 s, (0 : ℝ), (0 : Fin n → ℝ)) = _
    rw [h.bias_zero, sub_zero]
  · intro p
    rw [he]
    exact (radius_le _ _ _).trans_eq (h.inflate_norm r R p).symm
  · intro p hp
    rw [he] at hp
    exact h.shift_hit (p := h.inflate r R p) hp
  intro s hs
  filter_upwards [h.full n hR hs] with p hp
  rw [he]
  exact hp

assert_standard_axioms Gauge.signed

end TopologyByExample.FixedPointIndex.Cancellation
