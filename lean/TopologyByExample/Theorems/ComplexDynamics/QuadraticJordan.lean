/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanFrontier
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticQuarterLanding
import TopologyByExample.Theorems.OmittedDiscs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import Mathlib.Tactic.NormNum

/-!
# Quadratic Julia sets that are circles

In a quadratic dynamical plane, suppose a connected invariant
open region contains the critical value and is bounded. The region's
backward saturation is connected and approaches the entire Julia set.
Local connectivity of the filled set then implies that its boundary
is a Jordan curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- A connected bounded invariant neighbourhood of the critical value
rules out cut points once the filled Julia set is locally connected. -/
theorem isJordanCurve_juliaSet_of_trap
    [LocallyConnectedSpace (filledJuliaSet c)] {U : Set ℂ} (ho : IsOpen U)
    (hb : IsBounded U) (hp : IsPreconnected U)
    (hu : c ∈ U) (hm : MapsTo (quadraticMap c) U U) : IsJordanCurve (juliaSet c) := by
  have hsub : U ⊆ filledJuliaSet c := subset_boundedOrbitSet hb hm
  have hc := mem_mandelbrotSet_iff_self.mpr (hsub hu)
  have hconn := isConnected_backwardSaturation (isOpenMap_quadraticMap c)
    (isClosedMap_quadraticMap c) hp (fun n ↦ hm.iterate n hu)
    (by rw [preimage_quadraticMap_self]; exact isPreconnected_singleton)
  refine isJordanCurve_frontier_of_frontier_subset_closure (isCompact_filledJuliaSet c)
    (isConnected_filledJuliaSet_of_mem hc).isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected (nontrivial_filledJuliaSet c)
    hconn.isPreconnected ?_ ?_
  · exact interior_maximal (backwardSaturation_subset_boundedOrbitSet hsub)
      (isOpen_backwardSaturation (continuous_quadraticMap c) ho)
  · exact frontier_subset_closure_backwardSaturation_of_open (differentiable_quadraticMap c)
      (isCompact_filledJuliaSet c).isClosed ho ⟨_, hu⟩

/-- The Julia set is a topological circle for every parameter in the
closed quarter disc, including the cauliflower at its right endpoint. -/
theorem isJordanCurve_juliaSet_of_norm_le_quarter
    (hc : ‖c‖ ≤ 1 / 4) : IsJordanCurve (juliaSet c) := by
  have := locallyConnectedSpace_filledJuliaSet_of_norm_le_quarter hc
  refine isJordanCurve_juliaSet_of_trap (U := ball 0 (1 / 2)) isOpen_ball isBounded_ball
    (convex_ball _ _).isPreconnected (mem_ball_zero_iff.mpr (by linarith)) ?_
  intro z hz
  rw [mem_ball_zero_iff] at hz ⊢
  apply lt_of_le_of_lt (norm_add_le (z ^ 2) c)
  rw [norm_pow]
  nlinarith [norm_nonneg z]

end TopologyByExample
