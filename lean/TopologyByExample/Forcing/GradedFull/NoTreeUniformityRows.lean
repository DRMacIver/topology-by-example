/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.NoTreePartitionRow
import TopologyByExample.Forcing.GradedFull.WideRow
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised

/-!
# Uncountable `Q`-sets and `𝔡 = ℵ₁ < non(ℳ)` without Souslin trees

We iterate the coding forcings for `Q`-sets together with wide trees and the poset of codes which
destroys all Souslin trees; the bookkeeping decides which of the forcings is used. Over the
constructible model there are hence models with an uncountable `Q`-set and `𝔡 = ℵ₁ < non(ℳ)`,
without Souslin trees, which have a countably compact dense system, with or without a partition of
the Cantor space into `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open SubOstaszewski UniverseProfile
open PartitionTight (Index)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

/-! ### Wide trees and codes for trees -/

section Mixed

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration which uses the wide trees at the tagged stages, and the poset of codes which
destroys all Souslin trees at the others. -/
noncomputable def wideOrSmall : CSIterSpec M (aleph2In M.carrier) :=
  mix (wideSpec M aleph2In_mem isOrdinal_aleph2In) (smallTreeSpec M) (tagged_mem hb)

/-- A property of the wide trees and of the poset of codes is supplied by the mixed iteration. -/
theorem supplies_wideOrSmall {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (wideSpec M aleph2In_mem isOrdinal_aleph2In) Φ)
    (h' : Supplies (smallTreeSpec M) Φ) : Supplies (wideOrSmall hb) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ tagged M b
  · simp only [wideOrSmall, mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [wideOrSmall, mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h' β hβ P ho Q h₁ h₂ h₃ K hK

/-- The mixed iteration can be used at the stages without a task. -/
theorem isBackdrop_wideOrSmall : IsBackdrop (wideOrSmall hb) where
  pic := supplies_wideOrSmall hb (isBackdrop_wide M).pic (isBackdrop_smallTree M).pic
  bounding := supplies_wideOrSmall hb (isBackdrop_wide M).bounding (isBackdrop_smallTree M).bounding
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [wideOrSmall, mix, ite_eq_left h]
      exact (isBackdrop_wide M).small γ P hcc hs
    · simp only [wideOrSmall, mix, ite_eq_right h]
      exact (isBackdrop_smallTree M).small γ P hcc hs

/-- The iterands of the mixed iteration keep lists, for submodels which contain the enumeration of
the nodes. -/
theorem supplies_wideOrSmall_keepsLists (D : Ground M.carrier)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) :
    Supplies (wideOrSmall hb) (KeepsLists D (nodeCode M)) :=
  supplies_wideOrSmall hb ((supplies_wide_keepsFrom D _ _ ht).mono fun _ _ h ↦ h.keepsLists)
    (supplies_smallTree_keepsLists D)

variable {S : ZFSet.{u}} {A : CSIterSpec M (aleph2In M.carrier)} (hS : S ∈ M.carrier)
  (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) (hf : IsFunction b)

include hbs hf

/-- If the bookkeeping takes the value `{{∅}}` only outside `S`, then the iterations which use
`wideOrSmall` outside `S` make the reals of the ground model meagre cofinally often. -/
theorem cofinally_makesMeagre (h : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β {tag} ∈ b → β ∉ S) :
    Cofinally (mix A (wideOrSmall hb) hS) MakesMeagre := by
  intro α hα
  have h0 : (∅ : ZFSet.{u}) ∈ PartitionForcing.Small M.carrier := small_empty
  have h1 : ({tag} : ZFSet.{u}) ∈ PartitionForcing.Small M.carrier :=
    BoundedQSet.small_insert (BoundedQSet.small_insert h0 h0) h0
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs _ h1 α hα
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hβb).mpr (ZFSet.mem_singleton.mpr rfl)
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  refine supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_left ht]; rfl)

/-- If the bookkeeping takes the value `∅` only outside `S`, then there are no Souslin trees in the
last model of the iteration which uses `wideOrSmall` outside `S`. -/
theorem no_souslinTree_wideOrSmall (h : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → β ∉ S)
    (hAll : AllPic (mix A (wideOrSmall hb) hS)) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (mix A (wideOrSmall hb) hS) (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    have ht : β ∉ tagged M b := fun ht ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp ht)
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    refine supplies_smallTree_destroys β hβ _ rfl _ ?_ ?_ ?_ K hK
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_right ht]; rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_right ht]; rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [mix, wideOrSmall, ite_eq_right (h β hβ hβb), ite_eq_right ht]; rfl)

end Mixed

/-! ### The models -/

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`, without partitions and Souslin trees, and with
a countably compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_noPartition_uniformity_noTree_compact : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false true false false true).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hT : IsBackdrop (wideOrSmall hb) := isBackdrop_wideOrSmall hb
  have hAll := hT.allPic D hb
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (wideOrSmall hb)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have htree := no_souslinTree_wideOrSmall hb (tasks_mem hb) hbs hf
    (fun β hβ hβb hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hAll hCH hG
  have hm : Cofinally (withTasks D hb (wideOrSmall hb)) MakesMeagre :=
    cofinally_makesMeagre hb (tasks_mem hb) hbs hf fun β hβ hβb hs ↦
      ((mem_tasks hf hβ hβb).mp hs).2 (ZFSet.mem_singleton.mpr rfl)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_true rfl htree),
    existsCompactDenseSystemIn_of_stages_list D hstar C.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ withTasks_stage D hb
        ((supplies_task_keepsFrom D hb).mono fun _ _ h ↦ h.keepsLists)
        (supplies_wideOrSmall_keepsLists hb D C.tower) hγ hK) hG⟩

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`, with partitions, without Souslin trees, and
with a countably compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_partition_uniformity_noTree_compact : ∃ N : CTM.{u},
    ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false true false true true).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  have hT : IsBackdrop (wideOrSmall hb) := isBackdrop_wideOrSmall hb
  have hTL := supplies_wideOrSmall hb (PartitionTight.supplies_wide_preservesLines M (C := C)
    (Ω := Index M.carrier) (B := B) aleph2In_mem isOrdinal_aleph2In hX)
    (supplies_smallTree_preservesLines M)
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M
    (PartitionQSet.withCodes D hb (wideOrSmall hb)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have htree := no_souslinTree_wideOrSmall hb (PartitionQSet.codes_mem hb) hbs hf
    (fun β hβ hβb h ↦ ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ hβb).mp h).1)
    hAll hCH hG
  have hm : Cofinally (PartitionQSet.withCodes D hb (wideOrSmall hb)) MakesMeagre :=
    cofinally_makesMeagre hb (PartitionQSet.codes_mem hb) hbs hf fun β hβ hβb hs ↦
      ((PartitionQSet.mem_codes hf hβ hβb).mp hs).2 (ZFSet.mem_singleton.mpr rfl)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm)) (iff_of_true rfl hP)
    (iff_of_true rfl htree),
    existsCompactDenseSystemIn_of_stages_list D hstar L.setting.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb
        ((supplies_task_keepsFrom D hb).mono fun _ _ h ↦ h.keepsLists)
        (supplies_wideOrSmall_keepsLists hb D L.setting.tower) hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
