/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Delay
public import TopologyByExample.Forcing.FreePoints.Iterand
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Free sets and compact points together

Of the five reserved stages for free sequences and compact points, the third may use any
totally proper iterand. Use it to free all point families of the stage. At the remaining
stages we can still destroy Souslin trees and interleave two arbitrary iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing.SmallTrees PointProduct
open FarRelationRows hiding withTree

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
  {C R : CSIterSpec M (aleph2In M.carrier)}

/-- Use the freeing order two steps after each limit and the small tree order elsewhere. -/
abbrev freeThirds (M : CTM.{u}) :=
  mix (freeingChoice M).orders.spec (smallTreeSpec M) thirds_mem

/-- Replacing the third stage by the freeing order keeps the filler totally proper. -/
theorem isFiller_freeThirds : IsFiller (freeThirds M) where
  pic := supplies_mix _ (isFreeing_freeingChoice M).pic isFiller_smallTree.pic
  total := supplies_mix _ (isFreeing_freeingChoice M).total isFiller_smallTree.total
  small := .mix _ (isFreeing_freeingChoice M).small isFiller_smallTree.small

/-- Use `C` at task stages, `R` at available stages and the joint filler elsewhere. -/
abbrev interleave (B : FarRelationRows.Book M) (hb : b ∈ M.carrier)
    (C R : CSIterSpec M (aleph2In M.carrier)) :=
  mix C (scheduled B hb R (freeThirds M)) (tasks_mem hb)

/-- Available stages carry the second iterand cofinally often. -/
theorem IsPointBook.cofinally_available (hB : IsPointBook M b) (hb : b ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) :
    Cofinally (interleave B hb C R) Φ :=
  hB.cofinally hb B (tasks_mem hb) hB.isClearBook.notMem_tasks (.inl hR)

/-- The joint schedule gives all three principles without Souslin trees. -/
theorem points_of_freeThirds (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (hAll : AllPic (interleave B hb C R))
    (hSm : (full (interleave B hb C R)).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (interleave B hb C R)) G) :
    ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
      PointFamiliesFreeIn (finalModel hG).carrier ∧
        SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
          SeqCompactPointsFullIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA := isFiller_freeThirds (M := M)
  refine ⟨not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦
    hB.cofinally_mixed hb (tasks_mem hb)
      (fun _ hf ↦ (sameStage_reserved hf).trans (.mix_right _ hf.1.2.2))
      hB.isClearBook.notMem_tasks (.inr h)) hG, ?_,
    (usesPoints_scheduled B hb (tasks_mem hb) (fun _ ↦ hB.isFree_of_mem_tasks) hA).last
      hAll hGCH hSm hG⟩
  refine hAll.pointFamiliesFreeIn_of_offset hCH hG 2 ?_ ?_
  · intro i hi β hβ ho
    have hf : ¬ IsFree M β := by
      intro h
      interval_cases i
      · exact h.1.1 ((ho 0).mpr rfl)
      · exact h.1.2.1 ((ho 1).mpr rfl)
    exact noSequences_of_totallyProper ((sameStage_of_not_isFree hb hB β hf).stage
      (isFiller_reserved hA).total hβ (generic_upTo hG hβ))
  · intro β hβ ho
    have ht : β ∈ thirds M := (ho 2).mpr rfl
    refine (isFreeing_freeingChoice M).addsFreeSets hAll hCH hSm hβ
      ((sameStage_of_not_isFree hb hB β (fun hf ↦ hf.1.2.2 ht)).trans ?_) (generic_upTo hG hβ)
    exact (sameStage_rest B ((ho 0).not.mpr (by decide)) ((ho 1).not.mpr (by decide))).trans
      ((SameStage.mix_right _ ((ho 3).not.mpr (by decide))).trans
        ((SameStage.mix_right _ ((ho 4).not.mpr (by decide))).trans (.mix_left _ ht)))

end TopologyByExample.Forcing.CompactPoints
