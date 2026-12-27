/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCycles
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttraction
import TopologyByExample.Theorems.OpenSections
import TauCetiPlane.Analysis.Complex.Conformal.ImageSimplyConnected

/-!
# Global multiplier coordinates

A holomorphic section of the multiplier over the unit disc has
open image. The attracting limit on the component containing
its centre gives a holomorphic left inverse on that component.
This is a retraction onto the image of the section, so the
section fills the entire component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter Metric MLC MLC.Quad MLC.SatRoot

namespace TopologyByExample

variable {p : ℕ} [NeZero p] {ψ : ℂ → ℂ}

/-- The image of an inverse multiplier chart is open. -/
theorem isOpen_image_multChart (h : MultChart p ψ) : IsOpen (ψ '' ball 0 1) :=
  TauCeti.isOpen_image_of_differentiableOn_of_injOn isOpen_ball h.diff h.inj

/-- A chart consists of attracting parameters and lies inside
the Mandelbrot set. -/
theorem image_multChart_subset (h : MultChart p ψ) :
    ψ '' ball 0 1 ⊆ quadraticAttractors ∩ interior mandelbrotSet := by
  have hs : ψ '' ball 0 1 ⊆ quadraticAttractors := by
    rintro _ ⟨l, hl, rfl⟩
    obtain ⟨B, hB⟩ := h.mult l hl
    exact mem_quadraticAttractors_iff.mpr
      ⟨_, _, _, isCycle_of_cycle B 0, by rw [hB]; exact mem_ball_zero_iff.mp hl⟩
  exact subset_inter hs
    (interior_maximal (hs.trans quadraticAttractors_subset_mandelbrotSet)
      (isOpen_image_multChart h))

/-- At multiplier zero the critical point has exactly the period
of the chart. -/
theorem minimalPeriod_multChart_zero (h : MultChart p ψ) :
    minimalPeriod (quadraticMap (ψ 0)) 0 = p := by
  obtain ⟨B, hB⟩ := h.mult 0 (mem_ball_self zero_lt_one)
  obtain ⟨i, hi⟩ := (cycle_mult_eq_zero_iff B).mp hB
  have he := (isCycle_of_cycle B i).per
  rwa [hi] at he

/-- The chart is a global holomorphic coordinate on the component
of any of its points. The inverse is the multiplier of an attracting
orbit of exact period `p`. -/
theorem multChart_component (h : MultChart p ψ) {c : ℂ} (hc : c ∈ ψ '' ball 0 1) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    ψ '' ball 0 1 = U ∧ ∃ m : ℂ → ℂ, DifferentiableOn ℂ m U ∧ MapsTo m U (ball 0 1) ∧
      LeftInvOn m ψ (ball 0 1) ∧ LeftInvOn ψ m U := by
  let U := connectedComponentIn (interior mandelbrotSet) c
  have hu : IsPreconnected U := isPreconnected_connectedComponentIn
  have hi : ψ '' ball 0 1 ⊆ interior mandelbrotSet := (image_multChart_subset h).trans
    inter_subset_right
  have hv : ψ '' ball 0 1 ⊆ U := ((convex_ball _ _).isPreconnected.image _
    h.diff.continuousOn).subset_connectedComponentIn hc hi
  have hp := NeZero.pos p
  have hper : IsPeriodicPt (quadraticMap (ψ 0)) p 0 := by
    rw [← minimalPeriod_multChart_zero h]
    exact isPeriodicPt_minimalPeriod _ _
  obtain ⟨g, hg, _, _, hat⟩ := exists_attracting_limit_of_centre
    isOpen_interior.connectedComponentIn hu
    ((connectedComponentIn_subset _ _).trans interior_subset)
    (hv (mem_image_of_mem ψ (mem_ball_self zero_lt_one))) hp hper
  let m := fun a ↦ quadraticSlope a (g a) (g a) p
  have hm : DifferentiableOn ℂ m U := differentiableOn_quadraticSlope hg p
  have hmd (a) : deriv ((quadraticMap a)^[p]) (g a) = m a :=
    (hasDerivAt_quadraticSlope a (g a) p).deriv
  have hmap : MapsTo m U (ball 0 1) := fun a ha ↦
    mem_ball_zero_iff.mpr ((hmd a) ▸ (hat a ha).2)
  have hleft : LeftInvOn m ψ (ball 0 1) := by
    intro l hl
    obtain ⟨B, hB⟩ := h.mult l hl
    have hb : ‖B.mult‖ < 1 := by rw [hB]; exact mem_ball_zero_iff.mp hl
    obtain ⟨h1, h2⟩ := hat (ψ l) (hv (mem_image_of_mem _ hl))
    exact (hmd _).symm.trans ((deriv_eq_of_attracting_cycle B hb h1 h2).trans hB)
  have hfull := image_eq_of_open_section hu (nonempty_ball.mpr zero_lt_one)
    hm.continuousOn h.diff.continuousOn hmap (image_subset_iff.mp hv) hleft
    (isOpen_image_multChart h)
  exact ⟨hfull.1, m, hm, hmap, hleft, hfull.2⟩

end TopologyByExample
