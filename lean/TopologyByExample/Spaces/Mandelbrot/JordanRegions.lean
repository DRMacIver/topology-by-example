/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotSet
public import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# The Jordan domains in the parameter plane

Inside the Mandelbrot set, each open component has a Jordan frontier.
We can mark any interior parameter and use one change of coordinates
on the whole plane for the domain, its frontier and its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample.MandelbrotInterior

/-- Every interior component of the Mandelbrot set is an ambient disc.
The chosen interior parameter corresponds to the origin. -/
theorem homeomorph_marked_component {c : ℂ} (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    ∃ e : ℂ ≃ₜ ℂ, e 0 = c ∧ e '' sphere 0 1 = frontier U ∧
      e '' ball 0 1 = U ∧ e '' closedBall 0 1 = closure U := by
  have := locallyConnectedSpace_mandelbrotSet
  exact exists_homeomorph_image_ball_component_interior isCompact_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected hc

/-- The boundary of each component is a Jordan curve in the Mandelbrot boundary. -/
theorem isJordanCurve_frontier_component {c : ℂ} (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    TauCeti.IsJordanCurve (frontier U) ∧ frontier U ⊆ frontier mandelbrotSet := by
  obtain ⟨e, -, h, -⟩ := homeomorph_marked_component hc
  refine ⟨h ▸ (TauCeti.isJordanCurve_sphere _ zero_lt_one).image_homeomorph e, ?_⟩
  exact (frontier_connectedComponentIn_subset_frontier _ _).trans frontier_interior_subset

end TopologyByExample.MandelbrotInterior
