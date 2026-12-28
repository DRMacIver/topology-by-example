/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior
import TopologyByExample.Theorems.PlaneTopology.FrontierExterior
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExteriors
import TopologyByExample.Theorems.PullbackRays

/-!
# Local connectedness at strictly preperiodic parameters

The potential gives a compact set containing all external rays at
logarithmic radius at most one. The power relation and shrinking of
connected inverse images give uniform radial limits on the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {c : ℂ}

/-- The filled Julia set of a quadratic with strictly preperiodic
critical point is locally connected. -/
theorem locallyConnectedSpace_filledJuliaSet_of_misiurewicz
    (hc : c ∈ quadraticMisiurewiczSet) : LocallyConnectedSpace (filledJuliaSet c) := by
  have hm := quadraticMisiurewiczSet_subset_mandelbrotSet hc
  have hd := differentiableOn_quadraticExteriorMap hm
  have hb := bijOn_quadraticExteriorMap hm
  obtain ⟨r, hr, h⟩ := exists_shrinkingPreimagesOn_of_misiurewicz hc
    (isCompact_sublevel_quadraticPotential c 1)
  refine (locallyConnectedSpace_iff_tendstoUniformlyOn_radial_exterior
    (isCompact_filledJuliaSet c) hd hb.injOn hb.image_eq (tendsto_quadraticExteriorMap c)).mpr
    (h.exists_tendstoUniformlyOn_radial hr hd.continuousOn (d := 2) one_lt_two
      (fun w hw ↦ ?_) one_pos fun _ hw ht ↦ (quadraticPotential_exteriorMap hm hw).trans_le ht)
  simpa using iterate_quadraticExteriorMap hm hw 1

/-- The Julia set itself is locally connected for every Misiurewicz parameter. -/
theorem locallyConnectedSpace_juliaSet_of_misiurewicz
    (hc : c ∈ quadraticMisiurewiczSet) : LocallyConnectedSpace (juliaSet c) := by
  rw [juliaSet_eq_filledJuliaSet_of_misiurewicz hc]
  exact locallyConnectedSpace_filledJuliaSet_of_misiurewicz hc

end TopologyByExample
