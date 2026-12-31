/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Obstruction
public import TopologyByExample.Theorems.PlanarLipschitz.Neighbourhoods
import Mathlib.Tactic.Linarith

/-!
# Exterior witnesses at prescribed length scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {r t δ : ℝ}

namespace Displacement

variable (D : Displacement K f)

/-- An obstruction on the exterior of a thickening. The lifts can be
chosen once on the complement of any smaller thickening. -/
theorem at_radius (B : Bearings D.toCarrier (thickening δ K))
    (hδ : δ ≤ r) (hr : 0 < r) (ht : r < t) (hR : t ≤ D.R) :
    ∃ z ∈ D.exterior (thickening r K), ∃ x ∈ K, ∃ y ∈ K,
      dist z x < t ∧ dist z y < t ∧ 0 ≤ B.gap (f x) (f y) z := by
  have hw : thickening r K ⊆ thickening 1 K :=
    thickening_mono (by linarith [D.radius_small, D.radius_unit, D.pos]) _
  have hc := D.closed hw isOpen_thickening
  have hs : D.exterior (thickening r K) ⊆ (thickening δ K)ᶜ :=
    D.sub.trans (compl_subset_compl.mpr (thickening_mono hδ K))
  have hcov (z) (hz : z ∈ frontier (D.exterior (thickening r K))) :
      ∃ x ∈ K, z ∈ ball x t := by
    have hcl := D.frontier_subset hw isOpen_thickening hz
    exact mem_thickening_iff.mp (cthickening_subset_thickening' (hr.trans ht) ht K
      (closure_thickening_subset_cthickening _ _ hcl))
  obtain ⟨z, hz, x, hx, y, hy, hx', hy', hg⟩ := D.obstruction B hc (D.cobounded hw) hs
    (fun _ _ ↦ isOpen_ball) (fun _ _ ↦ ball_subset_ball hR) hcov
  exact ⟨z, hc.frontier_subset hz, x, hx, y, hy, mem_ball.mp hx', mem_ball.mp hy', hg⟩

/-- Lifts on the complement of an arbitrary small positive thickening. -/
theorem at_scale (hδ : 0 < δ) (hR : δ ≤ D.R) :
    Nonempty (Bearings D.toCarrier (thickening δ K)) :=
  bearings D.toCarrier isOpen_thickening (preconnected_thickening D.conn hδ)
    (self_subset_thickening hδ K)
    (thickening_mono (by linarith [D.radius_small, D.radius_unit, D.pos]) _)

end Displacement

end TopologyByExample.PlanarLipschitz
