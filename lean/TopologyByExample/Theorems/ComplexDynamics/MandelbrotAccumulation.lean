/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAccumulation
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky

/-!
# How centres accumulate on the Mandelbrot boundary

Periodic critical parameters accumulate precisely on the frontier.
More strongly, infinitely many interior components have centres in
every neighbourhood of any parameter on the frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-- The Mandelbrot set is regular closed. -/
theorem closure_interior_mandelbrotSet : closure (interior mandelbrotSet) = mandelbrotSet :=
  closure_interior_mandelbrotSet_of_schottky plane_schottky

/-- The accumulation points of the centres are exactly the boundary parameters. -/
theorem derivedSet_quadraticCentres : derivedSet quadraticCentres = frontier mandelbrotSet :=
  derivedSet_quadraticCentres_of_schottky plane_schottky

/-- Centres of arbitrarily large period accumulate at every boundary parameter. -/
theorem exists_centre_of_mem_frontier_mandelbrotSet {c : ℂ} (hc : c ∈ frontier mandelbrotSet)
    {V : Set ℂ} (hv : V ∈ 𝓝 c) (n : ℕ) :
    ∃ y ∈ quadraticCentres ∩ V, n < minimalPeriod (quadraticMap y) 0 :=
  exists_centre_of_mem_frontier_of_schottky plane_schottky hc hv n

/-- Each neighbourhood of a boundary parameter meets infinitely many
distinct interior components, at their centres. -/
theorem infinite_components_of_mem_frontier_mandelbrotSet {c : ℂ}
    (hc : c ∈ frontier mandelbrotSet) {V : Set ℂ} (hv : V ∈ 𝓝 c) :
    (connectedComponentIn (interior mandelbrotSet) '' (quadraticCentres ∩ V)).Infinite :=
  infinite_components_of_mem_frontier_of_schottky plane_schottky hc hv

end TopologyByExample
