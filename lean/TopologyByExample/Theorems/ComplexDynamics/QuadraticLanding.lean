/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodTwo
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExteriors
import TopologyByExample.Theorems.PlaneTopology.ExpandingExteriors
import TopologyByExample.Theorems.PlaneTopology.FrontierTorhorst

/-!
# Landing for expanding quadratics

An expanding quadratic with bounded critical orbit has locally
connected filled Julia set and Julia set. As concrete instances we
obtain whole neighbourhoods of the power map and the basilica.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {c : ℂ}

/-- A connected filled Julia set is locally connected exactly when its
boundary is locally connected. -/
theorem locallyConnectedSpace_filledJuliaSet_iff (hc : c ∈ mandelbrotSet) :
    LocallyConnectedSpace (filledJuliaSet c) ↔ LocallyConnectedSpace (juliaSet c) :=
  locallyConnectedSpace_iff_frontier_of_isPreconnected_compl (isCompact_filledJuliaSet c)
    (isConnected_filledJuliaSet_of_mem hc).isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Local connectedness for an expanding quadratic with bounded critical orbit. -/
theorem IsExpandingQuadratic.locallyConnectedSpace_filledJuliaSet
    (h : IsExpandingQuadratic c) (hc : c ∈ mandelbrotSet) :
    LocallyConnectedSpace (filledJuliaSet c) := by
  obtain ⟨n, hn, he⟩ := h
  exact locallyConnectedSpace_of_exterior_expansion (isCompact_filledJuliaSet c)
    (continuous_quadraticPotential_right c) (fun _ ↦ mem_filledJuliaSet_iff_potential_nonpos)
    one_pos (isCompact_sublevel_quadraticPotential c 1) (differentiableOn_quadraticExteriorMap hc)
    (bijOn_quadraticExteriorMap hc) (tendsto_quadraticExteriorMap c)
    (fun _ ↦ quadraticPotential_exteriorMap hc)
    ((differentiable_quadraticMap c).iterate n) (d := 2 ^ n) (one_lt_pow₀ one_lt_two hn.ne')
    (fun _ hw ↦ iterate_quadraticExteriorMap hc hw n) he

/-- Local connectedness of the corresponding Julia set. -/
theorem IsExpandingQuadratic.locallyConnectedSpace_juliaSet
    (h : IsExpandingQuadratic c) (hc : c ∈ mandelbrotSet) :
    LocallyConnectedSpace (juliaSet c) :=
  (locallyConnectedSpace_filledJuliaSet_iff hc).mp (h.locallyConnectedSpace_filledJuliaSet hc)

/-- All parameters in the open quarter disc have locally connected Julia set. -/
theorem locallyConnectedSpace_juliaSet_of_norm_lt_quarter (hc : ‖c‖ < 1 / 4) :
    LocallyConnectedSpace (juliaSet c) :=
  (isExpandingQuadratic_of_norm_lt_quarter hc).locallyConnectedSpace_juliaSet
    (closedBall_quarter_subset_mandelbrotSet (mem_closedBall_zero_iff.mpr hc.le))

/-- A closed disc about the period two centre has locally connected Julia sets. -/
theorem locallyConnectedSpace_juliaSet_near_neg_one (hc : ‖c + 1‖ ≤ 1 / 100) :
    LocallyConnectedSpace (juliaSet c) :=
  (isExpandingQuadratic_near_neg_one hc).locallyConnectedSpace_juliaSet
    (mem_mandelbrotSet_near_neg_one hc)

/-- The basilica is locally connected. -/
theorem locallyConnectedSpace_juliaSet_neg_one : LocallyConnectedSpace (juliaSet (-1)) :=
  locallyConnectedSpace_juliaSet_near_neg_one (by norm_num)

/-- The filled basilica is locally connected. -/
theorem locallyConnectedSpace_filledJuliaSet_neg_one :
    LocallyConnectedSpace (filledJuliaSet (-1)) :=
  (locallyConnectedSpace_filledJuliaSet_iff
    (mem_mandelbrotSet_near_neg_one (by norm_num))).mpr locallyConnectedSpace_juliaSet_neg_one

end TopologyByExample
