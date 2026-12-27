/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.StableBoundedOrbits
import TopologyByExample.Theorems.ExpandingDerivatives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-!
# Stability inside an expanding Julia set

Expansion of a single iterate makes boundedness stable at all
interior points of the filled Julia set. In particular a parameter
with expansion cannot lie on the Mandelbrot boundary. This implication
uses only the open mapping and expansion properties of the polynomial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- For an expanding quadratic every interior point of the filled set
keeps a bounded orbit under perturbations of both parameter and point. -/
theorem IsExpandingQuadratic.mem_interior_family (hc : IsExpandingQuadratic c)
    (hz : z ∈ interior (filledJuliaSet c)) :
    (c, z) ∈ interior {p : ℂ × ℂ | p.2 ∈ filledJuliaSet p.1} := by
  obtain ⟨n, hn, he⟩ := hc
  have hf : Continuous (uncurry quadraticMap) :=
    (continuous_snd.pow 2).add continuous_fst
  have ho (k : ℕ) : IsOpenMap ((quadraticMap c)^[k]) := by
    induction k with
    | zero => exact IsOpenMap.id
    | succ k ih => exact ih.comp (isOpenMap_quadraticMap c)
  refine mem_interior_boundedOrbitSet_family_of_expansion hf (ho n) hn
    (isCompact_filledJuliaSet c) hz ?_
  intro x hx
  have hd := ((differentiable_quadraticMap c).iterate n).analyticAt x
  obtain ⟨U, hu, hxu, h⟩ := exists_dist_mul_lt_of_hasStrictDerivAt
    hd.hasStrictDerivAt (he x hx)
  exact ⟨U, hu, hxu, by simpa only [mul_one] using h⟩

/-- In an expanding Julia set there is no critical point. -/
theorem IsExpandingQuadratic.zero_notMem_juliaSet (hc : IsExpandingQuadratic c) :
    0 ∉ juliaSet c := by
  obtain ⟨n, hn, he⟩ := hc
  intro h
  have ht := he 0 h
  rw [(hasDerivAt_quadraticSlope c 0 n).deriv, quadraticSlope_zero c hn, norm_zero] at ht
  exact one_pos.not_gt ht

/-- For expanding quadratics, boundedness of the critical orbit is
stable under small changes to the parameter. -/
theorem IsExpandingQuadratic.mem_interior (hc : IsExpandingQuadratic c)
    (hm : c ∈ mandelbrotSet) : c ∈ interior mandelbrotSet := by
  have h₀ : 0 ∈ interior (filledJuliaSet c) := by
    by_contra hn
    exact hc.zero_notMem_juliaSet ⟨subset_closure hm, hn⟩
  have hf : Continuous (fun d : ℂ ↦ (d, (0 : ℂ))) := continuous_id.prodMk continuous_const
  exact interior_maximal (preimage_mono interior_subset)
    (isOpen_interior.preimage hf) (hc.mem_interior_family h₀)

/-- On the Mandelbrot boundary there is no expanding iterate. -/
theorem not_isExpandingQuadratic_of_mem_frontier (hc : c ∈ frontier mandelbrotSet) :
    ¬IsExpandingQuadratic c :=
  fun he ↦ hc.2 (he.mem_interior (isCompact_mandelbrotSet.isClosed.frontier_subset hc))

end TopologyByExample
