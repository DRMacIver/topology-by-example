/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FrontierArea
public import TopologyByExample.Theorems.PlanarLipschitz.Divergence
import Mathlib.Tactic.Linarith

/-!
# Fixed points for nonseparating continua of finite frontier length

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- It is enough that the frontier alone have finite length. The continuum
itself may have interior of positive area. -/
theorem fixed_of_frontier_length (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hl : μH[1] (frontier K) ≠ ∞) :
    ∃ x ∈ K, f x = x := by
  obtain ⟨x, hx⟩ := hc.nonempty
  by_cases he : f x = x
  · exact ⟨x, hx, he⟩
  have ht : 0 < dist (f x) x / 2 := half_pos (dist_pos.mpr he)
  refine fixed_of_linear_area hk hc ho hf hm
    (M := 9 * Real.pi * (μH[1] : Measure ℂ).real (frontier K)) ?_
  apply Eventually.frequently
  filter_upwards [Ioc_mem_nhdsGT ht] with δ hδ
  exact area_of_frontier_length hk hc ho (hm hx) hx hδ.1 (by linarith [hδ.2]) hl

end TopologyByExample.PlanarLipschitz
