/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCharts
import TopologyByExample.Theorems.PlaneTopology.FrontierTrace
import TopologyByExample.Theorems.PlaneTopology.FrontierFilling

/-!
# Multiplier coordinates up to the unit circle

A holomorphic parametrisation by exact attracting multipliers
is automatically injective. If it extends continuously to the circle,
the image of the circle lies on the Mandelbrot boundary. This also
applies at a parameter where the exact period drops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric MLC MLC.FinOrb MLC.Quad MLC.SatRoot

namespace TopologyByExample

variable {p : ℕ} [NeZero p] {ψ : ℂ → ℂ}

/-- To construct a multiplier chart one need only identify the exact
periodic points and compute their multipliers. Uniqueness of the
attracting cycle then gives injectivity. -/
theorem multChart_of_exact (hd : DifferentiableOn ℂ ψ (ball 0 1))
    (h : ∀ l ∈ ball (0 : ℂ) 1, ∃ z, IsCycle (ψ l) p z l) :
    MultChart p ψ where
  diff := hd
  inj := by
    intro l hl m hm he
    obtain ⟨z, hz⟩ := h l hl
    obtain ⟨w, hw⟩ := h m hm
    rw [he] at hz
    exact (attracting_cyc hz hw (mem_ball_zero_iff.mp hl) (mem_ball_zero_iff.mp hm)).2
  mult := by
    intro l hl
    obtain ⟨z, hz⟩ := h l hl
    obtain ⟨B, _, hb, _⟩ := cycle_of_isCycle hz
    exact ⟨B, hb⟩

/-- The image of a multiplier chart is the interior component of its centre. -/
theorem multChart_image (h : MultChart p ψ) :
    ψ '' ball 0 1 = connectedComponentIn (interior mandelbrotSet) (ψ 0) :=
  (multChart_component h (mem_image_of_mem _ (mem_ball_self zero_lt_one))).1

/-- A multiplier chart continuous on the closed disc maps the circle onto
the boundary of its component. -/
theorem image_sphere_multChart (h : MultChart p ψ) (hc : ContinuousOn ψ (closedBall 0 1)) :
    ψ '' sphere 0 1 = frontier (connectedComponentIn (interior mandelbrotSet) (ψ 0)) := by
  rw [← multChart_image h]
  exact image_sphere_eq_frontier_image_of_continuousOn_closedBall
    h.diff h.inj hc (fun _ _ ↦ rfl)

/-- A continuous extension to the circle lands on the parameter frontier. -/
theorem mapsTo_frontier_multChart (h : MultChart p ψ) (hc : ContinuousOn ψ (closedBall 0 1)) :
    MapsTo ψ (sphere 0 1) (frontier mandelbrotSet) := by
  apply mapsTo_iff_image_subset.mpr
  rw [image_sphere_multChart h hc]
  exact (frontier_connectedComponentIn_subset_frontier _ _).trans frontier_interior_subset

end TopologyByExample
