/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCremer
public import TopologyByExample.Spaces.Mandelbrot.JordanRegions
import TopologyByExample.Theorems.ComplexDynamics.AttractorComponents
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultiplierExtension
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import MLC.Main
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Cremer cycles along the boundaries of attracting components

Each component of the interior of the Mandelbrot set is an attracting
component. Its multiplier extends to a coordinate on the boundary,
where a residual set of parameters has an irrationally indifferent
periodic Julia point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Metric Set Topology

namespace TopologyByExample.MandelbrotInterior

variable {c : ℂ}

/-- Every interior component has a boundary parametrisation by a return
multiplier. The return time is fixed throughout the parametrisation. -/
theorem exists_homeomorph_multiplier (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    ∃ p : ℕ, 0 < p ∧ ∃ e : sphere (0 : ℂ) 1 ≃ₜ frontier U,
      ∀ μ, ∃ z, IsPeriodicPt (quadraticMap (e μ)) p z ∧
        deriv ((quadraticMap (e μ))^[p]) z = μ.val := by
  have ha : c ∈ quadraticAttractors := interior_mandelbrotSet_eq_quadraticAttractors ▸ hc
  obtain ⟨p, hp, ψ, hψ, h⟩ := exists_chart_of_mem_quadraticAttractors MLC.Fbr.base.charts ha
  exact ⟨p, NeZero.pos p, exists_homeomorph_multiplier_of_isJordanCurve hψ
    (multChart_component hψ h).1 (isJordanCurve_frontier_component hc).1⟩

/-- On the boundary of every interior component, a residual set of
parameters has a Cremer cycle. -/
theorem residual_cremer_frontier_component (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    {a : frontier U | a.val ∈ quadraticCremerSet} ∈ residual ↥(frontier U) := by
  obtain ⟨p, hp, e, he⟩ := exists_homeomorph_multiplier hc
  exact residual_quadraticCremerSet_of_homeomorph hp e he

/-- In particular every open arc of the boundary of an interior component
contains parameters with a Cremer cycle. -/
theorem dense_cremer_frontier_component (hc : c ∈ interior mandelbrotSet) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    Dense {a : frontier U | a.val ∈ quadraticCremerSet} := by
  have : CompactSpace (frontier (connectedComponentIn (interior mandelbrotSet) c)) :=
    isCompact_iff_compactSpace.mp (isJordanCurve_frontier_component hc).1.isCompact
  exact dense_of_mem_residual (residual_cremer_frontier_component hc)

end TopologyByExample.MandelbrotInterior
