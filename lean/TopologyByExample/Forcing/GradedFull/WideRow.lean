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
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised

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

/-- In extensions with the same `ω₁`, the forcing `Q` has guarded generic conditions for all
submodels which contain the parameters of the coding forcings and the parameter `w`. -/
@[expose] def KeepsFrom {M : CTM.{u}} (D : Ground M.carrier) (w : ZFSet.{u}) (W : CTM.{u})
    (Q : ForcingPoset W.carrier) : Prop :=
  aleph1In W.carrier = aleph1In M.carrier → ∀ T ∈ W.carrier, ∀ θ N L, D.A ∈ N → D.B ∈ N →
    D.e ∈ N → rndBinSeqs ∈ N → w ∈ N →
      OneStep W.carrier Q θ N (graded W.carrier) (rows W.carrier) (rel W.carrier T)
        (hitSet W.carrier T D.B N (Model.height W.carrier N) L)

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier) {b w : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- Guarded generic conditions for all submodels suffice. -/
theorem KeepsGuesses.keepsFrom {W : CTM.{u}} {Q : ForcingPoset W.carrier}
    (h : KeepsGuesses D W Q) : KeepsFrom D w W Q :=
  fun _ T hT θ N L hA hB he hs _ ↦ h T hT θ N L hA hB he hs

/-- The forcings for the tasks have guarded generic conditions. -/
theorem supplies_task_keepsFrom : Supplies (spec M D hb) (KeepsFrom D w) :=
  (supplies_task_keepsGuesses D hb).mono fun _ _ ↦ KeepsGuesses.keepsFrom D

/-- **Wide trees have guarded generic conditions**, for submodels which contain the enumeration of
the nodes. -/
theorem supplies_wide_keepsFrom {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) :
    Supplies (wideSpec M hκ ho) (KeepsFrom D (nodeCode M)) :=
  supplies_niceSpec _ hκ ho fun _ hW h1 _ hT _ _ _ _ hB _ _ hw ↦
    oneStep_code_wide (isInjection_nodeCode M) (nodeCode_mem M) hW hT (h1 ▸ ht.1) hB hw

/-- **Iterations over a model of `♢*`.** If all iterands of a proper iteration of length `ω₂` have
guarded generic conditions for submodels containing a fixed parameter, then the last model has a
countably compact dense system. -/
theorem existsCompactDenseSystemIn_of_stages_param (hdia : DiamondStarIn M.carrier)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) (hw : w ∈ M.carrier)
    {S : CSIterSpec M (aleph2In M.carrier)} (hproper : CSIterAllProper M S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsFrom D w (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsCompactDenseSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, hTd, hg⟩ := exists_guesses hdia D.memB ht
  let v := ZFSet.pair w (ZFSet.pair (ZFSet.pair D.A D.B) (ZFSet.pair D.e rndBinSeqs))
  have hv : v ∈ M.carrier :=
    pair_mem hw (pair_mem (pair_mem D.memA D.memB) (pair_mem D.meme rndBinSeqs_mem))
  refine existsCompactDenseSystemIn_of_full (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG) hT hTd
    (isFullIn_iteration S hproper (isLimitOrdinal_aleph2In).2.2 hT D.memB hTd hg hv ?_ hG)
  intro θ N hm hvN L hL γ hγ hγN hP hle ho K hK _
  obtain ⟨hwN, h0⟩ := hm.unpair hvN
  obtain ⟨h1, h2⟩ := hm.unpair h0
  obtain ⟨hA, hB⟩ := hm.unpair h1
  obtain ⟨he, hs⟩ := hm.unpair h2
  have sub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hx,
      isName_check (stage S hγ).one_mem_P x, val_check hK.one_mem x⟩
  exact h γ hγ K hK (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert_of_mem _ hγ) hK) T
    (subset_genericExtension _ hK.one_mem hT) θ _ L (sub hA) (sub hB) (sub he) (sub hs) (sub hwN)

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
    existsCompactDenseSystemIn_of_stages_param D hstar C.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ withTasks_stage D hb (supplies_task_keepsFrom D hb)
        (supplies_wide_keepsFrom D _ _ C.tower) hγ hK) hG⟩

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
    existsCompactDenseSystemIn_of_stages_param D hstar L.setting.tower (nodeCode_mem M) hAll.proper
      (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb (supplies_task_keepsFrom D hb)
        (supplies_wide_keepsFrom D _ _ L.setting.tower) hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
