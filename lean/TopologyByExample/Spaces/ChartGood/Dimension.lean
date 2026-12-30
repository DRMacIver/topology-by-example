/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Factor
public import TopologyByExample.Theorems.ChartGood.FactorDimension
public import TopologyByExample.Theorems.ChartGood.OrderedPieces
public import TopologyByExample.Spaces.ChartGood.Boundary
public import TopologyByExample.Theorems.ChartDimension.Euclidean
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.FinCases

/-!
# Sharp dimension bounds for the long surface

The plane factorization controls covering dimension. A different
argument covers the strip and the edge by three zero-dimensional
subspaces and joins corresponding pieces across the closed edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

open ChartDimension PolishSpaces

/-- Every plane stage contains a square closed in the whole surface. -/
theorem square (D : StageData) :
    ∃ f : unitInterval × unitInterval → D.Space, IsClosedEmbedding f := by
  have he : IsEmbedding (Prod.map (Subtype.val : unitInterval → ℝ)
      (Subtype.val : unitInterval → ℝ)) := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hi := (D.unionData.isOpenEmbedding_inclusion zero).isEmbedding.comp
    ((D.planeChart zero).symm.isEmbedding.comp he)
  exact ⟨_, hi.continuous.isClosedEmbedding hi.injective⟩

/-- The square prevents dimension at most one. -/
theorem not_one (D : StageData) : ¬ DimAtMostOneSpace D.Space := by
  intro h
  obtain ⟨_, hf⟩ := square D
  exact not_dimAtMostOneSpace_unitInterval_sq (dimAtMostOneSpace_of_isClosedEmbedding hf)

/-- Two zero-dimensional pieces cannot cover even the square. -/
theorem not_two (D : StageData) : ¬ Pieces D.Space 2 := by
  intro h
  obtain ⟨_, hf⟩ := square D
  obtain ⟨S, hs, hc⟩ := h.pull hf.isEmbedding
  exact not_dimAtMostOneSpace_unitInterval_sq ⟨dimension_of_pieces S hs hc⟩

/-- Local second countability comes from the plane stages. -/
theorem locals (D : StageData) : LocallySecondCountableSpace D.Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := D.locallyEuclidean x
  exact ⟨U, ho.mem_nhds hx, e.isInducing.secondCountableTopology⟩

include H

/-- The edge is a closed Gδ. -/
theorem Model.boundary_closed : IsClosed (boundary D) ∧ IsGδ (boundary D) := by
  rw [boundary_eq]
  exact ⟨isClosed_singleton.preimage H.vertical, isClosed_singleton.isGδ.preimage H.vertical⟩

/-- The plane factorization yields covering dimension at most two. -/
theorem Model.dimension [NormalSpace D.Space] : CoveringDimLe D.Space 2 := by
  refine dimension_of_factor.{0, 0} fun m f hf ↦ ?_
  obtain ⟨p, q, hp, hq, he⟩ := H.factor hf isClosed_diagonal.isGδ
  exact ⟨ℝ × ℝ, inferInstance, (euclidean _root_.Homeomorph.finTwoArrow.symm.isEmbedding).1,
    q, f ∘ p, hq, hf.comp hp.continuous, he, range_comp_subset_range _ _⟩

/-- A matching cover by three zero-dimensional subspaces. -/
theorem Model.three : Pieces D.Space 3 := by
  have := locals D
  refine Pieces.join H.boundary_closed.1 H.boundary_closed.2 ?_ ?_
  · obtain ⟨A, ha, hb⟩ := H.boundary_pieces
    refine ⟨![A, Aᶜ, A], fun i ↦ ?_, fun x ↦ ?_⟩
    · fin_cases i
      exacts [ha, hb, ha]
    by_cases hx : x ∈ A
    · exact ⟨0, hx⟩
    exact ⟨1, hx⟩
  rw [boundary, compl_compl]
  exact (ordered_pieces (X := OpenLongRay) (Y := Ioo (0 : ℝ) 1)).pull
    H.strip.isEmbedding.toHomeomorph.symm.isEmbedding

end TopologyByExample.ChartGood
