/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.BoundedQSet.Fillers
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.ProperModels.Directed
public import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.AutomorphismModels.Splitting.OneSidedMix
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.HittingRows.AvoidIteration

/-!
# Adding an uncountable Q-set while keeping the old functions unbounded

In the presence of Cohen stages the old functions need no longer dominate. Preservation of
the subgraphs of the old functions allows one-sided coding with arbitrarily late
gaps. If we also preserve the families of intervals, we retain a small splitting family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different
open CreatureModel

/-- The conditions on the iterands for keeping the old functions unbounded, and optionally
retaining a splitting family. -/
structure KeepsRows (s : Bool) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop where
  pic : IsPicIn N.carrier Q
  columns : RowPreservingOn N.carrier Q columnRows lowerRight
  intervals : s = true → ∀ p ∈ N.carrier, IsTripleCode p →
    RowPreservingOn N.carrier Q (intervalRows p) (shrinking p)

variable {s : Bool} {N : CTM.{u}} {Q : ForcingPoset N.carrier}

/-- Posets preserving every family of rows may be used in both cases. -/
theorem KeepsRows.of_rows (h : IsPicIn N.carrier Q) (hr : RowHitting.RowPreserving N.carrier Q) :
    KeepsRows s N Q :=
  ⟨h, RowHitting.RowPreservingFor.on (hr _), fun _ _ _ _ ↦ RowHitting.RowPreservingFor.on (hr _)⟩

/-- Bounding posets may likewise be used in both cases. -/
theorem KeepsRows.of_bounding (h : IsPicIn N.carrier Q) (hb : GivesBounding N Q) :
    KeepsRows s N Q :=
  ⟨h, rowPreservingOn_directed h.proper hb columnRows_mem lowerRight_mem directedRows,
    fun _ _ ↦ rowPreservingOn_intervals h.proper hb⟩

variable {M : CTM.{u}} {b : ZFSet.{u}} {A : CSIterSpec M (aleph2In M.carrier)}

/-- Add coding stages and, optionally, tree stages, leaving the stages where the
bookkeeping gives the empty set unchanged. The resulting iteration still has small
conditions and satisfies the isomorphism condition. Every property shared by the
given iterands and by all row-preserving posets is kept at every stage. -/
theorem exists_extension_of_unbounded (hM : IsGround M.carrier false)
    (hb : b ∈ M.carrier) (hB : IsBookkeeping M b)
    (hA : Supplies A (KeepsRows s)) (hsmall : Iterand.HasSmallNames A)
    (hSouslin : Supplies A PreservesSouslin) (sh : Bool) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), UsesAtEmpty b S A ∧ AllPic S ∧
      (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies A Φ →
        (∀ N Q, RowHitting.RowPreserving N.carrier Q → Φ N Q) → Supplies S Φ) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G,
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
        ExistsQSetIn (M.extend _ hG).carrier ∧ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
        (s = true → SplittingNumberEqAleph1In (M.extend _ hG).carrier) := by
  obtain ⟨B, A₀, e, C⟩ := exists_setting hM.ch
  let D : Ground M.carrier := ⟨B, A₀, e, C.memB, C.memA, C.meme⟩
  have hD : Setting M.carrier D.B D.A D.e ∅ := C
  let F := OneSidedCoding.taskSpec D hb
  have hr := OneSidedCoding.supplies_task_rowPreserving D hb
  have hF : Supplies F (KeepsRows s) :=
    ((OneSidedCoding.supplies_task_isPicIn D hb).and hr).mono fun _ _ h ↦ .of_rows h.1 h.2
  let P := fun T : CSIterSpec M (aleph2In M.carrier) ↦
    Supplies T (KeepsRows s) ∧ Iterand.HasSmallNames T
  have ht (k) (hk : k ∈ M.carrier) : P (BoundedQSet.withTrees hb hk A) :=
    ⟨BoundedQSet.supplies_withTrees hb hk
      (((BoundedQSet.supplies_tree_isPicIn M hk hb).and
        (AvoidCoding.supplies_tree_rowPreserving hb hk)).mono
          fun _ _ h ↦ .of_rows h.1 h.2) hA,
      .mix _ (BoundedQSet.treeSpec_small M hk hb) hsmall⟩
  have ha (T) (hT : P T) : AllPic (OneSidedCoding.withOneSided D hb T) :=
    ((supplies_mix _ hF hT.1).mono fun _ _ h ↦ h.pic).stage
  have hs (T) (hT : P T) :
      (csIterPoset M (OneSidedCoding.withOneSided D hb T) (ZFSet.mem_insert _ _)).P ⊆
        PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ ((ha _ hT).aleph2CC hM.ch)
      (.mix _ (fun _ _ ↦ OneSidedCoding.taskData_small D) hT.2) _ _
  obtain ⟨T, hT, hu, hold, G, hG, htree⟩ :=
    exists_filler (A := F) (P := P) hM hb hB ⟨hA, hsmall⟩ ht ha hs
      (supplies_mix _ (OneSidedCoding.supplies_task_preservesSouslin D hb) hSouslin).stage sh
  let S := OneSidedCoding.withOneSided D hb T
  have hAll : AllPic S := ha _ hT
  have hPs := hs _ hT
  have hkeep : Supplies S (KeepsRows s) := supplies_mix _ hF hT.1
  have hcol := (hkeep.mono fun _ _ h ↦ h.columns).stage
  have htask : OneSidedCoding.TasksOccur D hb S :=
    OneSidedCoding.tasksOccur_withOneSided D hb hB.1 hB.2
  refine ⟨S, hu, hAll, hPs, ?_, G, hG, htree, ?_, csIter_bounding hM.ch hAll.proper
    isLimitOrdinal_aleph2In.2.2 hcol (ZFSet.mem_insert _ _) hG, fun h ↦ ?_⟩
  · exact fun Φ hΦ hrow ↦ supplies_mix _ (hr.mono hrow) (hold Φ hΦ fun _ hk ↦
      (AvoidCoding.supplies_tree_rowPreserving hb hk).mono hrow)
  · exact existsQSetIn_of_tasksOccur D hb (OneSidedCoding.addsCodes_taskData D .unbounded) hD
      (fun _ hβ _ hK ↦ csIter_unbounded hAll.proper isLimitOrdinal_aleph2In.2.2
        hcol hβ hK) hAll.proper (hAll.aleph2CC hM.ch) hPs hB.1 htask.codesOccur hG
  · obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
    exact (csIter_bounding_splitting hM.ch hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
      (fun γ hγ K hK ↦ (hkeep.stage γ hγ K hK).intervals h p
        (subset_genericExtension _ hK.one_mem hpM) hp) (ZFSet.mem_insert _ _) hG).2

end TopologyByExample.Forcing.BoundedQSet
