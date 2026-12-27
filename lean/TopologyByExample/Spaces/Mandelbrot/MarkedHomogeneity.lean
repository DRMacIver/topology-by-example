/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedQuotients
public import TopologyByExample.Theorems.ComplexDynamics.MarkedSemicontinuity
public import TopologyByExample.Theorems.HomogeneousComponents
import TopologyByExample.Spaces.Mandelbrot.Cuts

/-!
# Homogeneity of marked parameter sets and their boundaries

The critical mark is ruled out by cut points. For every other
mark a point outside the Mandelbrot set gives a singleton
component. Thus homogeneity singles out the Cantor spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {z : ℂ} {S : Set ℂ}

/-- A marked locus and each of its subspaces containing the frontier
have singleton components for every nonzero mark. -/
theorem exists_singleton_component_of_markedMandelbrotSet (hz : z ≠ 0)
    (ha : frontier (markedMandelbrotSet z) ⊆ S) (hb : S ⊆ markedMandelbrotSet z) :
    ∃ x : S, (connectedComponent x).Subsingleton := by
  obtain ⟨c, hc, hm⟩ := exists_exterior_frontier_markedMandelbrotSet hz
  let x : S := ⟨c, ha hc⟩
  refine ⟨x, Set.subsingleton_of_image Subtype.val_injective _ ?_⟩
  rw [← connectedComponentIn_eq_image (ha hc)]
  rcases (connectedComponentIn S c).subsingleton_or_nontrivial with h | h
  · exact h
  exact (hm (subset_mandelbrotSet_of_quadraticSectionLocus (differentiable_const z)
    isPreconnected_connectedComponentIn h ((connectedComponentIn_subset _ _).trans hb)
    (mem_connectedComponentIn (ha hc)))).elim

/-- Homogeneity detects total disconnectedness in the marked family. -/
theorem homogeneousSpace_markedMandelbrotSet_iff :
    HomogeneousSpace (markedMandelbrotSet z) ↔ IsTotallyDisconnected (markedMandelbrotSet z) := by
  have := nontrivial_of_nonempty_perfect_subset (nonempty_markedMandelbrotSet z)
    (perfect_markedMandelbrotSet z)
  have := isCompact_iff_compactSpace.mp (isCompact_markedMandelbrotSet z)
  rw [← totallyDisconnectedSpace_subtype_iff]
  apply homogeneousSpace_iff_of_cutPoint_or_component
    (not_hasIsolatedPoint_of_perfect_subset (perfect_markedMandelbrotSet z))
  rcases eq_or_ne z 0 with rfl | hz
  · exact Or.inl MandelbrotSet.hasCutPoint
  exact Or.inr (exists_singleton_component_of_markedMandelbrotSet hz
    (isClosed_markedMandelbrotSet z).frontier_subset Subset.rfl)

/-- The frontier is homogeneous precisely in the same cases. -/
theorem homogeneousSpace_frontier_markedMandelbrotSet_iff :
    HomogeneousSpace (frontier (markedMandelbrotSet z)) ↔
      IsTotallyDisconnected (markedMandelbrotSet z) := by
  have := nontrivial_of_nonempty_perfect_subset (nonempty_frontier_markedMandelbrotSet z)
    (perfect_frontier_markedMandelbrotSet z)
  have := isCompact_iff_compactSpace.mp ((isCompact_markedMandelbrotSet z).of_isClosed_subset
    isClosed_frontier (isClosed_markedMandelbrotSet z).frontier_subset)
  rw [← isTotallyDisconnected_frontier_markedMandelbrotSet_iff,
    ← totallyDisconnectedSpace_subtype_iff]
  apply homogeneousSpace_iff_of_cutPoint_or_component
    (not_hasIsolatedPoint_of_perfect_subset (perfect_frontier_markedMandelbrotSet z))
  rcases eq_or_ne z 0 with rfl | hz
  · exact Or.inl MandelbrotBoundary.hasCutPoint
  exact Or.inr (exists_singleton_component_of_markedMandelbrotSet hz Subset.rfl
    (isClosed_markedMandelbrotSet z).frontier_subset)

end TopologyByExample
