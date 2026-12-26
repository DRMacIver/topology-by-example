/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Row
public import TopologyByExample.Forcing.GradedFull.WideCopy
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.PartitionQSet.Realised
import TopologyByExample.Forcing.BoundedQSet.Uniformity

/-!
# Uncountable `Q`-sets, `𝔡 = ℵ₁ < non(ℳ)` and countably compact dense systems

Forcing with wide trees has guarded generic conditions. Hence the iterations of coding forcings and
wide trees over the constructible model keep a system of neighbourhoods of the ground model full. So
there are models with an uncountable `Q`-set, a Souslin tree and `𝔡 = ℵ₁ < non(ℳ)` which have a
countably compact dense system, with or without a partition of the Cantor space into `ℵ₁` closed
sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open SubOstaszewski UniverseProfile
open LaverHitting.Successor (stage)
open PartitionTight (Index)
open PartitionForcing hiding stagePoset

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier)

/-- **Wide trees have guarded generic conditions**, for submodels which contain the enumeration of
the nodes. -/
theorem supplies_wide_keepsLists {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) :
    Supplies (wideSpec M hκ ho) (KeepsLists D (nodeCode M)) :=
  supplies_niceSpec _ hκ ho fun _ hW h1 hsub _ hT _ _ _ _ _ hB _ _ hw _ _ ↦
    oneStep_code_wide (isInjection_nodeCode M) (nodeCode_mem M) hW (hsub hT) (h1 ▸ ht.1) hB hw

end Stages

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`, without partitions, and with a countably
compact dense system.** The model also has a Souslin tree and satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_noPartition_uniformity_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false true false false false).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hT : IsBackdrop (wideSpec M aleph2In_mem isOrdinal_aleph2In) := isBackdrop_wide M
  have hAll := hT.allPic D hb
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M
    (withTasks D hb (wideSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have htree := existsSouslinTree_of_stages hM hAll (fun γ hγ K hK ↦ withTasks_stage D hb
    (supplies_task_preservesSouslin D hb) (supplies_wide_preservesSouslin M _ _) hγ hK) hG
  have hm : Cofinally (withTasks D hb (wideSpec M aleph2In_mem isOrdinal_aleph2In)) MakesMeagre :=
    fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ
        (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK⟩
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_false Bool.false_ne_true (not_not_intro htree)),
    existsCompactDenseSystemIn_of_stages D hstar C.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ withTasks_stage D hb (supplies_task_keepsLists D hb)
        (supplies_wide_keepsLists D _ _ C.tower) hγ hK) hG⟩

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`, with partitions, and with a countably compact
dense system.** The model also has a Souslin tree and satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_partition_uniformity_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false true false true false).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hT : IsBackdrop R := isBackdrop_wide M
  have hTL := PartitionTight.supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier) (B := B)
    aleph2In_mem isOrdinal_aleph2In hX
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M
    (PartitionQSet.withCodes D hb R) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have htree := existsSouslinTree_of_stages hM hAll (fun γ hγ K hK ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_wide_preservesSouslin M _ _) hγ hK) hG
  have hm : Cofinally (PartitionQSet.withCodes D hb R) MakesMeagre := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ
      (fun h ↦ ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ hβb).mp h).1) hK⟩
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm)) (iff_of_true rfl hP)
    (iff_of_false Bool.false_ne_true (not_not_intro htree)),
    existsCompactDenseSystemIn_of_stages D hstar L.setting.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb (supplies_task_keepsLists D hb)
        (supplies_wide_keepsLists D _ _ L.setting.tower) hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
