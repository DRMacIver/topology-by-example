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
import TopologyByExample.Forcing.BoundedQSet.Ground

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

variable {M : CTM.{u}} {b : ZFSet.{u}}

variable {S : CSIterSpec M (aleph2In M.carrier)}

/-- Every bounding backdrop preserves columns and intervals. -/
theorem IsBackdrop.keepsRows (h : IsBackdrop S) : Supplies S (KeepsRows s) :=
  (h.pic.and h.bounding).mono fun _ _ h ↦ .of_bounding h.1 h.2

/-- Preserving columns gives small bounding. Preserving intervals gives small splitting too. -/
theorem bounds_of_keepsRows {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hkeep : Supplies S (KeepsRows s))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (s = true → SplittingNumberEqAleph1In (M.extend _ hG).carrier) := by
  have hAll : AllPic S := (hkeep.mono fun _ _ h ↦ h.pic).stage
  refine ⟨csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2
    (hkeep.mono fun _ _ h ↦ h.columns).stage (ZFSet.mem_insert _ _) hG, fun h ↦ ?_⟩
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  exact (csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
    (fun γ hγ K hK ↦ (hkeep.stage γ hγ K hK).intervals h p
      (subset_genericExtension _ hK.one_mem hpM) hp) (ZFSet.mem_insert _ _) hG).2

/-- An iteration keeping the rows and handling all coding tasks has a Q-set in the
last model. Its bounding number is small, as is its splitting number when interval
rows are also kept. -/
theorem qSet_of_unbounded
    {Q : Iterand.Described M.carrier} {D : Ground M.carrier} {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hb : b ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hD : Setting M.carrier D.B D.A D.e ∅)
    (hcode : AddsCodes Q D .unbounded) (htask : TasksOccur Q hb S (∅ ∈ ·))
    (hkeep : Supplies S (KeepsRows s))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (s = true → SplittingNumberEqAleph1In (M.extend _ hG).carrier) := by
  have hAll : AllPic S := (hkeep.mono fun _ _ h ↦ h.pic).stage
  have hcol := (hkeep.mono fun _ _ h ↦ h.columns).stage
  refine ⟨?_, bounds_of_keepsRows hCH hkeep hG⟩
  exact existsQSetIn_of_tasksOccur D hb hcode hD
    (fun _ hβ _ hK ↦ csIter_unbounded hAll.proper isLimitOrdinal_aleph2In.2.2
      hcol hβ hK) hAll.proper (hAll.aleph2CC hCH) hPs hbf htask hG

end TopologyByExample.Forcing.BoundedQSet
