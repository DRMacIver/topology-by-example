/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCharts
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttraction

/-!
# Centres of the hyperbolic components

A chart contributes one centre, and the common return time
prevents the appearance of any other centre in the same component.
Consequently the existence of multiplier charts reduces the whole
interior classification to finding attracting parameters densely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function Metric MLC MLC.SatRoot MLC.Quad

namespace TopologyByExample

variable {c : ℂ}

/-- Each attracting parameter belongs to the image of a multiplier chart. -/
theorem exists_chart_of_mem_quadraticAttractors (hQ : Quad.Charts) (hc : c ∈ quadraticAttractors) :
    ∃ (p : ℕ) (_ : NeZero p) (ψ : ℂ → ℂ), MultChart p ψ ∧ c ∈ ψ '' ball 0 1 := by
  obtain ⟨p, z, m, h, hm⟩ := mem_quadraticAttractors_iff.mp hc
  have hi : NeZero p := ⟨h.pos.ne'⟩
  obtain ⟨B, _, he, _⟩ := cycle_of_isCycle h
  have hb : ‖B.mult‖ < 1 := by rwa [he]
  obtain ⟨ψ, hψ, hp⟩ := hQ p c B hb
  exact ⟨p, hi, ψ, hψ, B.mult, mem_ball_zero_iff.mpr hb, hp⟩

/-- An attracting parameter lies in the interior, and all parameters
in its interior component are attracting. -/
theorem component_attracting_of_attracting (hQ : Quad.Charts) (hc : c ∈ quadraticAttractors) :
    c ∈ interior mandelbrotSet ∧
      connectedComponentIn (interior mandelbrotSet) c ⊆ quadraticAttractors := by
  obtain ⟨p, hp, ψ, hψ, he⟩ := exists_chart_of_mem_quadraticAttractors hQ hc
  refine ⟨(image_multChart_subset hψ he).2, ?_⟩
  rw [← (multChart_component hψ he).1]
  exact (image_multChart_subset hψ).trans inter_subset_left

/-- A multiplier chart has precisely one centre. -/
theorem inter_quadraticCentres_multChart {p : ℕ} [NeZero p] {ψ : ℂ → ℂ}
    (hψ : MultChart p ψ) : ψ '' ball 0 1 ∩ quadraticCentres = {ψ 0} := by
  have hp := NeZero.pos p
  have hper : IsPeriodicPt (quadraticMap (ψ 0)) p 0 := by
    rw [← minimalPeriod_multChart_zero hψ]
    exact isPeriodicPt_minimalPeriod _ _
  have h0 := mem_image_of_mem ψ (mem_ball_self (x := (0 : ℂ)) zero_lt_one)
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨h0, p, hp, hper⟩)
  rintro _ ⟨⟨l, hl, rfl⟩, q, hq, hc⟩
  have hsub : ψ '' ball 0 1 ⊆ mandelbrotSet := (image_multChart_subset hψ).trans
    (inter_subset_right.trans interior_subset)
  have hlp := isPeriodicPt_of_quadratic_domain (isOpen_image_multChart hψ)
    ((convex_ball _ _).isPreconnected.image _ hψ.diff.continuousOn) hsub h0
    (mem_image_of_mem _ hl) hp hper hq hc
  obtain ⟨B, hB⟩ := hψ.mult l hl
  have hb : ‖B.mult‖ < 1 := by rw [hB]; exact mem_ball_zero_iff.mp hl
  have hd : deriv ((quadraticMap (ψ l))^[p]) 0 = 0 :=
    (hasDerivAt_quadraticSlope (ψ l) 0 p).deriv.trans (quadraticSlope_zero _ hp)
  have h := deriv_eq_of_attracting_cycle B hb hlp (by rw [hd, norm_zero]; exact zero_lt_one)
  exact congrArg ψ (hB.symm.trans (h.symm.trans hd))

/-- Each interior component that contains an attracting parameter
contains a unique centre. -/
theorem existsUnique_centre_of_attracting (hQ : Quad.Charts) (hc : c ∈ quadraticAttractors) :
    ∃! a, a ∈ connectedComponentIn (interior mandelbrotSet) c ∧ a ∈ quadraticCentres := by
  obtain ⟨p, hp, ψ, hψ, he⟩ := exists_chart_of_mem_quadraticAttractors hQ hc
  rw [← (multChart_component hψ he).1]
  change ∃! a, a ∈ ψ '' ball 0 1 ∩ quadraticCentres
  rw [inter_quadraticCentres_multChart hψ]
  exact ⟨ψ 0, rfl, fun _ h ↦ h⟩

/-- The interior is entirely attracting once attracting parameters
are dense there. It suffices to approximate points with injective
critical orbit. -/
theorem interior_eq_quadraticAttractors_of_approx (hQ : Quad.Charts)
    (hd : ∀ z ∈ interior mandelbrotSet, Injective (fun n : ℕ ↦ (quadraticMap z)^[n] 0) →
      z ∈ closure quadraticAttractors) : interior mandelbrotSet = quadraticAttractors := by
  refine Subset.antisymm ?_ fun _ hc ↦ (component_attracting_of_attracting hQ hc).1
  intro c hc
  have ho : IsOpen (connectedComponentIn (interior mandelbrotSet) c) :=
    isOpen_interior.connectedComponentIn
  obtain ⟨z, hi, hz⟩ := dense_injective_quadraticOrbit.exists_mem_open ho
    ⟨c, mem_connectedComponentIn hc⟩
  obtain ⟨a, ha, hat⟩ := mem_closure_iff_nhds.mp
    (hd z (connectedComponentIn_subset _ _ hz) hi) _ (ho.mem_nhds hz)
  apply (component_attracting_of_attracting hQ hat).2
  rw [← connectedComponentIn_eq ha]
  exact mem_connectedComponentIn hc

end TopologyByExample
