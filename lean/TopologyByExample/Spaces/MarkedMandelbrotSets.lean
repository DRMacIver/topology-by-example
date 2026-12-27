/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedActions
public import TopologyByExample.Spaces.Mandelbrot.MarkedContinuity
public import TopologyByExample.Spaces.Mandelbrot.MarkedHomology
public import TopologyByExample.Theorems.ComplexDynamics.MarkedLevels
public import TopologyByExample.Theorems.ComplexDynamics.MarkedRecurrence
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRecovery
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHomology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSeparation
public import TopologyByExample.Theorems.CompactPlaneDimension
public import TopologyByExample.Theorems.PlaneTopology.ComplexSubspaces
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.ThinPlaneSets

/-!
# Marked Mandelbrot sets and their frontiers

The two families share a connectedness criterion, a Cantor
criterion and a homogeneity criterion. Their dimensions differ
whenever there is interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {z : ℂ}

/-- A marked set with nonempty interior is not totally disconnected. -/
theorem not_isTotallyDisconnected_markedMandelbrotSet_of_interior
    (hi : (interior (markedMandelbrotSet z)).Nonempty) :
    ¬IsTotallyDisconnected (markedMandelbrotSet z) :=
  fun ht ↦ hi.ne_empty (interior_eq_empty_of_isTotallyDisconnected ht)

/-- A totally disconnected marked set must come from a nonzero mark. -/
theorem ne_zero_of_isTotallyDisconnected_markedMandelbrotSet
    (ht : IsTotallyDisconnected (markedMandelbrotSet z)) : z ≠ 0 := by
  rintro rfl
  exact not_isTotallyDisconnected_markedMandelbrotSet_of_interior
    ⟨0, zero_mem_interior_mandelbrotSet⟩ ht

/-- The marked set has Cantor topology exactly when it is totally disconnected. -/
theorem homeomorph_cantor_markedMandelbrotSet_iff :
    Nonempty (markedMandelbrotSet z ≃ₜ (ℕ → Bool)) ↔
      IsTotallyDisconnected (markedMandelbrotSet z) := by
  refine ⟨fun ⟨e⟩ ↦ totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace, ?_⟩
  exact fun ht ↦ homeomorph_cantor_quadraticSectionLocus (differentiable_const z)
    (isCompact_markedMandelbrotSet z) (nonempty_markedMandelbrotSet z)
    (fun A h ↦ ht A (h.trans inter_subset_right))

/-- In the totally disconnected case the set and its frontier are identical. -/
theorem frontier_markedMandelbrotSet_eq_of_isTotallyDisconnected
    (ht : IsTotallyDisconnected (markedMandelbrotSet z)) :
    frontier (markedMandelbrotSet z) = markedMandelbrotSet z := by
  rw [frontier, (isClosed_markedMandelbrotSet _).closure_eq,
    interior_eq_empty_of_isTotallyDisconnected ht, sdiff_empty]

/-- The frontier is Cantor exactly when the marked set is. -/
theorem homeomorph_cantor_frontier_markedMandelbrotSet_iff :
    Nonempty (frontier (markedMandelbrotSet z) ≃ₜ (ℕ → Bool)) ↔
      IsTotallyDisconnected (markedMandelbrotSet z) := by
  refine ⟨fun ⟨e⟩ ↦ isTotallyDisconnected_frontier_markedMandelbrotSet_iff.mp
    (totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace), fun ht ↦ ?_⟩
  rw [frontier_markedMandelbrotSet_eq_of_isTotallyDisconnected ht]
  exact homeomorph_cantor_markedMandelbrotSet_iff.mpr ht

/-- Characterisation of dimension at most one for marked sets. -/
theorem dimAtMostOneSpace_markedMandelbrotSet_iff :
    DimAtMostOneSpace (markedMandelbrotSet z) ↔ interior (markedMandelbrotSet z) = ∅ :=
  dimAtMostOneSpace_iff_interior_eq_empty (isCompact_markedMandelbrotSet z)

/-- Marked boundaries always have dimension at most one. -/
theorem dimAtMostOneSpace_frontier_markedMandelbrotSet (z : ℂ) :
    DimAtMostOneSpace (frontier (markedMandelbrotSet z)) :=
  dimAtMostOneSpace_frontier (isCompact_markedMandelbrotSet z)

/-- The conditions for connectedness and preconnectedness agree. -/
theorem preconnectedSpace_markedMandelbrotSet_iff :
    PreconnectedSpace (markedMandelbrotSet z) ↔ z = 0 := by
  rw [← isPreconnected_iff_preconnectedSpace, ← isConnected_markedMandelbrotSet_iff]
  exact ⟨fun h ↦ ⟨nonempty_markedMandelbrotSet z, h⟩, IsConnected.isPreconnected⟩

/-- The same equivalence on the marked frontier. -/
theorem preconnectedSpace_frontier_markedMandelbrotSet_iff :
    PreconnectedSpace (frontier (markedMandelbrotSet z)) ↔ z = 0 := by
  rw [← isPreconnected_iff_preconnectedSpace, ← isConnected_frontier_markedMandelbrotSet_iff]
  exact ⟨fun h ↦ ⟨nonempty_frontier_markedMandelbrotSet z, h⟩, IsConnected.isPreconnected⟩

/-- The mark one gives a disconnected parameter set with interior. -/
theorem nonempty_interior_markedMandelbrotSet_one :
    (interior (markedMandelbrotSet 1)).Nonempty :=
  nonempty_interior_markedMandelbrotSet_of_norm_le_one norm_one.le

/-- The mark two gives a Cantor parameter set. -/
theorem isTotallyDisconnected_markedMandelbrotSet_two :
    IsTotallyDisconnected (markedMandelbrotSet 2) :=
  isTotallyDisconnected_markedMandelbrotSet (by norm_num)

end TopologyByExample
