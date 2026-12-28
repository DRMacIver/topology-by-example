/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Iterate
public import TopologyByExample.Forcing.GradedFull.Agreeing
public import TopologyByExample.Forcing.GradedFull.ListStages
public import TopologyByExample.Forcing.GradedFull.WideCopy
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.Realised
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Realised
import TopologyByExample.Forcing.PartitionTight.TotallyProper

/-!
# Choosing the stages around the tower coding forcings

At stages with no task the second bookkeeping function schedules all coding forcings for
agreeing towers. Two further values of this function are available to control the uniformity
of the meagre ideal and the existence of Souslin trees independently. All the options preserve
both lists for graded sets and lines for a closed partition.

This file combines work by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open PartitionTight (Index)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

variable {M : CTM.{u}} {b b' : ZFSet.{u}}

namespace GradedFull

/-- The poset of codes preserves lines. -/
theorem supplies_smallTree_preservesLines (M : CTM.{u}) {C Ω B X : ZFSet.{u}} :
    Supplies (smallTreeSpec M) fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C Ω B X :=
  (supplies_smallTree_totallyProper M).mono fun _ _ h ↦
    PartitionTight.preservesLines_of_totallyProper h

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier)

/-- **Wide trees have guarded generic conditions**, for submodels which contain the enumeration of
the nodes. -/
theorem supplies_wide_keepsLists {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    (ht : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) D.B D.A) :
    Supplies (wideSpec M hκ ho) (KeepsLists D (nodeCode M)) :=
  BoundedPoset.supplies _ hκ ho fun _ hW h1 hsub _ hT _ _ _ _ _ hB _ _ hw _ _ ↦
    oneStep_code_wide (isInjection_nodeCode M) (nodeCode_mem M) hW (hsub hT) (h1 ▸ ht.1) hB hw

end Stages

section Mixed

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration which uses the wide trees at the tagged stages, and the poset of codes which
destroys all Souslin trees at the others. -/
noncomputable def wideOrSmall : CSIterSpec M (aleph2In M.carrier) :=
  mix (wideSpec M aleph2In_mem isOrdinal_aleph2In) (smallTreeSpec M) (tagged_mem hb)

/-- A property of the wide trees and of the poset of codes is supplied by the mixed iteration. -/
theorem supplies_wideOrSmall {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (wideSpec M aleph2In_mem isOrdinal_aleph2In) Φ)
    (h' : Supplies (smallTreeSpec M) Φ) : Supplies (wideOrSmall hb) Φ :=
  supplies_mix _ h h'

/-- The mixed iteration can be used at the stages without a task. -/
theorem isBackdrop_wideOrSmall : IsBackdrop (wideOrSmall hb) where
  pic := supplies_wideOrSmall hb (isBackdrop_wide M).pic (isBackdrop_smallTree M).pic
  bounding := supplies_wideOrSmall hb (isBackdrop_wide M).bounding (isBackdrop_smallTree M).bounding
  small := .mix _ ((isBackdrop_wide M).small) ((isBackdrop_smallTree M).small)

/-- The iterands of the mixed iteration keep lists, for submodels which contain the enumeration of
the nodes. -/
theorem supplies_wideOrSmall_keepsLists (D : Ground M.carrier)
    (ht : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) D.B D.A) :
    Supplies (wideOrSmall hb) (KeepsLists D (nodeCode M)) :=
  supplies_wideOrSmall hb (supplies_wide_keepsLists D _ _ ht)
    (supplies_smallTree_keepsLists D)

end Mixed

/-- Every option used away from the tower stages keeps the same lists and lines. The value
`{tag}` schedules the wide trees when required, and the value `∅` schedules the poset
destroying Souslin trees when required. -/
theorem exists_list_stages (D : Ground M.carrier) {C X : ZFSet.{u}}
    (L : PartitionQSet.Lines M.carrier C D.B D.A D.e X)
    (hX : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ θ N, PartitionTight.ArithModel V θ N →
      X ∈ N → nodeCode M ∈ N)
    (hb' : b' ∈ M.carrier) (hf : IsFunction b') (n sh : Bool) :
    ∃ W, IsBackdrop W ∧ Supplies W (KeepsLists D (nodeCode M)) ∧
      (Supplies W fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) D.B X) ∧
      (n = false → SuppliesSlalom W) ∧ (sh = false → Supplies W PreservesSouslin) ∧
      (n = true → ∀ β ∈ aleph2In M.carrier, ZFSet.pair β {tag} ∈ b' →
        SameStage W (wideSpec M aleph2In_mem isOrdinal_aleph2In) β) ∧
      (sh = true → ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b' →
        SameStage W (smallTreeSpec M) β) := by
  have hWide := PartitionTight.supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier)
    (B := D.B) aleph2In_mem isOrdinal_aleph2In hX
  have hTree := supplies_smallTree_preservesLines M (C := C) (Ω := Index M.carrier)
    (B := D.B) (X := X)
  cases n <;> cases sh
  · obtain ⟨a, ha, ha0⟩ := PartitionQSet.exists_constant M
    exact ⟨_, isBackdrop_spec D ha, supplies_task_keepsLists D ha,
      PartitionQSet.supplies_codes_preservesLines D ha L.params ha0,
      fun _ ↦ supplies_task_slalom D ha, fun _ ↦ supplies_task_preservesSouslin D ha,
      fun h ↦ (Bool.false_ne_true h).elim, fun h ↦ (Bool.false_ne_true h).elim⟩
  · exact ⟨_, isBackdrop_smallTree M, supplies_smallTree_keepsLists D, hTree,
      fun _ ↦ suppliesSlalom_smallTree M, fun h ↦ (Bool.false_ne_true h.symm).elim,
      fun h ↦ (Bool.false_ne_true h).elim, fun _ _ _ _ ↦ .refl _ _⟩
  · exact ⟨_, isBackdrop_wide M, supplies_wide_keepsLists D _ _ L.setting.tower, hWide,
      fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ ↦ supplies_wide_preservesSouslin M _ _,
      fun _ _ _ _ ↦ .refl _ _, fun h ↦ (Bool.false_ne_true h).elim⟩
  · exact ⟨_, isBackdrop_wideOrSmall hb', supplies_wideOrSmall_keepsLists hb' D L.setting.tower,
      supplies_wideOrSmall hb' hWide hTree, fun h ↦ (Bool.false_ne_true h.symm).elim,
      fun h ↦ (Bool.false_ne_true h.symm).elim,
      fun _ _ hβ h ↦ .mix_left _ ((mem_tagged hf hβ h).mpr (ZFSet.mem_singleton.mpr rfl)),
      fun _ _ hβ h ↦ .mix_right _ (mt (mem_tagged hf hβ h).mp (ZFSet.notMem_empty _))⟩

end GradedFull

end TopologyByExample.Forcing
