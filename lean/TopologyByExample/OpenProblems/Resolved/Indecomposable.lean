/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.Theorems.PolishSpacesPseudoArcBase

/-!
# Repeated closed sets in the definition of strong Cantor manifolds

The catalogue's definition of a strong Cantor manifold with respect to a class of spaces considers
sequences `F 0, F 1, …` of proper closed sets covering `X` and the union `D` of the intersections
`F i ∩ F j` over all pairs of different indices. If two proper closed sets cover `X`, let the
sequence alternate between them. Then `D = X`. For a connected space this is a union of one
component, so no nondegenerate continuum satisfies the condition for the class of spaces with
countably many components. We apply this to the pseudo-arc.

Repetitions are not essential, since each of the two sets can be enlarged by a point in
infinitely many ways. The argument says nothing about the version of the question in which each single intersection
`F i ∩ F j` is required to have countably many components.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.AlternatingCover

open QagtPartQ1

/-- A nondegenerate connected Hausdorff space is not a strong Cantor manifold with respect to the
class of spaces with at most countably many components, in the catalogue's formulation. -/
theorem not_isStrongCantorManifoldFor (X : Type) [TopologicalSpace X] [T2Space X] [Nontrivial X]
    [ConnectedSpace X] :
    ¬ IsStrongCantorManifoldFor (fun Y tY => @HasAtMostCountablyManyComponents Y tY) X := by
  rintro ⟨-, -, h⟩
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
  let F : ℕ → Set X := fun n ↦ if n % 2 = 0 then Uᶜ else Vᶜ
  have hcov : ∀ z : X, z ∈ Uᶜ ∨ z ∈ Vᶜ := fun z ↦ by
    by_contra hcon
    push Not at hcon
    exact disjoint_left.1 hd (not_not.1 hcon.1) (not_not.1 hcon.2)
  have hD : (⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    simp only [mem_iUnion]
    rcases hcov z with hz | hz
    · exact ⟨0, 2, by norm_num, hz, hz⟩
    · exact ⟨1, 3, by norm_num, hz, hz⟩
  refine h ⟨F, fun n ↦ ?_, eq_univ_of_forall fun z ↦ ?_, ?_⟩
  · by_cases hn : n % 2 = 0
    · simp only [F, hn, ↓reduceIte]
      exact ⟨hU.isClosed_compl, fun he ↦ (he ▸ mem_univ x : x ∈ Uᶜ) hx⟩
    · simp only [F, hn, ↓reduceIte]
      exact ⟨hV.isClosed_compl, fun he ↦ (he ▸ mem_univ y : y ∈ Vᶜ) hy⟩
  · rcases hcov z with hz | hz
    · exact mem_iUnion.2 ⟨0, hz⟩
    · exact mem_iUnion.2 ⟨1, hz⟩
  · refine ⟨{univ}, countable_singleton _, fun K hK ↦ ?_, sUnion_singleton _⟩
    rw [mem_singleton_iff.1 hK]
    have hconn : IsConnected (⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j) := hD ▸ isConnected_univ
    exact connectedSpace_iff_univ.1 (isConnected_iff_connectedSpace.1 hconn)

/-- The pseudo-arc refutes the catalogue's formulation of the question whether indecomposable
continua are strong Cantor manifolds with respect to spaces with countably many components. -/
theorem op3656 : ¬ TodorovValovIndecomposableContinuumIsStrongCantorCountableCompManifold := by
  intro h
  refine not_isStrongCantorManifoldFor PseudoArcConstruction.Space
    (h PseudoArcConstruction.Space
      ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, ?_⟩)
  rintro ⟨-, A, B, hA, hAc, hAu, hB, hBc, hBu, hAB⟩
  rcases PolishSpaces.pseudoArc_indecomposable A B hA hAc.isPreconnected hB
    hBc.isPreconnected hAB with h | h
  · exact hAu h
  · exact hBu h

end TopologyByExample.OpenProblems.Resolved.AlternatingCover
