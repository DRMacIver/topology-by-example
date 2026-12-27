/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczAccumulation
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczInterior
import TopologyByExample.Theorems.ResidualCircle

/-!
# Generic parameters on the Mandelbrot boundary

For a dense Gδ set of boundary parameters, the filled Julia set
has empty interior. We can also simultaneously exclude every
parameter with finite postcritical set and any prescribed countable
set of further exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.MandelbrotBoundary

/-- The subspace form of density of Misiurewicz parameters. -/
theorem dense_misiurewicz :
    Dense {c : MandelbrotBoundary | c.val ∈ quadraticMisiurewiczSet} := by
  intro c
  rw [closure_subtype]
  have hc : c.val ∈ closure quadraticMisiurewiczSet := by
    rw [closure_quadraticMisiurewiczSet]
    exact c.property
  apply closure_mono _ hc
  intro b hb
  exact ⟨⟨b, quadraticMisiurewiczSet_subset_frontier hb⟩,
    hb, rfl⟩

/-- A dense Gδ set of boundary parameters has no bounded Fatou component. -/
theorem residual_empty_interior :
    ∀ᶠ c : MandelbrotBoundary in residual _, interior (filledJuliaSet c) = ∅ := by
  apply residual_of_dense_Gδ (isGδ_empty_interior_filledJuliaSet.preimage
    (continuous_subtypeVal : Continuous (Subtype.val : MandelbrotBoundary → ℂ)))
  exact dense_misiurewicz.mono fun _ h ↦ interior_filledJuliaSet_eq_empty_of_misiurewicz h

/-- Generically the Julia set is equal to its filled Julia set. -/
theorem residual_juliaSet_eq_filledJuliaSet :
    ∀ᶠ c : MandelbrotBoundary in residual _, juliaSet c = filledJuliaSet c := by
  filter_upwards [residual_empty_interior] with c hc
  rw [juliaSet, frontier, (isCompact_filledJuliaSet c).isClosed.closure_eq, hc, sdiff_empty]

/-- Countably many exceptional parameters can be avoided simultaneously. -/
theorem residual_notMem_of_countable {S : Set ℂ} (hs : S.Countable) :
    ∀ᶠ c : MandelbrotBoundary in residual _, c.val ∉ S := by
  have := connectedSpace
  have := nontrivial
  exact compl_mem_residual_of_preconnected (hs.preimage
    (f := (Subtype.val : MandelbrotBoundary → ℂ)) Subtype.val_injective)

/-- A generic critical orbit on the boundary never repeats. -/
theorem residual_injective_orbit :
    ∀ᶠ c : MandelbrotBoundary in residual _,
      Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0) :=
  (residual_notMem_of_countable countable_finite_quadraticPostcriticalSet).mono
    fun _ h ↦ not_not.mp (mt finite_quadraticPostcriticalSet_iff.mpr h)

end TopologyByExample.MandelbrotBoundary
