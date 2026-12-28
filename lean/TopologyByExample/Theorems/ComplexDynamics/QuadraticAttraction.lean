/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultipliers
import TopologyByExample.Theorems.AttractingLimits

/-!
# Attraction throughout a component

Near a centre, taking every `p`th term of the critical orbit
gives a convergent sequence by contraction. Vitali's theorem
propagates convergence, and the maximum principle propagates
attraction. These steps need no global description of the
components of the Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function TauCeti

namespace TopologyByExample

variable {c a : ℂ} {p : ℕ} {U : Set ℂ}

/-- On a domain of bounded critical orbits containing a centre, the
iterates taken at multiples of a critical period converge locally
uniformly to a holomorphic branch of attracting periodic points. -/
theorem exists_attracting_limit_of_centre (ho : IsOpen U) (hu : IsPreconnected U)
    (hm : U ⊆ mandelbrotSet) (ha : a ∈ U) (hp : 0 < p)
    (hpa : IsPeriodicPt (quadraticMap a) p 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧
      TendstoLocallyUniformlyOn (fun n c ↦ ((quadraticMap c)^[p])^[n] 0) g atTop U ∧
      g a = 0 ∧ ∀ c ∈ U, IsPeriodicPt (quadraticMap c) p (g c) ∧
        ‖deriv ((quadraticMap c)^[p]) (g c)‖ < 1 := by
  obtain ⟨g, hg, ht⟩ := vitali_of_eventually_tendsto_iterate (f := quadraticMap)
    (x := fun _ ↦ 0) ho hu ha
    (fun n ↦ (differentiable_quadraticMap_parameter 0 n).differentiableOn)
    (isLocallyBoundedOn_of_forall_norm_le (C := 2)
      fun n _ hz ↦ mem_mandelbrotSet_iff.mp (hm hz) n)
    (eventually_tendsto_quadratic_return hp hpa)
  have hga : g a = 0 := tendsto_nhds_unique (ht.tendsto_at ha)
    (tendsto_const_nhds.congr (fun n ↦ (iterate_fixed hpa n).symm))
  have hne : ∀ c ∈ U ∩ {c | Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0)},
      ∀ n : ℕ, ((quadraticMap c)^[p])^[n + 1] 0 ≠ ((quadraticMap c)^[p])^[n] 0 := by
    rintro c ⟨_, hc⟩ n he
    rw [← iterate_mul, ← iterate_mul] at he
    exact (Nat.mul_lt_mul_of_pos_left (Nat.lt_succ_self n) hp).ne' (hc he)
  have hd (c : ℂ) (_ : c ∈ U) := hasDerivAt_quadraticSlope c (g c) p
  have hat := norm_lt_one_of_tendsto_iterate_of_dense (f := fun c ↦ (quadraticMap c)^[p])
    (x := fun _ ↦ 0) (g := g) (m := fun c ↦ quadraticSlope c (g c) (g c) p)
    ho hu ha dense_injective_quadraticOrbit hne (fun _ h ↦ ht.tendsto_at h) hd
    (differentiableOn_quadraticSlope hg p) (by
      rw [hga, quadraticSlope_zero a hp, norm_zero]
      exact zero_lt_one)
  refine ⟨g, hg, ht, hga, fun c hc ↦ ⟨?_, ?_⟩⟩
  · exact isFixedPt_of_tendsto_iterate (ht.tendsto_at hc) (hd c hc).continuousAt
  · rw [(hd c hc).deriv]
    exact hat c hc

/-- Any connected open region inside the Mandelbrot set with a centre
consists entirely of parameters with an attracting periodic orbit. -/
theorem subset_quadraticAttractors_of_centre (ho : IsOpen U) (hu : IsPreconnected U)
    (hm : U ⊆ mandelbrotSet) (ha : a ∈ U) (hac : a ∈ quadraticCentres) :
    U ⊆ quadraticAttractors := by
  obtain ⟨p, hp, hpa⟩ := hac
  obtain ⟨g, _, _, _, h⟩ := exists_attracting_limit_of_centre ho hu hm ha hp hpa
  exact fun c hc ↦ ⟨p, hp, g c, (h c hc).1, (h c hc).2⟩

/-- A component of the interior with at least one centre is hyperbolic. -/
theorem component_subset_quadraticAttractors
    (ha : a ∈ connectedComponentIn (interior mandelbrotSet) c) (hac : a ∈ quadraticCentres) :
    connectedComponentIn (interior mandelbrotSet) c ⊆ quadraticAttractors := by
  rw [connectedComponentIn_eq ha]
  exact subset_quadraticAttractors_of_centre isOpen_interior.connectedComponentIn
    isPreconnected_connectedComponentIn ((connectedComponentIn_subset _ _).trans interior_subset)
    (mem_connectedComponentIn (quadraticCentres_subset_interior hac)) hac

end TopologyByExample
