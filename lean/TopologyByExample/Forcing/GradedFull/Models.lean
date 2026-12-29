/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.GradedFull.Stages
public import TopologyByExample.Forcing.JointProfiles.SlalomValues
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Codes

/-!
# Uniformising towers with countably compact dense systems

A single iteration codes a Q-set and uniformises the differences of a tower, while
preserving a guess for graded sets. Its last model has a countably compact dense system.
The partition property, the uniformity of the meagre ideal and Souslin's hypothesis
can be chosen independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionTight (Index)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees GradedFull TowerCoding SubOstaszewski

namespace PartitionQSet

/-- Choose which tasks to schedule according to whether the last model should have a
partition of the Cantor space into `ℵ₁` closed sets. In either case the stages with empty
bookkeeping value remain available to the other iterands. -/
theorem exists_partition_schedule {M : CTM.{u}} (D : Ground M.carrier) {b C X : ZFSet.{u}}
    (hb : b ∈ M.carrier) (hf : IsBookkeeping M b) (hGCH : GCHIn M.carrier)
    (L : Lines M.carrier C D.B D.A D.e X) {R : CSIterSpec M (aleph2In M.carrier)}
    (hR : IsBackdrop R)
    (hL : Supplies R fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) D.B X)
    (part : Bool) :
    ∃ U, ∃ hu : U ∈ M.carrier, UsesAtEmpty b (mix (spec M D hb) R hu) R ∧
      ∀ G (hG : IsGeneric (csIterPoset M (mix (spec M D hb) R hu) (ZFSet.mem_insert _ _)) G),
        ExistsQSetIn (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
        (part ↔ ClosedPartitionIn (M.extend _ hG).carrier) := by
  cases part
  · refine ⟨_, tasks_mem hb, fun _ ↦ sameStage_tasks hb hf, fun G hG ↦ ?_⟩
    obtain ⟨hQ, ha, hc, -, hd⟩ := hR.last_model D hb L.setting hGCH hf.1 hf.2 hG
    exact ⟨hQ, hc, hd, iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha)⟩
  have hfun := isFunction_of_isFunc hf.1
  refine ⟨_, codes_mem hb, fun β hβ h ↦ .mix_right _ fun hs ↦
    ZFSet.notMem_empty _ ((mem_codes hfun hβ h).mp hs).1, fun G hG ↦ ?_⟩
  obtain ⟨hQ, hc, -, hd⟩ := withCodes_last_model D hb hR L.setting hGCH hf.1 hf.2 hG
  have hp := L.closedPartitionIn (allPic_withCodes D hb hR).proper (fun _ hγ _ hK ↦
    withCodes_preservesLines D hb L.params hfun hL hγ hK) hG
  exact ⟨hQ, hc, hd, iff_of_true rfl hp⟩

end PartitionQSet

namespace UniverseProfile

/-- The partition and tower schedules with a further iterand `W`. The resulting
iteration is small and has the isomorphism condition. The profile only needs
the value of Souslin's hypothesis, which depends on the choice of `W`. -/
theorem exists_uniformising_schedule {M : CTM.{u}} (D : Ground M.carrier)
    {C X b b' : ZFSet.{u}} (hGCH : GCHIn M.carrier) (hb : b ∈ M.carrier)
    (hb' : b' ∈ M.carrier) (hbook : IsBookkeeping M b) (hf : ServesFreeStages M b b')
    (L : PartitionQSet.Lines M.carrier C D.B D.A D.e X) (n part : Bool)
    {W : CSIterSpec M (aleph2In M.carrier)} (hW : IsBackdrop W)
    (hWL : Supplies W fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) D.B X)
    (hWs : n = false → SuppliesSlalom W)
    (hWm : n = true → ∀ β ∈ aleph2In M.carrier, ZFSet.pair β {tag} ∈ b' →
      SameStage W (wideSpec M aleph2In_mem isOrdinal_aleph2In) β) :
    ∃ U, ∃ hu : U ∈ M.carrier,
      let R := withLines D.meme D.memB hb' W
      let S := mix (spec M D hb) R hu
      UsesAtEmpty b S R ∧ AllPic S ∧
        (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier ∧
        ∃ G, ∃ hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G,
          let N := (M.extend _ hG).carrier
          ContinuumEqAleph2In N ∧ ExistsUniformisingTowerIn N ∧
            (n = false → SlalomPropertyIn N ∧ BoundedLocalizationIn N) ∧
            ∀ sh : Bool, (sh ↔ ¬ ExistsBinarySouslinTreeIn N) →
              (withQSet true false false false n false part sh).Holds N := by
  have hCH := gchIn_implies_chIn hGCH
  let R := withLines D.meme D.memB hb' W
  have hR : IsBackdrop R := isBackdrop_withLines D.meme D.memB hb' hW
  have hRL := supplies_withLines_preservesLines D.meme D.memB hb'
    (fun V _ θ N h hN ↦ (L.params V θ N h hN).2) L.setting.tower.ne_empty hf.1 hWL
  obtain ⟨U, hu, he, hlast⟩ :=
    PartitionQSet.exists_partition_schedule D hb hbook hGCH L hR hRL part
  let S := mix (spec M D hb) R hu
  have hAll : AllPic S := allPic_mix hu (supplies_task_isPicIn D hb) hR.pic
  have hsmall : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (hAll.aleph2CC hCH)
      (.mix _ (fun _ _ ↦ mixData_small M D) hR.small) _ _
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hd, hP⟩ := hlast G hG
  have hbd := bounding_iteration hAll.proper fun γ hγ K hK H hH ↦
    (supplies_mix hu (supplies_task_givesBounding D hb) hR.bounding).stage γ hγ K hK H hH
  have hut := existsUniformisingTowerIn_of_servesLines D.meme D.memB hb' hAll.proper
    (hAll.aleph2CC hCH) hsmall (servesLines_of_sameStage D.meme D.memB hb' hf he)
    L.setting.code L.setting.tower hG (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)
    (fun _ h ↦ (hbd _ _ G hG).dominated h)
  have hsl (hn : n = false) : SuppliesSlalom S :=
    supplies_mix hu (supplies_task_slalom D hb) (supplies_withLines D.meme D.memB hb'
      (supplies_line_slalom M D.meme D.memB hb') (hWs hn))
  have hme (hn : n = true) : Cofinally S MakesMeagre := by
    have h0 : (∅ : ZFSet.{u}) ∈ PartitionForcing.Small M.carrier := small_empty
    have ht : ({tag} : ZFSet.{u}) ∈ PartitionForcing.Small M.carrier :=
      BoundedQSet.small_insert (BoundedQSet.small_insert h0 h0) h0
    exact cofinally_of_free_value D.meme D.memB hb' hf he ht
      (mt ZFSet.mem_singleton.mp tag_ne_empty.symm) (hWm hn) (supplies_wide_makesMeagre M _ _)
  obtain ⟨hn, hloc⟩ := hAll.uniformity_of_slalom_or_meagre hCH hG n
    (fun h ↦ slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
      (hsl h).stage γ hγ K hK H hH) _ (ZFSet.mem_insert _ _) G hG) hme
  exact ⟨U, hu, he, hAll, hsmall, G, hG, hc, hut, hloc,
    fun _ ↦ holds_of_dominating _ hc hQ hd hn hP⟩

/-- **Q-sets with a uniformising tower and a countably compact dense system.**
The parameters say whether the uniformity of the meagre ideal is large, the Cantor
space has a partition into `ℵ₁` closed sets, and there are no Souslin trees. With
small uniformity the model also satisfies both localisation principles. -/
theorem exists_qSet_uniformisingTower_compact (n part sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false n false part sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧
      (n = false → SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier) := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, b', hb', hbook, hf⟩ := exists_servesFreeStages hGCH
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  obtain ⟨W, hW, hWK, hWL, hWs, hWT, hWm, hWd⟩ := exists_list_stages D L hX hb' hf.1 n sh
  obtain ⟨U, hu, he, hAll, -, G, hG, hc, hut, hloc, hfinal⟩ :=
    exists_uniformising_schedule D hGCH hb hb' hbook hf L n part hW hWL hWs hWm
  have hk := supplies_mix hu (supplies_task_keepsLists D hb)
    (supplies_withLines D.meme D.memB hb' (supplies_line_keepsLists D L.setting.tower hb') hWK)
  have hcd := existsCompactDenseSystemIn_of_stages D hstar L.setting.tower (nodeCode_mem M)
    hAll.proper hk.stage hG
  refine ⟨_, hfinal sh ?_, hc, hut, hcd, hloc⟩
  by_cases ht : sh = true
  · refine iff_of_true ht (hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ ?_)
    obtain ⟨β, hβ, hαβ, hd⟩ := cofinally_of_free_value D.meme D.memB hb' hf he small_empty
      (ZFSet.notMem_empty _) (hWd ht) supplies_smallTree_destroys α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ hd hβ K hK
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hT := supplies_mix hu (supplies_task_preservesSouslin D hb)
    (supplies_withLines D.meme D.memB hb' (supplies_line_preservesSouslin M D.meme D.memB hb')
      (hWT (Bool.eq_false_iff.mpr ht)))
  exact iff_of_false ht (not_not_intro (existsSouslinTree_of_stages hM hAll hT.stage hG))

assert_standard_axioms exists_qSet_uniformisingTower_compact

end UniverseProfile

end TopologyByExample.Forcing
