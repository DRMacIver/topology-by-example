/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBulbs
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHigherCycles
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFixedBasin
import TopologyByExample.Theorems.PlaneTopology.FullPlaneDomains
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Recognising the main cardioid from the interior of the filled Julia set

Among the quadratics with an attracting cycle, those with just one
interior component of the filled set are exactly the ones on the
open main cardioid. Every other such interior consists of countably
many disjoint plane domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Bornology

namespace TopologyByExample

variable {c : ℂ}

/-- The open main cardioid consists exactly of the parameters with
an attracting fixed point. -/
theorem mem_mainCardioid_iff :
    c ∈ mainCardioidMap '' ball 0 1 ↔
      ∃ z, quadraticMap c z = z ∧ ‖deriv (quadraticMap c) z‖ < 1 := by
  constructor
  · rintro ⟨l, hl, rfl⟩
    have h := isCycle_mainCardioidMap l
    refine ⟨l / 2, h.fix, ?_⟩
    exact (congrArg norm h.mult).trans_lt (mem_ball_zero_iff.mp hl)
  · rintro ⟨z, hz, hd⟩
    refine ⟨2 * z, mem_ball_zero_iff.mpr ?_, ?_⟩
    · rwa [(hasDerivAt_quadraticMap _ _).deriv] at hd
    · change z ^ 2 + c = z at hz
      change 2 * z / 2 - (2 * z) ^ 2 / 4 = c
      linear_combination -hz

/-- The cardioid is contained in the attracting locus. -/
theorem mainCardioid_subset_quadraticAttractors :
    mainCardioidMap '' ball 0 1 ⊆ quadraticAttractors :=
  (image_multChart_subset multChart_mainCardioidMap).trans inter_subset_left

/-- For a parameter with an attracting cycle, there is precisely one
bounded Fatou component if and only if the parameter is on the open
main cardioid. -/
theorem isPreconnected_interior_filledJuliaSet_iff_mainCardioid
    (hc : c ∈ quadraticAttractors) :
    IsPreconnected (interior (filledJuliaSet c)) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  rw [mem_mainCardioid_iff]
  constructor
  · intro hi
    obtain ⟨n, hn, z, hz, hd⟩ := hc
    have h := isFixedPt_of_isPreconnected_interior_filledJuliaSet hi hn hz hd
    refine ⟨z, h, ?_⟩
    have he := HasDerivAt.iterate z ((differentiable_quadraticMap c) z).hasDerivAt h n
    rw [he.deriv, norm_pow] at hd
    exact lt_of_not_ge fun hge ↦ hd.not_ge (one_le_pow₀ hge)
  · rintro ⟨z, hz, hd⟩
    exact (connected_interior_filledJuliaSet_of_attracting_fixed hz hd).1.isPreconnected

/-- Attracting parameters off the main cardioid have infinitely many
bounded Fatou components. -/
theorem infinite_connectedComponents_interior_filledJuliaSet (hc : c ∈ quadraticAttractors)
    (hn : c ∉ mainCardioidMap '' ball 0 1) :
    Infinite (ConnectedComponents (interior (filledJuliaSet c))) := by
  by_contra! h
  exact hn ((isPreconnected_interior_filledJuliaSet_iff_mainCardioid hc).mp
    isPreconnected_interior_filledJuliaSet_of_finite)

/-- On the open main cardioid there is a single bounded Fatou component,
homeomorphic to the plane. -/
theorem homeomorph_interior_filledJuliaSet_mainCardioid
    (hc : c ∈ mainCardioidMap '' ball 0 1) : Nonempty (interior (filledJuliaSet c) ≃ₜ ℂ) := by
  obtain ⟨z, hz, hd⟩ := mem_mainCardioid_iff.mp hc
  exact homeomorph_complex_of_open_full isOpen_interior
    (connected_interior_filledJuliaSet_of_attracting_fixed hz hd).1
    (filledHull_interior_filledJuliaSet c).subset

end TopologyByExample
