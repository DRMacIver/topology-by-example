/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Guess
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised
import TopologyByExample.Forcing.BoundedQSet.Realised

/-!
# Uncountable `Q`-sets and countably compact dense systems

The iterations of coding forcings which give uncountable `Q`-sets with `𝔡 = ℵ₁` keep each system
of neighbourhoods of the ground model which guesses graded families. Over the constructible model
such a system exists for the tower used by the coding forcings. So there are models with an
uncountable `Q`-set, a Souslin tree and `𝔠 = ℵ₂` which have a countably compact dense system.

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

variable {M : CTM.{u}} (D : Ground M.carrier) {b w : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- In extensions with the same `ω₁`, the forcing `Q` has guarded generic conditions for the dense
systems of the ground model, for all submodels which contain the system, the parameters of the
coding forcings and the parameter `w`, and for lists with hits for all late points. -/
@[expose] def KeepsLists (w : ZFSet.{u}) (W : CTM.{u}) (Q : ForcingPoset W.carrier) : Prop :=
  aleph1In W.carrier = aleph1In M.carrier → M.carrier ⊆ W.carrier → ∀ T ∈ M.carrier,
    IsDenseSystemIn M.carrier T → ∀ θ N L, D.A ∈ N → D.B ∈ N → D.e ∈ N → rndBinSeqs ∈ N →
      w ∈ N → T ∈ N → ListFor W.carrier T D.B N L →
        OneStep W.carrier Q θ N (graded W.carrier) (rows W.carrier) (rel W.carrier T)
          (hitSet W.carrier T D.B N (Model.height W.carrier N) L)

/-- The forcings for the tasks have guarded generic conditions. -/
theorem supplies_task_keepsLists : Supplies (spec M D hb) (KeepsLists D w) := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK _ hsub T hT _ θ N L hA hB he hS _ _ _
  rw [eval_eq_stagePoset D hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact oneStep_mix (isIndex_extend M hK) (hsub hT) hA hB he hS

/-- **Iterations over a model of `♢*`.** If all iterands of a proper iteration of length `ω₂` have
guarded generic conditions for lists with hits for all late points, then the last model has a
countably compact dense system. -/
theorem existsCompactDenseSystemIn_of_stages (hdia : DiamondStarIn M.carrier)
    (ht : IsTower M.carrier (aleph1In M.carrier) D.B D.A) (hw : w ∈ M.carrier)
    {S : CSIterSpec M (aleph2In M.carrier)} (hproper : CSIterAllProper M S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsLists D w (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsCompactDenseSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, hTd, hg⟩ := exists_guesses hdia D.memB ht
  let v := ZFSet.pair w (ZFSet.pair (ZFSet.pair D.A D.B) (ZFSet.pair D.e rndBinSeqs))
  have hv : v ∈ M.carrier :=
    pair_mem hw (pair_mem (pair_mem D.memA D.memB) (pair_mem D.meme rndBinSeqs_mem))
  refine existsCompactDenseSystemIn_of_full (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert _ _) hG) hT hTd
    (isFullIn_iteration_of_guesses S hproper (isLimitOrdinal_aleph2In).2.2 hT D.memB hTd hg hv ?_
      hG)
  intro θ N hm hvN L hL γ hγ hγN hP hle ho K hK hTN hl
  obtain ⟨hwN, h0⟩ := hm.unpair hvN
  obtain ⟨h1, h2⟩ := hm.unpair h0
  obtain ⟨hA, hB⟩ := hm.unpair h1
  obtain ⟨he, hs⟩ := hm.unpair h2
  have sub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel (stage S hγ) N K :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hx,
      isName_check (stage S hγ).one_mem_P x, val_check hK.one_mem x⟩
  exact h γ hγ K hK (ProperIteration.iter_aleph1 hproper (ZFSet.mem_insert_of_mem _ hγ) hK)
    (subset_genericExtension _ hK.one_mem) T hT hTd θ _ L (sub hA) (sub hB) (sub he) (sub hs)
    (sub hwN) hTN hl

end Stages

/-- **An uncountable `Q`-set with small invariants, without partitions, and with a countably compact
dense system.** The model also has a Souslin tree and satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_noPartition_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false false false false false).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hT : IsBackdrop (spec M D hb) := ⟨supplies_task_isPicIn D hb,
    supplies_task_givesBounding D hb, fun _ _ ↦ mixData_small M D⟩
  have hAll := hT.allPic D hb
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (spec M D hb)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have htree := existsSouslinTree_of_stages hM hAll (fun γ hγ K hK ↦ withTasks_stage D hb
    (supplies_task_preservesSouslin D hb) (supplies_task_preservesSouslin D hb) hγ hK) hG
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_slalom D hb) (supplies_task_slalom D hb) hγ hK H hH) _
    (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_false Bool.false_ne_true (not_not_intro htree)),
    existsCompactDenseSystemIn_of_stages D hstar C.tower (empty_mem M.carrier)
      hAll.proper (fun γ hγ K hK ↦
      withTasks_stage D hb (supplies_task_keepsLists D hb) (supplies_task_keepsLists D hb) hγ
        hK) hG⟩

/-- **An uncountable `Q`-set with small invariants, with partitions, and with a countably compact
dense system.** The model also has a Souslin tree and satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_partition_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false false false true false).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := PartitionQSet.exists_lines hCH
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  obtain ⟨b', hb', hb0⟩ := PartitionQSet.exists_constant M
  have hT := isBackdrop_spec D hb'
  have hTL : Supplies (spec M D hb') fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X :=
    PartitionQSet.supplies_codes_preservesLines D hb' L.params hb0
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M
    (PartitionQSet.withCodes D hb (spec M D hb')) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have htree := existsSouslinTree_of_stages hM hAll (fun γ hγ K hK ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_task_preservesSouslin D hb') hγ hK) hG
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb) (supplies_task_slalom D hb') hγ
      hK H hH) _ (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)
    (iff_of_false Bool.false_ne_true (not_not_intro htree)),
    existsCompactDenseSystemIn_of_stages D hstar L.setting.tower (empty_mem M.carrier)
      hAll.proper (fun γ hγ K hK ↦
      PartitionQSet.withCodes_stage D hb (supplies_task_keepsLists D hb)
        (supplies_task_keepsLists D hb') hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
