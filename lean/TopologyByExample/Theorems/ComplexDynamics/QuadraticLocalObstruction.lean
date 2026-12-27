/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity
import TopologyByExample.Theorems.BackwardLocalConnectivity
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLanding
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion

/-!
# Local connectedness on patches of quadratic Julia sets

Every backward orbit of a Julia point is dense in the Julia set.
Consequently even one locally connected subset with relative interior
forces local connectedness of the entire Julia set. The corresponding
test for the filled Julia set needs the relative interior to contain
a boundary point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {c : ℂ}

private theorem juliaSet_subset_closure_backward_of_ne_zero (hc : c ≠ 0) (y : ℂ) :
    juliaSet c ⊆ closure (backwardSaturation (quadraticMap c) {y}) :=
  frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isClosed
    (nontrivial_backwardSaturation_singleton_iff.mpr (Or.inl hc))

/-- One locally connected patch suffices for local connectedness
throughout the Julia set. -/
theorem locallyConnectedSpace_juliaSet_of_patch {A : Set (juliaSet c)}
    [LocallyConnectedSpace A] (ha : (interior A).Nonempty) :
    LocallyConnectedSpace (juliaSet c) := by
  by_cases hc : c = 0
  · subst c
    exact locallyConnectedSpace_juliaSet_of_norm_lt_quarter (by simp)
  obtain ⟨x, hx⟩ := ha
  exact locallyConnectedSpace_of_interior_of_backwardSaturation (continuous_quadraticMap c)
    (isOpenMap_quadraticMap c) (Set.ext fun _ ↦ quadraticMap_mem_juliaSet_iff) hx
    (fun y _ ↦ juliaSet_subset_closure_backward_of_ne_zero hc y x.property)

/-- If the Julia set is not locally connected then every locally
connected subset has empty relative interior. -/
theorem interior_eq_empty_of_locallyConnected_juliaSubset
    (hc : ¬ LocallyConnectedSpace (juliaSet c)) (A : Set (juliaSet c))
    [LocallyConnectedSpace A] : interior A = ∅ :=
  not_nonempty_iff_eq_empty.mp fun ha ↦ hc (locallyConnectedSpace_juliaSet_of_patch ha)

/-- A locally connected patch of the filled set at any Julia point
forces local connectedness of the entire filled set. -/
theorem locallyConnectedSpace_filledJuliaSet_of_patch {A : Set (filledJuliaSet c)}
    [LocallyConnectedSpace A] {x : filledJuliaSet c} (hx : x ∈ interior A)
    (hj : x.val ∈ juliaSet c) : LocallyConnectedSpace (filledJuliaSet c) := by
  by_cases hc : c = 0
  · subst c
    exact (locallyConnectedSpace_filledJuliaSet_iff_juliaSet 0).mpr
      (locallyConnectedSpace_juliaSet_of_norm_lt_quarter (by simp))
  exact locallyConnectedSpace_of_interior_of_backwardSaturation (continuous_quadraticMap c)
    (isOpenMap_quadraticMap c) (Set.ext fun _ ↦ quadraticMap_mem_filledJuliaSet_iff) hx
    (fun y _ ↦ juliaSet_subset_closure_backward_of_ne_zero hc y hj)

/-- On a non-locally connected filled Julia set, the relative interior
of each locally connected subset is contained in the ordinary interior. -/
theorem interior_subset_interior_of_locallyConnected_filledJuliaSubset
    (hc : ¬ LocallyConnectedSpace (filledJuliaSet c)) (A : Set (filledJuliaSet c))
    [LocallyConnectedSpace A] : Subtype.val '' interior A ⊆ interior (filledJuliaSet c) := by
  rintro _ ⟨x, hx, rfl⟩
  by_contra he
  exact hc (locallyConnectedSpace_filledJuliaSet_of_patch hx ⟨subset_closure x.property, he⟩)

end TopologyByExample
