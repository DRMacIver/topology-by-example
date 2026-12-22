/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.ErdosInfinityFixed
import TopologyByExample.Theorems.PolishSpacesOperators2
import TopologyByExample.Theorems.Consolidated.Sweep30Part04

/-!
# A Cantor family of punctiform connected Polish spaces

A cover by two zero-dimensional subspaces lifts along projection when the other
factor is zero-dimensional. This bounds the dimension of the product of Cantor
space with the complete Erdős dispersion space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.ErdosPunctiformProducts

open Solutions.Sweep30F1Witnesses Solutions.Sweep30F1Toolkit

private theorem liftPiece {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace Y] (s : Set X) [ZeroDimensionalSpace s] :
    ZeroDimensionalSpace (Prod.fst ⁻¹' s : Set (X × Y)) := by
  let f : (Prod.fst ⁻¹' s : Set (X × Y)) → s × Y :=
    fun x ↦ (⟨x.val.1, x.property⟩, x.val.2)
  have h : IsInducing (fun x : s × Y ↦ (x.1.val, x.2)) :=
    IsInducing.subtypeVal.prodMap IsInducing.id
  have hf : IsInducing f := h.of_comp_iff.mp IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing hf

/-- TBE-OP-11617. A Cantor family of copies of the complete Erdős dispersion space. -/
public theorem op11617 : FrontierMined.PolishObstructionRowMUA11617 := by
  refine ⟨CompleteErdosInfinity × (ℕ → Bool), inferInstance, inferInstance, inferInstance,
    erdosCantor_punctiform, erdosCantor_not_hasCountableDispersionSet, ?_⟩
  have h : HasSmallInductiveDimensionLE
      {x : CompleteErdosInfinity // x ≠ CompleteErdosInfinity.point} 1 :=
    (CompleteErdosSpace.isometry_inclusion.isEmbedding.comp
      CompleteErdosInfinity.punctureHomeomorph.symm.isEmbedding).isInducing
        |>.hasSmallInductiveDimensionLT ErdosSpace.smallInductiveDimensionLE_one
  obtain ⟨s, t, hst, hs, ht⟩ :=
    exists_two_zeroDimensional_cover_insert_point CompleteErdosInfinity.point
      (exists_two_zeroDimensional_cover_of_ind_le_one (X :=
        {x : CompleteErdosInfinity // x ≠ CompleteErdosInfinity.point}))
  let _ := metrizableSpaceMetric (ℕ → Bool)
  have hs' := liftPiece (Y := ℕ → Bool) s
  have ht' := liftPiece (Y := ℕ → Bool) t
  exact dimAtMostOne_of_union_two_zeroDimensional (X := CompleteErdosInfinity × (ℕ → Bool))
    (Prod.fst ⁻¹' s) (Prod.fst ⁻¹' t)
    (by rw [← preimage_union, hst, preimage_univ])

/-- TBE-OP-11594. The wedge of two squares of the complete Erdős dispersion space
has a cut point and a non-cut point, which rules out countable dense homogeneity. -/
public theorem op11594 : FrontierMined.PolishObstructionRowMUA11594 := by
  let X := CompleteErdosInfinity × CompleteErdosInfinity
  have : Nontrivial CompleteErdosInfinity :=
    ⟨_, _, CompleteErdosInfinity.ofErdos_ne_point 0⟩
  have hx : HasClosedPoint X := hasClosedPoint_of_t1Space
  have hp : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  have hpX : PunctiformSpace X := prod_punctiform
  have hc : IsCompletelyMetrizableSpace (ClosedPointWedge X X) :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have hs : SeparableSpace (ClosedPointWedge X X) := wedge_separable
  have hconn : PreconnectedSpace (ClosedPointWedge X X) :=
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  refine ⟨ClosedPointWedge X X, inferInstance, hc, hs, hconn,
    wedge_punctiform_iff.mpr ⟨hpX, hpX⟩, ?_, ?_⟩
  · intro hd
    have hi : ¬ HasIsolatedPoint CompleteErdosInfinity :=
      fun _ ↦ not_subsingleton_iff_nontrivial.mpr inferInstance
        (connected_t1_hasIsolatedPoint_subsingleton (X := CompleteErdosInfinity))
    exact prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint
      completeErdosInfinity_not_totallyDisconnected hi
      (wedge_hasCountableDispersionSet_iff.mp hd).1
  · intro hcdh
    obtain ⟨q, hq⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hx)
    exact wedge_not_homogeneous_of_nonCutPoint_left
      ⟨q, hq, prod_compl_singleton_preconnected q⟩
      (connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
        (X := ClosedPointWedge X X))

end TopologyByExample.OpenProblems.Resolved.ErdosPunctiformProducts
