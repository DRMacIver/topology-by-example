/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Clubs
public import TopologyByExample.Forcing.MarkedTree.Thin
public import TopologyByExample.Forcing.MarkedTree.Tower

/-!
# Scheduling thin sets, tower tasks and covering clubs

At a limit stage use the order chosen by the guessed thin set
request. At other stages use the bookkeeping entry, adding a
pseudointersection for a tagged table and a club otherwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration StageReflect PartitionForcing CompactPoints FarRelationRows BoundedQSet

variable {M : CTM.{u}} {T b : ZFSet.{u}} (B : FarRelationRows.Book M)
  (hT : T ∈ M.carrier) (hb : b ∈ M.carrier)

namespace Schedule

/-- The tag for a tower task is the empty set. -/
def tagged (M : CTM.{u}) (b : ZFSet.{u}) :=
  ZFSet.sep (fun β ↦ ∅ ∈ entry b β) (aleph2In M.carrier)

include hb in
theorem tagged_mem : tagged M b ∈ M.carrier := by
  have hr := ran_mem hb
  have hu := sUnion_mem hr
  have h0 := empty_mem M.carrier
  exact sep_mem_of_definable (by unfold entry; zfdef) aleph2In_mem

/-- The countable support iteration of the three kinds of order. -/
def spec : CSIterSpec M (aleph2In M.carrier) :=
  mix (Ideal.choice B).orders.spec
    (mix (TowerPoints.schedule hb) ((Club.described hT).spec hb) (tagged_mem hb)) limits_mem

variable {β : ZFSet.{u}}

theorem at_limit (h : β ∈ limits M) :
    SameStage (spec B hT hb) (Ideal.choice B).orders.spec β := .mix_left _ h

theorem at_tower (hβ : β ∈ aleph2In M.carrier) (hf : IsFree M β) (h : ∅ ∈ entry b β) :
    SameStage (spec B hT hb) (TowerPoints.schedule hb) β :=
  (SameStage.mix_right _ hf.1.1).trans
    (.mix_left (tagged_mem hb) (ZFSet.mem_sep.mpr ⟨hβ, h⟩))

theorem at_club (hf : IsFree M β) (h : ∅ ∉ entry b β) :
    SameStage (spec B hT hb) ((Club.described hT).spec hb) β :=
  (SameStage.mix_right _ hf.1.1).trans
    (.mix_right (tagged_mem hb) fun he ↦ h (ZFSet.mem_sep.mp he).2)

/-- Every iterand preserves reflection whenever the first uncountable
ordinal is still the ground model's. -/
theorem stable (ht : Labels (aleph1In M.carrier) T) : AllStable (spec B hT hb) T := by
  intro β hβ G hG h1
  by_cases he : β ∈ limits M
  · exact (at_limit B hT hb he).stage (Ideal.supplies B) hβ hG
  have hN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hc := hN (entry_mem hb (trans aleph2In_mem hβ))
  have hg := genericSet_mem_genericExtension _ hG.toIsFilter
  by_cases h : β ∈ tagged M b
  · have hE : SameStage (spec B hT hb) (TowerPoints.schedule hb) β :=
      (SameStage.mix_right _ he).trans (.mix_left _ h)
    rw [(TowerPoints.described M.carrier).eval_of_sameStage hb hE hβ hG]
    exact Tower.stable (hN aleph1In_mem) hc hg (aleph1In_subset_of_subset hN)
  · have hE : SameStage (spec B hT hb) ((Club.described hT).spec hb) β :=
      (SameStage.mix_right _ he).trans (.mix_right _ h)
    rw [(Club.described hT).eval_of_sameStage hb hE hβ hG]
    exact Club.stable hT ht hN h1 hc hg

theorem small_names : Iterand.HasSmallNames (spec B hT hb) :=
  .mix _ (Ideal.choice B).orders.names_small
    (.mix _ (TowerPoints.small_names hb) (Club.small_names hT hb))

theorem tower_tasks (hB : IsPointBook M b) :
    TasksOccur (TowerPoints.described M.carrier) hb (spec B hT hb) (∅ ∈ ·) := by
  intro c hc h0 _ α hα
  obtain ⟨β, hβ, hαβ, hf, hbc⟩ := hB.late c hc α hα
  refine ⟨β, hβ, hαβ, hbc, fun K hK ↦ ?_⟩
  obtain rfl := entry_eq (isFunction_of_isFunc hB.func) hbc
  rw [(TowerPoints.described M.carrier).eval_of_sameStage hb (at_tower B hT hb hβ hf h0) hβ hK]
  exact fun H hH ↦ ⟨H, hH, fun _ h ↦ h⟩

/-- The three conclusions of the iteration. -/
theorem result (ht : Labels (aleph1In M.carrier) T) (hB : IsPointBook M b)
    (hGCH : GCHIn M.carrier) (hS : Bounds (spec B hT hb)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (spec B hT hb)) G) :
    MarkedTreeIn (finalModel hG).carrier ∧ ThinSetPrincipleIn (finalModel hG).carrier ∧
      ¬ TowerNumberEqAleph1In (finalModel hG).carrier := by
  have hs := Iterand.small_conditions_of_stage _ hS.cc (small_names B hT hb)
    _ (ZFSet.mem_insert _ _)
  have hbk : IsBookkeeping M b :=
    ⟨hB.func, fun x hx α hα ↦
      let ⟨β, hβ, hαβ, _, h⟩ := hB.late x hx α hα
      ⟨β, hβ, hαβ, h⟩⟩
  exact ⟨Club.marked hT hb ht hB hS hs (fun _ _ ↦ at_club B hT hb) hG,
    Ideal.thin B hS hGCH hs hG (fun _ ↦ at_limit B hT hb),
    Tower.not_tower_final hb hbk hS hs (tower_tasks B hT hb hB) hG⟩

end Schedule

end TopologyByExample.Forcing.MarkedTree
