/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicRays
public import TopologyByExample.Theorems.PlaneTopology.ExteriorConjugacy
import TopologyByExample.Theorems.PlaneTopology.StrictSchwarz
import TopologyByExample.Theorems.PlaneTopology.JordanComponents
import TopologyByExample.Theorems.ComplexDynamics.QuadraticDomains
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected

/-!
# The exact Jordan locus of quadratic Julia sets

A Jordan Julia set has one external angle per point. Only angle
zero is fixed by doubling. Unless the two algebraic fixed points
coincide, one therefore lies in the interior of the filled Julia
set. This interior is connected and simply connected. Strict
Schwarz gives an attracting fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Metric Set TauCeti

namespace TopologyByExample

variable {c z : ℂ}

/-- For a Jordan Julia set the landing map conjugates angle
doubling to the quadratic polynomial. -/
theorem exists_homeomorph_juliaSet_of_isJordanCurve (hj : IsJordanCurve (juliaSet c)) :
    ∃ e : sphere (0 : ℂ) 1 ≃ₜ juliaSet c,
      (∀ w, (e w : ℂ) = rayLimit (quadraticExteriorMap c) w) ∧
      ∀ w v : sphere (0 : ℂ) 1, v.val = w.val ^ 2 → (e v : ℂ) = quadraticMap c (e w) := by
  have := hj.locallyConnectedSpace
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  have hc := mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet (c := c)
  have h := isExteriorChart_quadratic hc
  have hk := isCompact_filledJuliaSet c
  obtain ⟨e, he⟩ := h.exists_homeomorph_of_isJordanCurve hk
    (isConnected_compl_filledJuliaSet c).isPreconnected hj
  refine ⟨e, he, ?_⟩
  intro w v hv
  change (e v).val = quadraticMap c (e w).val
  rw [he, he, hv]
  exact h.map_rayLimit_pow hk two_pos
    (fun z hz ↦ by simpa using iterate_quadraticExteriorMap hc hz 1)
    w.property (continuous_quadraticMap c).continuousAt

/-- A Jordan Julia set contains only the fixed point of external angle zero. -/
theorem fixed_iff_eq_rayLimit_one_of_isJordanCurve (hj : IsJordanCurve (juliaSet c))
    (hz : z ∈ juliaSet c) :
    quadraticMap c z = z ↔ z = rayLimit (quadraticExteriorMap c) 1 := by
  have := hj.locallyConnectedSpace
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  have hc := mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet (c := c)
  exact (isExteriorChart_quadratic hc).fixed_iff_eq_rayLimit_one (isCompact_filledJuliaSet c)
    (isConnected_compl_filledJuliaSet c).isPreconnected hj (continuous_quadraticMap c)
    (fun z hz ↦ by simpa using iterate_quadraticExteriorMap hc hz 1) hz

/-- When the bounded Fatou set is connected, any fixed point in it
is attracting. -/
theorem norm_deriv_lt_one_of_preconnected_interior
    (hp : IsPreconnected (interior (filledJuliaSet c)))
    (hz : z ∈ interior (filledJuliaSet c)) (hf : quadraticMap c z = z) :
    ‖deriv (quadraticMap c) z‖ < 1 := by
  by_cases h₀ : z = 0
  · simp [h₀, (hasDerivAt_quadraticMap _ _).deriv]
  have hs := isSimplyConnected_of_filledHull_subset isOpen_interior ⟨⟨z, hz⟩, hp⟩
    (filledHull_interior_filledJuliaSet c).subset
  have hu : interior (filledJuliaSet c) ≠ univ :=
    fun h ↦ (isCompact_filledJuliaSet c).ne_univ (eq_univ_of_univ_subset
      (h.ge.trans interior_subset))
  apply norm_deriv_lt_one_of_not_injOn isOpen_interior hs hu
    (differentiable_quadraticMap c).differentiableOn
    (fun _ h ↦ quadraticMap_mem_interior_filledJuliaSet_iff.mpr h) hz hf
  have he : quadraticMap c (-z) = quadraticMap c z := by simp [quadraticMap, MLC.f]
  have hm : -z ∈ interior (filledJuliaSet c) :=
    quadraticMap_mem_interior_filledJuliaSet_iff.mp (by rwa [he, hf])
  exact fun hi ↦ h₀ (neg_eq_self.mp (hi hm hz he))

/-- For a Jordan Julia set other than at the double fixed point,
the other fixed point lies in the bounded Fatou domain. -/
theorem exists_fixed_interior_of_isJordanCurve (hj : IsJordanCurve (juliaSet c))
    (hc : c ≠ 1 / 4) :
    ∃ z ∈ interior (filledJuliaSet c), quadraticMap c z = z := by
  by_contra! hn
  have he (z) (hz : quadraticMap c z = z) : z = rayLimit (quadraticExteriorMap c) 1 := by
    have hk : z ∈ filledJuliaSet c := subset_boundedOrbitSet isBounded_singleton
      (mapsTo_singleton.mpr hz) (mem_singleton _)
    exact (fixed_iff_eq_rayLimit_one_of_isJordanCurve hj
      ⟨subset_closure hk, fun h ↦ hn z h hz⟩).mp hz
  obtain ⟨z, hz⟩ := exists_quadraticMap_fixed c
  have hw : quadraticMap c (1 - z) = 1 - z := by
    change z ^ 2 + c = z at hz
    change (1 - z) ^ 2 + c = 1 - z
    linear_combination hz
  have h := (he z hz).trans (he _ hw).symm
  apply hc
  change z ^ 2 + c = z at hz
  linear_combination hz - (2 * z - 1) / 4 * h

/-- A quadratic Julia set is a Jordan curve exactly on the open
main cardioid and at its cusp. -/
theorem isJordanCurve_juliaSet_iff_cardioid_or_cusp :
    IsJordanCurve (juliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 ∨ c = 1 / 4 := by
  constructor
  · intro h
    by_cases hc : c = 1 / 4
    · exact .inr hc
    obtain ⟨z, hz, hf⟩ := exists_fixed_interior_of_isJordanCurve h hc
    have hp := (connected_interior_of_isJordanCurve
      (isCompact_filledJuliaSet c) ⟨z, hz⟩ h).1.isPreconnected
    exact .inl (mem_mainCardioid_iff.mpr
      ⟨z, hf, norm_deriv_lt_one_of_preconnected_interior hp hz hf⟩)
  · rintro (hc | rfl)
    · exact (isJordanCurve_juliaSet_iff_mainCardioid
        (mainCardioid_subset_quadraticAttractors hc)).mpr hc
    · exact isJordanCurve_juliaSet_quarter

end TopologyByExample
