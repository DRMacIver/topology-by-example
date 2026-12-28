/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.PlaneTopology.FullPlaneDomains
import TopologyByExample.Theorems.FiniteComponentMaps
import TopologyByExample.Theorems.AttractingOrbits
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# A trichotomy for interiors of filled Julia sets

The preimage of a simply connected domain is connected precisely
when it contains the critical value in its target. In a completely
invariant open set with finitely many components every component
has connected preimage. If the open set is full this leaves room
for at most one component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti

namespace TopologyByExample

variable {U : Set ℂ} {c : ℂ}

/-- Every component of a completely invariant full open set with
finitely many components must contain the same critical value. -/
theorem criticalValue_mem_component_of_finite (ho : IsOpen U) (hu : filledHull U ⊆ U)
    (hm : ∀ z, quadraticMap c z ∈ U ↔ z ∈ U) [Finite (ConnectedComponents U)]
    {x : ℂ} (hx : x ∈ U) : c ∈ connectedComponentIn U x := by
  have hs : SurjOn (quadraticMap c) U U := by
    intro z hz
    obtain ⟨a, rfl⟩ := surjective_quadraticMap c z
    exact ⟨a, (hm a).mp hz, rfl⟩
  have hsc := isSimplyConnected_of_filledHull_subset ho.connectedComponentIn
    (isConnected_connectedComponentIn_iff.mpr hx) (filledHull_connectedComponentIn hu hx).subset
  by_contra hc
  have hi := infinite_connectedComponents_of_preimage (continuous_quadraticMap c).continuousOn
    hs hm hx (not_isPreconnected_preimage_quadraticMap ho.connectedComponentIn hsc hc)
  exact _root_.not_finite (ConnectedComponents U)

/-- A completely invariant full open set with more than one component
has infinitely many components. -/
theorem isPreconnected_of_quadraticMap_of_finite (ho : IsOpen U) (hu : filledHull U ⊆ U)
    (hm : ∀ z, quadraticMap c z ∈ U ↔ z ∈ U) [Finite (ConnectedComponents U)] :
    IsPreconnected U := by
  have he : connectedComponentIn U c = U := by
    refine Subset.antisymm (connectedComponentIn_subset _ _) fun z hz ↦ ?_
    rw [← connectedComponentIn_eq (criticalValue_mem_component_of_finite ho hu hm hz)]
    exact mem_connectedComponentIn hz
  rw [← he]
  exact isPreconnected_connectedComponentIn

/-- Complete invariance of the interior of the filled set. -/
theorem quadraticMap_mem_interior_filledJuliaSet_iff {z : ℂ} :
    quadraticMap c z ∈ interior (filledJuliaSet c) ↔ z ∈ interior (filledJuliaSet c) :=
  map_mem_interior_boundedOrbitSet_iff (continuous_quadraticMap c) (isOpenMap_quadraticMap c)

/-- The interior of the filled set is full. -/
theorem filledHull_interior_filledJuliaSet (c : ℂ) :
    filledHull (interior (filledJuliaSet c)) = interior (filledJuliaSet c) :=
  filledHull_interior_eq_of_isPreconnected_compl (isCompact_filledJuliaSet c).isBounded
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Finitely many interior components means at most one. -/
theorem isPreconnected_interior_filledJuliaSet_of_finite
    [Finite (ConnectedComponents (interior (filledJuliaSet c)))] :
    IsPreconnected (interior (filledJuliaSet c)) :=
  isPreconnected_of_quadraticMap_of_finite isOpen_interior
    (filledHull_interior_filledJuliaSet c).subset
    (fun _ ↦ quadraticMap_mem_interior_filledJuliaSet_iff (c := c))

/-- The interior of any quadratic filled Julia set is empty, a plane,
or a countably infinite disjoint union of planes. -/
theorem trichotomy_interior_filledJuliaSet (c : ℂ) :
    interior (filledJuliaSet c) = ∅ ∨ Nonempty (interior (filledJuliaSet c) ≃ₜ ℂ) ∨
      Nonempty (interior (filledJuliaSet c) ≃ₜ ℕ × ℂ) := by
  rcases (interior (filledJuliaSet c)).eq_empty_or_nonempty with h | h
  · exact Or.inl h
  right
  cases _root_.finite_or_infinite (ConnectedComponents (interior (filledJuliaSet c))) with
  | inl hfin =>
    exact Or.inl (homeomorph_complex_of_open_full isOpen_interior
      ⟨h, isPreconnected_interior_filledJuliaSet_of_finite⟩
      (filledHull_interior_filledJuliaSet c).subset)
  | inr hinf =>
    exact Or.inr (homeomorph_nat_prod_complex_of_isPreconnected_compl
      (isCompact_filledJuliaSet c).isBounded (isConnected_compl_filledJuliaSet c).isPreconnected)

end TopologyByExample
