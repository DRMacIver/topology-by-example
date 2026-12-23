/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.PartitionQSet.Codes
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.BoundedQSet.SouslinFree
import all TopologyByExample.Forcing.PartitionQSet.Realised

/-!
# Uncountable `Q`-sets with small dominating number and their profiles

The iterations which code the subsets of an uncountable set of reals by bounding forcings give
models with an uncountable `Q`-set and `𝔡 = ℵ₁`. The theorems give the ground model, the
bookkeeping, the iterands used at the stages without a task, the generic filter and the profile
together. If `non(ℳ) = ℵ₁`, the extension has the slalom property over the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionTight (Index)

/-- The iterands of `T` have the slalom property. -/
@[expose] def SuppliesSlalom {M : CTM.{u}} (T : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  Supplies T fun N Q ↦ ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier

/-- The bookkeeping `b` gives every small set at arbitrarily late stages. -/
@[expose] def IsBookkeeping (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b ∧
    ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b

/-- The values of the invariants if `𝔡 = ℵ₁` determine the profile with an uncountable `Q`-set. -/
private theorem holds_of_dominating (N : CTM.{u}) {n P sh : Bool}
    (hc : ContinuumEqAleph2In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hd : DominatingNumberEqAleph1In N.carrier)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In N.carrier) (hP : P ↔ ClosedPartitionIn N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false false false n false P sh).Holds N.carrier :=
  (InvariantValues.of_dominating hd hn hP).holds_withQSet hc hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) hT

/-- Iterands which preserve Souslin trees leave a Souslin tree of the ground model. -/
theorem existsSouslinTree_of_stages {M : CTM.{u}} (hM : IsGround M.carrier false)
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesSouslin (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact ⟨W, subset_genericExtension _ hG.one_mem hW, souslin_iteration_of_step hAll.proper
    (fun γ hγ K hK H hH hTK ↦ h γ hγ K hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK)
    hW hWT _ (ZFSet.mem_insert _ _) G hG⟩

variable (sh : Bool)

/-- **An uncountable `Q`-set with small invariants and without partitions, with the profile.** The
model is an iteration of coding forcings and of Souslin trees. It has the slalom property over the
ground model `M`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_noPartition :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧ SuppliesSlalom T ∧
      Slalom M.carrier (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false false false false false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  obtain ⟨T, hT, hTs, htree⟩ : ∃ T, IsBackdrop T ∧ SuppliesSlalom T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · have hT : IsBackdrop (spec M D hb) := ⟨supplies_task_isPicIn D hb,
        supplies_task_givesBounding D hb, fun _ _ ↦ mixData_small M D⟩
      exact ⟨_, hT, supplies_task_slalom D hb, fun G hG ↦
        iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
          (hT.allPic D hb)
          (fun γ hγ K hK ↦ withTasks_stage D hb (supplies_task_preservesSouslin D hb)
            (supplies_task_preservesSouslin D hb) hγ hK) hG))⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hR := isBackdrop_tree hb hk
      exact ⟨_, hR.withTrees hb hk, supplies_withTrees hb hk (supplies_tree_slalom M hk hb)
        (supplies_tree_slalom M hk hb), fun G hG ↦
          iff_of_true rfl (hR.no_souslinTree hb hk D hkf hCH hbf hbs hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C (hM.gch rfl) hbf hbs hG
  have hAll := hT.allPic D hb
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_slalom D hb) hTs hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hTs, hs, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha)) (htree G hG)⟩

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)` and without partitions, with the profile.** The
model is an iteration of coding forcings, of wide trees and of Souslin trees. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_noPartition_uniformity :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false false false true false false sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hR : IsBackdrop R := isBackdrop_wide M
  obtain ⟨T, hT, h⟩ : ∃ T, IsBackdrop T ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (withTasks D hb T) MakesMeagre := by
    cases sh
    · refine ⟨R, hR, fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (hR.allPic D hb) (fun γ hγ K hK ↦ withTasks_stage D hb
          (supplies_task_preservesSouslin D hb) (supplies_wide_preservesSouslin M _ _) hγ hK) hG)),
        fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ
        (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      refine ⟨_, hR.withTrees hb hk, fun G hG ↦
        ⟨iff_of_true rfl (hR.no_souslinTree hb hk D hkf hCH hbf hbs hG), fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
      have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
      refine supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _ ?_ ?_ ?_ K hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C (hM.gch rfl) hbf hbs hG
  obtain ⟨htree, hm⟩ := h G hG
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl ((hT.allPic D hb).not_meagreUniformity hCH hG hm))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha)) htree⟩

/-! ### With partitions -/

/-- **An uncountable `Q`-set with small invariants and with partitions, with the profile.** The
model is an iteration of coding forcings and of Souslin trees. It has the slalom property over the
ground model `M`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_partition :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧ SuppliesSlalom T ∧
      Slalom M.carrier (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false false false false false true sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := PartitionQSet.exists_lines hCH
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  obtain ⟨T, hT, hTs, hTL, htree⟩ : ∃ T, IsBackdrop T ∧ SuppliesSlalom T ∧
      (Supplies T fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · obtain ⟨b', hb', hb0⟩ := PartitionQSet.exists_constant M
      have hT := PartitionQSet.isBackdrop_spec D hb'
      exact ⟨_, hT, supplies_task_slalom D hb', PartitionQSet.supplies_codes_preservesLines D hb'
        L.params hb0, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
          (existsSouslinTree_of_stages hM (PartitionQSet.allPic_withCodes D hb hT)
            (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb
              (supplies_task_preservesSouslin D hb) (supplies_task_preservesSouslin D hb') hγ hK)
            hG))⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hR := isBackdrop_tree hb hk
      have hT := hR.withTrees hb hk
      have hRL := PartitionQSet.supplies_tree_preservesLines M hk hb C (Index M.carrier) B X
      exact ⟨_, hT, supplies_withTrees hb hk (supplies_tree_slalom M hk hb)
        (supplies_tree_slalom M hk hb), supplies_withTrees hb hk hRL hRL, fun G hG ↦
          iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
            (PartitionQSet.allPic_withCodes D hb hT) hCH (PartitionQSet.small_withCodes D hb hT hCH)
            (PartitionQSet.usesTrees_withCodes D hb _ hk hf) hbf hbs hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting (hM.gch rfl) hbf hbs hG
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb) hTs hγ hK H hH) _
      (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hTs, hs, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP) (htree G hG)⟩

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)` and with partitions, with the profile.** The
model is an iteration of coding forcings, of wide trees and of Souslin trees. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_partition_uniformity :
    ∃ (M : CTM.{u}) (D : Ground M.carrier) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ IsBackdrop T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false false false true false true sh).Holds (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hR : IsBackdrop R := isBackdrop_wide M
  have hRL := PartitionTight.supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier) (B := B)
    aleph2In_mem isOrdinal_aleph2In hX
  obtain ⟨T, hT, hTL, h⟩ : ∃ T, IsBackdrop T ∧
      (Supplies T fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) ∧
      Cofinally (PartitionQSet.withCodes D hb T) MakesMeagre := by
    have hs {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβb : ZFSet.pair β ∅ ∈ b) :
        β ∉ PartitionQSet.codes M b := fun h ↦
      ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ hβb).mp h).1
    cases sh
    · refine ⟨R, hR, hRL, fun G hG ↦ ⟨iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (PartitionQSet.allPic_withCodes D hb hR) (fun γ hγ K hK ↦
          PartitionQSet.withCodes_stage D hb (supplies_task_preservesSouslin D hb)
            (supplies_wide_preservesSouslin M _ _) hγ hK) hG)), fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ
        (hs hβ hβb) hK⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := hR.withTrees hb hk
      refine ⟨_, hT, supplies_withTrees hb hk (PartitionQSet.supplies_tree_preservesLines M hk hb C
        (Index M.carrier) B X) hRL, fun G hG ↦ ⟨iff_of_true rfl
          (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (PartitionQSet.allPic_withCodes D hb hT)
            hCH (PartitionQSet.small_withCodes D hb hT hCH)
            (PartitionQSet.usesTrees_withCodes D hb R hk hf) hbf hbs hG), fun α hα ↦ ?_⟩⟩
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
      have hs := hs hβ hβb
      have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
      refine supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _ ?_ ?_ ?_ K hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [PartitionQSet.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
          rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting (hM.gch rfl) hbf hbs hG
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  obtain ⟨htree, hm⟩ := h G hG
  exact ⟨M, D, b, hb, T, G, hG, hM, ⟨hbf, hbs⟩, hT, hc, holds_of_dominating _ hc hQ hd
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG hm)) (iff_of_true rfl hP) htree⟩

end TopologyByExample.Forcing
