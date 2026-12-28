/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.FilledThirds
public import TopologyByExample.Forcing.ThinSets.Last
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# Using the third stage of the compact points schedule

Insert a totally proper iteration two steps after every limit and the
small tree order on unreserved stages. Free stages may then be modified
without disturbing the three compactness principles.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing.SmallTrees FarRelationRows CompactPoints

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A S : CSIterSpec M (aleph2In M.carrier)}
  {β : ZFSet.{u}}

namespace ThinSets

/-- The choice of a thin set poset at the third stage. -/
abbrev third (B : FarRelationRows.Book M) :=
  (thirdChoice pure_codedWitness B).orders.spec

theorem filler_third : IsFiller (third B) where
  pic := (supplies_thirdChoice _ B).mono fun _ _ h ↦ h.1
  total := (supplies_thirdChoice _ B).mono fun _ _ h ↦ h.2
  small := (thirdChoice pure_codedWitness B).orders.names_small

/-- The five reserved stages and the small tree default elsewhere. -/
abbrev schedule (B : FarRelationRows.Book M) := reserved B (filledThirds (third B))

theorem filler_schedule : IsFiller (schedule B) :=
  isFiller_reserved (isFiller_filledThirds filler_third)

/-- The three principles hold simultaneously after any changes on the free stages. -/
theorem points (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    (h : ∀ β, ¬ IsFree M β → SameStage S (schedule B) β) :
    ThinSetPrincipleIn (finalModel hG).carrier ∧
      SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        SeqCompactPointsFullIn (finalModel hG).carrier := by
  have hp := usesPoints_of_reserved (isFiller_filledThirds filler_third) h
  refine ⟨last hAll hGCH hSm hG hp.toUsesFree ?_, hp.last hAll hGCH hSm hG⟩
  intro β ho
  exact chosenAt_of_sameStage
    ((h β fun hf ↦ hf.1.2.2 ((ho 2).mpr rfl)).trans (sameStage_third ho))

end ThinSets

end TopologyByExample.Forcing
