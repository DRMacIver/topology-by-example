/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDomains
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticJordan
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.PlaneTopology.JordanComponents
import TopologyByExample.Theorems.PlaneTopology.FilledComponents
import TopologyByExample.Theorems.AttractingOrbits
import TopologyByExample.Theorems.InverseAttractors
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# The immediate basin of an attracting fixed point

The interior component of an attracting fixed point must contain
the critical value. Otherwise an inverse branch through the fixed
point would preserve this component, despite being repelling. The
immediate basin now gives a connected trap and the Julia set is a
Jordan curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti

namespace TopologyByExample

variable {c z : ℂ}

/-- An attracting fixed point lies in the interior of the filled set. -/
theorem mem_interior_filledJuliaSet_of_attracting_fixed
    (hz : quadraticMap c z = z) (hd : ‖deriv (quadraticMap c) z‖ < 1) :
    z ∈ interior (filledJuliaSet c) :=
  mem_interior_boundedOrbitSet_of_attracting (continuous_quadraticMap c) one_pos hz
    ((differentiable_quadraticMap c) z).hasDerivAt hd

/-- The immediate basin of an attracting fixed point contains the
critical value. -/
theorem criticalValue_mem_component_of_attracting_fixed
    (hz : quadraticMap c z = z) (hd : ‖deriv (quadraticMap c) z‖ < 1) :
    c ∈ connectedComponentIn (interior (filledJuliaSet c)) z := by
  let U := connectedComponentIn (interior (filledJuliaSet c)) z
  have h := mem_interior_filledJuliaSet_of_attracting_fixed hz hd
  have hsub : U ⊆ interior (filledJuliaSet c) := connectedComponentIn_subset _ _
  have ho : IsOpen U := isOpen_interior.connectedComponentIn
  have hb := (isCompact_filledJuliaSet c).isBounded.subset (hsub.trans interior_subset)
  have hs := isSimplyConnected_of_filledHull_subset ho
    (isConnected_connectedComponentIn_iff.mpr h)
    (filledHull_connectedComponentIn (filledHull_interior_filledJuliaSet c).subset h).subset
  have hu : z ∈ U := mem_connectedComponentIn h
  by_contra hc
  obtain ⟨g, hg, he, hgz⟩ := exists_inverse_quadraticMap_at ho hs hc
    (z := z) (by rwa [hz])
  rw [hz] at hgz
  apply not_mapsTo_of_attracting_inverse hb (ho.mem_nhds hu)
    (differentiable_quadraticMap c z) hd hg he hgz
  apply mapsTo_iff_image_subset.mpr
  refine (isPreconnected_connectedComponentIn.image g hg.continuousOn).subset_connectedComponentIn
    ⟨z, hu, hgz⟩ ?_
  rintro _ ⟨x, hx, rfl⟩
  rw [← quadraticMap_mem_interior_filledJuliaSet_iff, he hx]
  exact hsub hx

/-- The Julia set is a Jordan curve throughout the fixed-point component. -/
theorem isJordanCurve_juliaSet_of_attracting_fixed
    (hz : quadraticMap c z = z) (hd : ‖deriv (quadraticMap c) z‖ < 1) :
    IsJordanCurve (juliaSet c) := by
  let U := connectedComponentIn (interior (filledJuliaSet c)) z
  have h := mem_interior_filledJuliaSet_of_attracting_fixed hz hd
  have hsub : U ⊆ interior (filledJuliaSet c) := connectedComponentIn_subset _ _
  have ho : IsOpen U := isOpen_interior.connectedComponentIn
  have hb := (isCompact_filledJuliaSet c).isBounded.subset (hsub.trans interior_subset)
  have hu : z ∈ U := mem_connectedComponentIn h
  have hc : c ∈ quadraticAttractors := ⟨1, one_pos, z, hz, hd⟩
  have := locallyConnectedSpace_filledJuliaSet_of_attracting hc
  refine isJordanCurve_juliaSet_of_trap ho hb isPreconnected_connectedComponentIn
    (criticalValue_mem_component_of_attracting_fixed hz hd) ?_
  apply mapsTo_iff_image_subset.mpr
  refine (isPreconnected_connectedComponentIn.image (quadraticMap c)
    (continuous_quadraticMap c).continuousOn).subset_connectedComponentIn ⟨z, hu, hz⟩ ?_
  rintro _ ⟨x, hx, rfl⟩
  exact quadraticMap_mem_interior_filledJuliaSet_iff.mpr (hsub hx)

/-- The interior is a single domain and its closure is the filled set. -/
theorem connected_interior_filledJuliaSet_of_attracting_fixed
    (hz : quadraticMap c z = z) (hd : ‖deriv (quadraticMap c) z‖ < 1) :
    IsConnected (interior (filledJuliaSet c)) ∧
      closure (interior (filledJuliaSet c)) = filledJuliaSet c :=
  connected_interior_of_isJordanCurve (isCompact_filledJuliaSet c)
    ⟨_, mem_interior_filledJuliaSet_of_attracting_fixed hz hd⟩
    (isJordanCurve_juliaSet_of_attracting_fixed hz hd)

end TopologyByExample
