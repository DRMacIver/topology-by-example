/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Sigmoid
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.Theorems.CompletelyMetrizableUnion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.SingularFibers`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Graph.lean
section _Consolidated_001

/-!
# A one-dimensional graph over a compact totally disconnected space

Give the coordinates of complete Erdős space their product topology. Adjoining the
norm recovers the original topology, so after compressing the norm this gives a
one-dimensional Gδ graph with at most one point over each coordinate sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CompleteErdos Solutions.TbeOp1242

private def normGraph (x : CompleteErdos) : (ℕ → coordinates) × ℝ :=
  (fun n ↦ ⟨x.val n, x.property n⟩, ‖x.val‖)

private theorem normGraph_embedding : IsEmbedding normGraph := by
  have he : IsEmbedding (fun x : ℕ → coordinates ↦ fun n ↦ (x n).val) :=
    IsEmbedding.piMap (fun _ : ℕ ↦ IsEmbedding.subtypeVal)
  apply (he.prodMap (IsEmbedding.id (X := ℝ))).of_comp_iff.mp
  exact HilbertNormGraph.isEmbedding_graph.comp IsEmbedding.subtypeVal

/-- A one-dimensional Gδ subset of a product of a totally disconnected compact
metric space and the interval, meeting each vertical fiber at most once. -/
theorem exists_graph :
    ∃ (C : Type) (_ : TopologicalSpace C),
      CompactSpace C ∧ MetrizableSpace C ∧ TotallyDisconnectedSpace C ∧
      ∃ G : Set (C × unitInterval), IsGδ G ∧
        (∀ c t s, (c, t) ∈ G → (c, s) ∈ G → t = s) ∧
        CoveringDimLe 1 G ∧ ¬ CoveringDimLe 0 G := by
  have : CompactSpace coordinates := isCompact_iff_compactSpace.mp isCompact_coordinates
  have : ZeroDimensionalSpace coordinates := countable_coordinates.zeroDimensionalSpace
  let f := Prod.map id unitInterval.sigmoid ∘ normGraph
  have hf : IsEmbedding f := (IsEmbedding.id.prodMap isEmbedding_sigmoid).comp normGraph_embedding
  refine ⟨ℕ → coordinates, inferInstance, inferInstance, inferInstance, inferInstance,
    range f, isGδ_range_of_isEmbedding hf, ?_, ?_, ?_⟩
  · rintro c t s ⟨x, hx⟩ ⟨y, hy⟩
    have h : x = y := by
      have he := (congrArg Prod.fst hx).trans (congrArg Prod.fst hy).symm
      exact Subtype.ext (lp.ext (funext fun n ↦ congrArg (fun z ↦ (z n).val) he))
    subst y
    exact congrArg Prod.snd (hx.symm.trans hy)
  · have : DimAtMostOneSpace CompleteErdos :=
      PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one
    exact coveringDimLe_of_homeomorph hf.toHomeomorph
      (coveringDimLe_of_coveringDimLe_shrink DimAtMostOneSpace.out)
  · intro h
    exact not_zeroDimensionalSpace (zeroDimensionalSpace_of_largeInductiveDimLe_zero
      (largeInductiveDimLe_zero_of_coveringDimLe_zero (coveringDimLe_of_homeomorph
        hf.toHomeomorph.symm h)))

end TopologyByExample.OpenProblems.SingularFibers

end
end _Consolidated_001
