/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.LongCircle
import TopologyByExample.Spaces.SparseTwin005
import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import TopologyByExample.Spaces.SimpleProducts
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# Normal locally connected wedges

The closed long ray obstructs paths, the Sierpiński square obstructs regularity,
and the continuum cube obstructs sequential compactness. Wedges at closed points
combine these obstructions while preserving normality and local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Resolved.NormalLongWedges

private abbrev L := OnePoint LongRay
private abbrev D := Prop × Prop

local instance : HasClosedPoint L := hasClosedPoint_of_t1Space
local instance : HasClosedPoint D := hasClosedPoint_of_compactSpace_t0Space
local instance : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
local instance : T2Space L := t2Space_onePoint_iff.mpr ⟨inferInstance, inferInstance⟩
local instance : PreconnectedSpace L :=
  (OnePoint.denseRange_coe (X := LongRay)).preconnectedSpace OnePoint.continuous_coe
local instance : LocallyConnectedSpace L :=
  locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable
local instance : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
local instance : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
local instance : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
local instance : NormalSpace D := square_normalSpace
local instance : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology

private theorem long_not_sigma : ¬SigmaCompactSpace LongRay := by
  intro h
  exact LongRay.not_compactSpace LindelofSpace.compactSpace

private theorem long_not_sep : ¬SeparableSpace LongRay := by
  intro h
  exact LongRay.not_countableChainCondition countableChainCondition_of_separableSpace

private theorem closed_not_first : ¬FirstCountableTopology L := by
  intro h
  exact ClosedLongRay.not_sequentialSpace inferInstance

private theorem real_not_cc : ¬CountablyCompactSpace ℝ := by
  intro h
  have : CompactSpace ℝ := LindelofSpace.compactSpace
  exact noncompact_univ ℝ isCompact_univ

/-- TBE-OP-11661. The line makes the wedge noncompact. -/
public theorem line : FrontierMined.GeneralObstructionRowMUA11661 := by
  have := square_not_regularSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have : ¬CompactSpace ℝ := fun _ ↦ noncompact_univ ℝ isCompact_univ
  refine ⟨ClosedPointWedge L (ClosedPointWedge D ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11674. The Sierpiński square also rules out complete normality. -/
public theorem square : FrontierMined.GeneralObstructionRowMUA11674 := by
  have := square_not_regularSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have : ¬SecondCountableTopology L := fun _ ↦ closed_not_first inferInstance
  have : ¬CompactSpace ℝ := fun _ ↦ noncompact_univ ℝ isCompact_univ
  have : ¬SeqCompactSpace ℝ := fun _ ↦ real_not_cc inferInstance
  refine ⟨ClosedPointWedge L (ClosedPointWedge D ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11686. Each summand has a countable compact cover. -/
public theorem cover : FrontierMined.GeneralObstructionRowMUA11686 := by
  have := square_not_regularSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have : ¬SecondCountableTopology L := fun _ ↦ closed_not_first inferInstance
  have : ¬SeqCompactSpace ℝ := fun _ ↦ real_not_cc inferInstance
  refine ⟨ClosedPointWedge L (ClosedPointWedge D ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11707. The closed long ray fails first countability. -/
public theorem character : FrontierMined.GeneralObstructionRowMUA11707 := by
  have := square_not_regularSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have := closed_not_first
  have := real_not_cc
  refine ⟨ClosedPointWedge L (ClosedPointWedge D ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11711. Adjoin the long ray to rule out separability and σ-compactness. -/
public theorem long : FrontierMined.GeneralObstructionRowMUA11711 := by
  have := SierpinskiSquare.not_completelyNormalSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have := long_not_sigma
  have := long_not_sep
  have := real_not_cc
  refine ⟨ClosedPointWedge (ClosedPointWedge L LongRay) (ClosedPointWedge D ℝ),
    inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11691. The long ray and the cube separate three compactness conditions. -/
public theorem cube : FrontierMined.GeneralObstructionRowMUA11691 := by
  have := square_not_regularSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := long_not_sigma
  have := ContinuumCube.not_seqCompactSpace
  refine ⟨ClosedPointWedge LongRay (ClosedPointWedge D ContinuumCube), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11730. All three summands are compact. -/
public theorem closed : FrontierMined.GeneralObstructionRowMUA11730 := by
  have := square_not_regularSpace
  have := ClosedLongRay.not_pathPreconnectedSpace
  have := ContinuumCube.not_seqCompactSpace
  refine ⟨ClosedPointWedge L (ClosedPointWedge D ContinuumCube), inferInstance, ?_⟩
  sweep30WedgeTac

open TopologyByExample.OpenProblems.Solutions.Sweep30E1

private abbrev C := OnePoint OpenLongRay

local instance : T2Space C := t2Space_onePoint_iff.mpr ⟨inferInstance, inferInstance⟩
local instance : SeqCompactSpace L := seqCompactSpace_onePoint_longRay
local instance : SeqCompactSpace C := seqCompactSpace_onePoint_openLongRay
local instance : PathPreconnectedSpace C := LongCircle.pathPreconnectedSpace
local instance : LocallyConnectedSpace C := LongCircle.locallyConnectedSpace

/-- TBE-OP-11706. The product contains a closed nonnormal plank. -/
public theorem plank : FrontierMined.GeneralObstructionRowMUA11706 := by
  exact ⟨LongRay × C, inferInstance, inferInstance,
    not_normalSpace_longRay_prod_onePoint_openLongRay, inferInstance,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.mp h).2,
    inferInstance, inferInstance⟩

/-- TBE-OP-11698. Closing the first factor leaves a nonnormal subspace. -/
public theorem compact_plank : FrontierMined.GeneralObstructionRowMUA11698 := by
  have : HasClosedPoint (L × C) := hasClosedPoint_of_t1Space
  have : ¬CompletelyNormalSpace (L × C) := by
    intro h
    have hi : Topology.IsEmbedding (Prod.map ((↑) : LongRay → L) (@id C)) :=
      OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap Topology.IsEmbedding.id
    have := hi.isInducing.completelyNormalSpace
    exact not_normalSpace_longRay_prod_onePoint_openLongRay inferInstance
  have : ¬ FirstCountableTopology (L × C) := fun h ↦
    closed_not_first
      (isEmbedding_prodMkLeft (X := L) (Classical.arbitrary C)).firstCountableTopology
  have := long_not_sigma
  refine ⟨ClosedPointWedge LongRay (L × C), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11682. The sine curve obstructs both paths and local connectedness. -/
public theorem sine : FrontierMined.GeneralObstructionRowMUA11682 := by
  have : HasClosedPoint ClosedTopologistsSineCurve := hasClosedPoint_of_t1Space
  have : CompletelyNormalSpace Prop := by
    constructor
    intro s t hst hts
    by_cases hs : s = ∅
    · simp [hs]
    by_cases ht : t = ∅
    · simp [ht]
    obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hs
    obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp ht
    rcases Classical.propComplete x with rfl | rfl
    · have h := closure_mono (Set.singleton_subset_iff.mpr hx)
        (specializes_iff_mem_closure.mp (Sierpinski.true_specializes y))
      exact (Set.disjoint_left.mp hst h hy).elim
    · have h := closure_mono (Set.singleton_subset_iff.mpr hy)
        (specializes_iff_mem_closure.mp (specializes_false y))
      exact (Set.disjoint_left.mp hts hx h).elim
  have : CompletelyNormalSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have := not_regularSpace
  have := ClosedTopologistsSineCurve.not_pathPreconnectedSpace
  have := ClosedTopologistsSineCurve.not_locallyConnectedSpace
  have := long_not_sigma
  refine ⟨ClosedPointWedge Prop (ClosedPointWedge ClosedTopologistsSineCurve LongRay),
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Resolved.NormalLongWedges
