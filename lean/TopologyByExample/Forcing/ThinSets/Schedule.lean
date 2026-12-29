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
small tree order on unreserved stages. Free stages and limits outside
the support of the guesses may then be modified without disturbing
the three compactness principles.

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

/-- The three principles hold after changes on the free stages and at unused limits. -/
theorem points_on {U : ZFSet.{u}}
    (hB : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    (h : ∀ β, ¬ IsFree M β → (β ∈ limits M → β ∈ U) → SameStage S (schedule B) β)
    (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    ThinSetPrincipleIn (finalModel hG).carrier ∧
      SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        SeqCompactPointsFullIn (finalModel hG).carrier := by
  have hp := usesPoints_of_reserved_on (isFiller_filledThirds filler_third) hB h
  refine ⟨last hAll hGCH hSm hG hp.toUsesFree ?_, hp.last hAll hGCH hSm hG⟩
  intro β ho
  have hl : β ∉ limits M := (ho 0).not.mpr (by decide)
  exact chosenAt_of_sameStage
    ((h β (fun hf ↦ hf.1.2.2 ((ho 2).mpr rfl)) (fun h ↦ (hl h).elim)).trans
      (sameStage_third ho))

/-- The three principles hold simultaneously after any changes on the free stages. -/
theorem points (hAll : AllPic S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    (h : ∀ β, ¬ IsFree M β → SameStage S (schedule B) β) :
    ThinSetPrincipleIn (finalModel hG).carrier ∧
      SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        SeqCompactPointsFullIn (finalModel hG).carrier :=
  points_on (U := aleph2In M.carrier) (fun _ h h' ↦ (h' h).elim)
    (fun β hf _ ↦ h β hf) hAll hGCH hSm hG

variable {U : ZFSet.{u}} {sh : Bool}

/-- Use `A` on limits outside the support of the guesses. At the other stages use
the schedule for thin sets and compact points when enforcing Souslin's hypothesis. -/
abbrev besidePoints (A : CSIterSpec M (aleph2In M.carrier)) (B : FarRelationRows.Book M)
    (hU : U ∈ M.carrier) (sh : Bool) :=
  besideReserved A (schedule B) hU sh

/-- When enforcing Souslin's hypothesis the unreserved stages use the small tree order. -/
theorem besidePoints_free (hU : U ∈ M.carrier) (hs : sh = true) (β) (hβ : IsFree M β) :
    SameStage (besidePoints A B hU sh) (smallTreeSpec M) β :=
  (besideReserved_free hU hs β hβ).trans (sameStage_tree_of_free hβ)

/-- Retain the prescribed iterands at unused limits and obtain all three principles
when the other stages are reserved for the point construction. -/
theorem besidePoints_stages (hU : U ∈ M.carrier)
    (hB : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    (h : ∀ β, ¬ IsFree M β → SameStage S (besidePoints A B hU sh) β) :
    (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∉ U → SameStage S A α) ∧
      (sh = true → AllPic S → GCHIn M.carrier → (full S).P ⊆ PartitionForcing.Small M.carrier →
        ∀ {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G),
          ThinSetPrincipleIn (finalModel hG).carrier ∧
            SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
              SeqCompactPointsFullIn (finalModel hG).carrier) := by
  obtain ⟨hl, hp⟩ := besideReserved_stages hU h
  exact ⟨hl, fun hs ↦ points_on hB (hp hs)⟩

end ThinSets

end TopologyByExample.Forcing
