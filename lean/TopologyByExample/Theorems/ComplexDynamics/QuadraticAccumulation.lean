/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCentres
public import TopologyByExample.Theorems.ComponentAccumulation
import MLC.CriticalPolynomials
import Mathlib.Topology.DiscreteSubset

/-!
# Accumulation of periodic centres

The critical return polynomials give only finitely many centres up
to any prescribed period. Stability forces a common return time in
each component of the interior. It follows that every accumulation
point is on the boundary, and that centres approaching the boundary
must visit infinitely many components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-- Positive critical return times give finite parameter sets. -/
theorem finite_quadratic_returns {p : ℕ} (hp : 0 < p) :
    {c | IsPeriodicPt (quadraticMap c) p 0}.Finite :=
  MLC.MilS.centers_finite hp

/-- Bounding the exact period gives only finitely many centres. -/
theorem finite_quadraticCentres_of_period_le (n : ℕ) :
    {c ∈ quadraticCentres | minimalPeriod (quadraticMap c) 0 ≤ n}.Finite := by
  have h : (⋃ p ∈ Ioc 0 n, {c | IsPeriodicPt (quadraticMap c) p 0}).Finite :=
    (finite_Ioc 0 n).biUnion fun _ hp ↦ finite_quadratic_returns hp.1
  refine h.subset ?_
  rintro c ⟨⟨p, hp, hh⟩, hle⟩
  exact mem_iUnion₂.mpr ⟨_, ⟨hh.minimalPeriod_pos hp, hle⟩, isPeriodicPt_minimalPeriod _ _⟩

/-- Each interior component contains at most finitely many centres. -/
theorem finite_quadraticCentres_inter_component (c : ℂ) :
    (quadraticCentres ∩ connectedComponentIn (interior mandelbrotSet) c).Finite := by
  let U := connectedComponentIn (interior mandelbrotSet) c
  rcases (quadraticCentres ∩ U).eq_empty_or_nonempty with hem | ⟨a, ⟨p, hp, ha⟩, hau⟩
  · change (quadraticCentres ∩ U).Finite
    rw [hem]
    exact finite_empty
  have hu : U ⊆ mandelbrotSet := (connectedComponentIn_subset _ _).trans interior_subset
  refine (finite_quadratic_returns hp).subset ?_
  rintro b ⟨⟨q, hq, hb⟩, hbu⟩
  exact isPeriodicPt_of_quadratic_domain isOpen_interior.connectedComponentIn
    isPreconnected_connectedComponentIn hu hau hbu hp ha hq hb

/-- Centres have no accumulation points off the parameter boundary. -/
theorem derivedSet_quadraticCentres_subset_frontier :
    derivedSet quadraticCentres ⊆ frontier mandelbrotSet :=
  derivedSet_subset_frontier_of_finite_inter
    (quadraticCentres_subset_interior.trans interior_subset)
    (fun c _ ↦ finite_quadraticCentres_inter_component c)

/-- The centres form a discrete subset of the plane. -/
theorem isDiscrete_quadraticCentres : IsDiscrete quadraticCentres :=
  isDiscrete_iff_discreteTopology.mpr <| discreteTopology_of_noAccPts fun _ hc h ↦
    (derivedSet_quadraticCentres_subset_frontier h).2 (quadraticCentres_subset_interior hc)

/-- The derived set of the centres is the entire boundary. -/
theorem derivedSet_quadraticCentres_of_schottky (hS : MLC.Near.Schottky) :
    derivedSet quadraticCentres = frontier mandelbrotSet :=
  derivedSet_eq_frontier_of_finite_inter quadraticCentres_subset_interior
    (fun c _ ↦ finite_quadraticCentres_inter_component c)
    (frontier_subset_closure_quadraticCentres_of_schottky hS)

/-- Each neighbourhood of a boundary parameter contains centres of
arbitrarily large exact period. -/
theorem exists_centre_of_mem_frontier_of_schottky (hS : MLC.Near.Schottky) {c : ℂ}
    (hc : c ∈ frontier mandelbrotSet) {V : Set ℂ} (hv : V ∈ 𝓝 c) (n : ℕ) :
    ∃ y ∈ quadraticCentres ∩ V, n < minimalPeriod (quadraticMap y) 0 := by
  rw [← derivedSet_quadraticCentres_of_schottky hS] at hc
  exact exists_lt_of_mem_derivedSet finite_quadraticCentres_of_period_le hc hv n

/-- Infinitely many distinct interior components have a centre in a
given neighbourhood of any boundary parameter. -/
theorem infinite_components_of_mem_frontier_of_schottky (hS : MLC.Near.Schottky) {c : ℂ}
    (hc : c ∈ frontier mandelbrotSet) {V : Set ℂ} (hv : V ∈ 𝓝 c) :
    (connectedComponentIn (interior mandelbrotSet) '' (quadraticCentres ∩ V)).Infinite := by
  rw [← derivedSet_quadraticCentres_of_schottky hS] at hc
  exact infinite_components_of_mem_derivedSet quadraticCentres_subset_interior
    (fun c _ ↦ finite_quadraticCentres_inter_component c) hc hv

end TopologyByExample
