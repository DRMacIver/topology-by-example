/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Realised
public import TopologyByExample.Forcing.CompactPoints.Schedule
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.JointProfiles.QSetLocalization
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Reserving stages for free sequences and sequentially compact families

One can prescribe an additional iterand at the limit stages where no
guesses are made. This allows other guessing constructions to run
alongside the five-stage blocks.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation CompactPoints StageReflect
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-- The small poset which destroys Souslin trees is a filler. -/
theorem isFiller_smallTree : IsFiller (smallTreeSpec M) :=
  ⟨(isBackdrop_smallTree M).pic, supplies_smallTree_totallyProper M, smallTree_small M⟩

/-- The ground model, the guesses and the bookkeeping. -/
theorem exists_ground : ∃ (M : CTM.{u}) (b : ZFSet.{u}), GCHIn M.carrier ∧
    Nonempty (FarRelationRows.Book M) ∧ b ∈ M.carrier ∧ IsClearBook M b :=
  let ⟨M, b, h, hB, hb, hC⟩ := exists_pointGround.{u}
  ⟨M, b, h, hB, hb, hC.isClearBook⟩

variable {B : FarRelationRows.Book M} (hb : b ∈ M.carrier)
  {C R : CSIterSpec M (aleph2In M.carrier)}

/-- Properties of the extra iterand occur cofinally often between the tasks. -/
theorem cofinally_scheduled (hB : IsPointBook M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) :
    Cofinally (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb)) Φ :=
  hB.cofinally hb B (tasks_mem hb) hB.isClearBook.notMem_tasks (.inl hR)

/-- Whatever the tasks and the extra iterand, the five reserved stages give free sequences
and compact points, while cofinally many remaining stages destroy all Souslin trees. -/
theorem points_of_tasks (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (hAll : AllPic (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb)))
    (hSm : (full (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb))).P ⊆ Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric
      (full (mix C (scheduled B hb R (smallTreeSpec M)) (tasks_mem hb))) G) :
    ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
      SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      SeqCompactPointsFullIn (finalModel hG).carrier :=
  ⟨not_existsBinarySouslinTreeIn_of_smallTree hAll (gchIn_implies_chIn hGCH)
    (fun _ h ↦ hB.cofinally hb B (tasks_mem hb) hB.isClearBook.notMem_tasks (.inr h)) hG,
    (usesPoints_scheduled B hb (tasks_mem hb) (fun _ ↦ hB.isFree_of_mem_tasks)
      isFiller_smallTree).last hAll hGCH hSm hG⟩

variable {U : ZFSet.{u}} {A S : CSIterSpec M (aleph2In M.carrier)} {sh : Bool}

/-- Neither a task nor an available stage interrupts the reserved stages. -/
theorem sameStage_of_not_isFree (hB : IsPointBook M b) (β) (hf : ¬ IsFree M β) :
    SameStage (mix C (mix R A (available_mem hb)) (tasks_mem hb)) A β :=
  (SameStage.mix_right _ fun h ↦ hf (hB.isFree_of_mem_tasks h)).trans
    (.mix_right _ fun h ↦ hf (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2)

/-- Keep `A` at limits outside `U`, reserving the other stages for `R` if requested. -/
noncomputable abbrev besideReserved (A R : CSIterSpec M (aleph2In M.carrier))
    (hU : U ∈ M.carrier) (sh : Bool) :=
  mix A (if sh then R else A) (sdiff_mem (limits_mem (M := M)) hU)

/-- A free stage is outside the prescribed limits. -/
theorem besideReserved_free (hU : U ∈ M.carrier) (hs : sh = true) (β) (hβ : IsFree M β) :
    SameStage (besideReserved A R hU sh) R β := by
  subst sh
  exact .mix_right _ fun h ↦ hβ.1.1 (ZFSet.mem_sdiff.mp h).1

/-- Arbitrary changes at free stages preserve the two allocations. -/
theorem besideReserved_stages (hU : U ∈ M.carrier)
    (h : ∀ β, ¬ IsFree M β → SameStage S (besideReserved A R hU sh) β) :
    (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∉ U → SameStage S A α) ∧
      (sh = true → ∀ β, ¬ IsFree M β → (β ∈ limits M → β ∈ U) → SameStage S R β) := by
  constructor
  · intro α hα hl hu
    have hx : α ∈ limits M :=
      ZFSet.mem_sep.mpr ⟨hα, fun y hy ↦ ⟨_, hl.2.2 y hy, ZFSet.mem_insert _ _⟩⟩
    exact (h _ fun hf ↦ hf.1.1 hx).trans (.mix_left _ (ZFSet.mem_sdiff.mpr ⟨hx, hu⟩))
  · rintro rfl β hβ hu
    exact (h β hβ).trans (.mix_right _ fun hx ↦
      (ZFSet.mem_sdiff.mp hx).2 (hu (ZFSet.mem_sdiff.mp hx).1))

/-- Use `A` at limits outside `U`. With Souslin's hypothesis, reserve the remaining
stages for the point construction. Otherwise keep using `A`. -/
noncomputable abbrev besidePoints (A : CSIterSpec M (aleph2In M.carrier))
    (B : FarRelationRows.Book M) (hU : U ∈ M.carrier) (sh : Bool) :=
  besideReserved A (reserved B (smallTreeSpec M)) hU sh

/-- At free stages the second branch supplies the small tree order. -/
theorem besidePoints_free (hU : U ∈ M.carrier) (hs : sh = true) (β) (hβ : IsFree M β) :
    SameStage (besidePoints A B hU sh) (smallTreeSpec M) β :=
  (besideReserved_free hU hs β hβ).trans (sameStage_reserved hβ)

/-- Arbitrary changes at free stages preserve the two allocations of limit stages. -/
theorem besidePoints_stages (hU : U ∈ M.carrier)
    (hB : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    (h : ∀ β, ¬ IsFree M β → SameStage S (besidePoints A B hU sh) β) :
    (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∉ U → SameStage S A α) ∧
      (sh = true → UsesPoints B S U) := by
  obtain ⟨hl, hp⟩ := besideReserved_stages hU h
  exact ⟨hl, fun hs ↦ usesPoints_of_reserved_on isFiller_smallTree hB (hp hs)⟩

end TopologyByExample.Forcing.FarQSetRows
